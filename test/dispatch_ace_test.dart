import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/components/ship_body.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/cloud_save.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/dispatch.dart';
import 'package:narrow_haul/game/services/dispatch_ace.dart';
import 'package:narrow_haul/game/services/games_service.dart';
import 'package:narrow_haul/game/services/garage_notices.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/ship/livery.dart';
import 'package:narrow_haul/ui/garage_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Play Games / Game Center with a scripted rank per read.
class _FakeBackend implements GamesBackend {
  _FakeBackend(this.ranks);

  /// Answers to successive [dailyRank] calls (the last one repeats); an
  /// [Exception] is thrown (offline).
  final List<Object?> ranks;
  int rankReads = 0;
  final dailyTimes = <(DispatchTier, int)>[];
  bool signedIn = true;

  @override
  Future<bool> signIn() async => signedIn;
  @override
  Future<void> unlockAchievement(String localId) async {}
  @override
  Future<void> submitStars(int stars) async {}
  @override
  Future<String?> loadSave(String slot) async => null;
  @override
  Future<void> writeSave(String slot, String data) async {}
  @override
  Future<void> showAchievements() async {}
  @override
  Future<void> showLeaderboard() async {}
  @override
  Future<void> submitDailyTime(DispatchTier tier, int ms) async =>
      dailyTimes.add((tier, ms));
  @override
  Future<void> showDailyLeaderboard(DispatchTier tier) async {}

  @override
  Future<int?> dailyRank(DispatchTier tier) async {
    final r = ranks[rankReads.clamp(0, ranks.length - 1)];
    rankReads++;
    if (r is Exception) throw r;
    return r as int?;
  }
}

final _ace = CosmeticsService.byId(kDispatchAceSkinId)!;

Future<_FakeBackend> _boot(List<Object?> ranks, {bool signedIn = true}) async {
  SharedPreferences.setMockInitialValues({
    'save_v2': true,
    'save_v3': true,
    'credits_seen': true,
  });
  await ProgressService.init();
  GamesService.debugReset();
  DispatchAce.debugReset();
  GamesService.rankChecks = const [Duration.zero, Duration.zero, Duration.zero];
  final fake = _FakeBackend(ranks)..signedIn = signedIn;
  await GamesService.init(backend: fake);
  return fake;
}

Future<void> _deliver(DispatchTier tier) async {
  GamesService.dailyDelivered(tier, 31.2);
  await GamesService.debugDailyCheck;
}

void main() {
  tearDown(() {
    GamesService.debugReset();
    DispatchAce.debugReset();
  });

  test('rank 10 on today\'s board wins the livery, with a toast and analytics', () async {
    final fake = await _boot([10]);
    Analytics.debugLog.clear();
    expect(CosmeticsService.isUnlocked(_ace), isFalse);
    await _deliver(DispatchTier.senior);
    expect(fake.dailyTimes, [(DispatchTier.senior, 31200)]);
    expect(CosmeticsService.isUnlocked(_ace), isTrue);
    expect(DispatchAce.awarded.value?.rank, 10);
    expect(DispatchAce.awarded.value?.tier, DispatchTier.senior);
    expect(
      Analytics.debugLog.where((e) => e.$1 == 'dispatch_ace').single.$2,
      {'tier': 'senior', 'rank': 10},
    );
  });

  test('rank 11 does not, after the retries', () async {
    final fake = await _boot([11]);
    await _deliver(DispatchTier.line);
    expect(CosmeticsService.isUnlocked(_ace), isFalse);
    expect(DispatchAce.awarded.value, isNull);
    expect(fake.rankReads, GamesService.rankChecks.length);
  });

  test('an unknown rank (board lag, offline) does not, and never throws', () async {
    var fake = await _boot([null]);
    await _deliver(DispatchTier.line);
    expect(CosmeticsService.isUnlocked(_ace), isFalse);
    expect(fake.rankReads, 3);

    fake = await _boot([Exception('offline')]);
    await _deliver(DispatchTier.line);
    expect(CosmeticsService.isUnlocked(_ace), isFalse);
  });

  test('a late board: unknown, then 12, then 7 wins on the last check', () async {
    final fake = await _boot([null, 12, 7]);
    await _deliver(DispatchTier.cadet);
    expect(fake.rankReads, 3);
    expect(CosmeticsService.isUnlocked(_ace), isTrue);
  });

  test('not signed in: nothing is submitted or read', () async {
    final fake = await _boot([1], signedIn: false);
    await _deliver(DispatchTier.veteran);
    expect(fake.dailyTimes, isEmpty);
    expect(fake.rankReads, 0);
    expect(CosmeticsService.isUnlocked(_ace), isFalse);
  });

  test('won once: later top-10 dailies do not read the board or toast again', () async {
    final fake = await _boot([3]);
    await _deliver(DispatchTier.line);
    expect(fake.rankReads, 1);
    DispatchAce.debugReset();
    await _deliver(DispatchTier.line);
    expect(fake.rankReads, 1);
    expect(DispatchAce.awarded.value, isNull);
    expect(await DispatchAce.award(DispatchTier.line, 1), isFalse);
  });

  test('it can\'t be bought and its flag travels in the cloud save', () async {
    await _boot(const [null]);
    await ProgressService.instance.addCosmeticCurrency(10000);
    expect(await CosmeticsService.unlock(_ace), isFalse);
    expect(CosmeticsService.isUnlocked(_ace), isFalse);

    const key = 'cosmetic_unlocked_$kDispatchAceSkinId';
    expect(CloudSave.isSynced(key), isTrue);
    // Won on the other device: the merge brings it here and never drops it.
    final merged = CloudSave.merge(local: {}, cloud: {key: true});
    expect(merged[key], isTrue);
    expect(CloudSave.merge(local: {key: true}, cloud: {key: false})[key], isTrue);
    await ProgressService.instance.importSynced(CloudSave.changes({}, merged));
    expect(CosmeticsService.isUnlocked(_ace), isTrue);
  });

  test('kept on a progress reset, like the Supporter Livery', () async {
    await _boot(const [null]);
    await DispatchAce.award(DispatchTier.line, 1);
    await ProgressService.instance.resetProgress(
      keepCosmeticIds: {
        for (final i in CosmeticsService.all)
          if (i.keptOnReset) i.id,
      },
    );
    expect(CosmeticsService.isUnlocked(_ace), isTrue);
  });

  test('Garage notices: nothing until won, then NEW until seen', () async {
    await _boot(const [null]);
    var snap = GarageNotices.current();
    expect(snap.stateKey(_ace), isNull);
    expect(snap.markFor(_ace), GarageMark.none);
    expect(snap.nextGoal?.item.id, isNot(kDispatchAceSkinId));

    await DispatchAce.award(DispatchTier.line, 4);
    snap = GarageNotices.current();
    expect(snap.markFor(_ace), GarageMark.newUnlock);
    expect(snap.tabHasNews(CosmeticsService.catShip), isTrue);
    await GarageNotices.markSeen([_ace]);
    expect(GarageNotices.current().markFor(_ace), GarageMark.none);
  });

  test('the livery has a tint in the game and on the Garage stand', () {
    expect(kLiveryTints[kDispatchAceSkinId], isNotNull);
    expect(ShipBody.debugSkinTint(kDispatchAceSkinId), kLiveryTints[kDispatchAceSkinId]);
  });

  testWidgets('Garage: the locked tile says how to earn it, a tap previews it', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'save_v2': true,
      'save_v3': true,
      'credits_seen': true,
      'cosmetic_currency': 5000,
    });
    await ProgressService.init();
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(body: GarageOverlay(game: NarrowHaulGame())),
      ),
    );
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('LIVERIES'));
    await tester.pump();

    final tile = find.byWidgetPredicate(
      (w) => w is CosmeticTile && w.item.id == kDispatchAceSkinId,
    );
    await tester.scrollUntilVisible(tile, 120, scrollable: find.byType(Scrollable).last);
    expect(
      find.descendant(of: tile, matching: find.text(_ace.earnHow!)),
      findsOneWidget,
    );
    expect(tester.widget<CosmeticTile>(tile).locked, isTrue);
    expect(tester.widget<CosmeticTile>(tile).tryButton, isNull);

    await tester.tap(tile);
    await tester.pump();
    expect(find.textContaining('Daily dispatch board to earn it'), findsOneWidget);
    expect(find.text('Dispatch Ace · preview'), findsOneWidget);
    // Coins never buy it.
    expect(CosmeticsService.isUnlocked(_ace), isFalse);
    await tester.pump(const Duration(seconds: 5));
  });
}
