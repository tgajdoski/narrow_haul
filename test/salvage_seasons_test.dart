import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/run/delivery_booker.dart';
import 'package:narrow_haul/game/salvage/salvage.dart';
import 'package:narrow_haul/game/salvage/seasons.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/story/story.dart';
import 'package:narrow_haul/ui/menu_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'autopilot/harness.dart';
import 'helpers/levels.dart';

DateTime _d(int y, int m, int d) => DateTime.utc(y, m, d);

/// Share of boons, and how often each effect comes up, over [n] rolls.
(double, Map<SalvageEffect, int>) _roll(SalvageContext ctx, {int n = 20000, int seed = 1}) {
  final rng = math.Random(seed);
  var good = 0;
  final counts = <SalvageEffect, int>{};
  for (var i = 0; i < n; i++) {
    final s = pickSalvage(rng, ctx);
    if (s.good) good++;
    counts[s.effect] = (counts[s.effect] ?? 0) + 1;
  }
  return (good / n, counts);
}

void main() {
  group('season windows', () {
    test('Midwinter Airlift wraps the year end, both ends inclusive', () {
      for (final y in [2026, 2027, 2028]) {
        expect(seasonOn(_d(y, 12, 17), define: ''), isNull);
        expect(seasonOn(_d(y, 12, 18), define: ''), kMidwinterAirlift);
        expect(seasonOn(_d(y, 12, 31), define: ''), kMidwinterAirlift);
        expect(seasonOn(_d(y, 1, 1), define: ''), kMidwinterAirlift);
        expect(seasonOn(_d(y, 1, 2), define: ''), kMidwinterAirlift);
        expect(seasonOn(_d(y, 1, 3), define: ''), isNull);
      }
      expect(kMidwinterAirlift.wraps, isTrue);
    });

    test('Relic Storm runs Oct 24 to Nov 1', () {
      expect(seasonOn(_d(2026, 10, 23), define: ''), isNull);
      expect(seasonOn(_d(2026, 10, 24), define: ''), kRelicStorm);
      expect(seasonOn(_d(2026, 10, 31), define: ''), kRelicStorm);
      expect(seasonOn(_d(2026, 11, 1), define: ''), kRelicStorm);
      expect(seasonOn(_d(2026, 11, 2), define: ''), isNull);
      expect(kRelicStorm.wraps, isFalse);
    });

    test('the window follows the dispatch day (08:00 UTC rollover)', () {
      expect(seasonAt(DateTime.utc(2026, 12, 18, 7, 59), define: ''), isNull);
      expect(seasonAt(DateTime.utc(2026, 12, 18, 8), define: ''), kMidwinterAirlift);
      expect(seasonAt(DateTime.utc(2027, 1, 3, 7, 59), define: ''), kMidwinterAirlift);
      expect(seasonAt(DateTime.utc(2027, 1, 3, 8), define: ''), isNull);
      expect(seasonAt(DateTime.utc(2026, 10, 24, 7, 59), define: ''), isNull);
      expect(seasonAt(DateTime.utc(2026, 11, 2, 7, 59), define: ''), kRelicStorm);
      // A local time is converted: 23:00 in UTC−10 on Oct 23 is 09:00 UTC
      // on Oct 24, already in the season.
      expect(seasonAt(DateTime.utc(2026, 10, 24, 9).toLocal(), define: ''), kRelicStorm);
    });

    test('days left count down to 1 on the last day', () {
      expect(kMidwinterAirlift.daysLeft(_d(2026, 12, 18)), 16);
      expect(kMidwinterAirlift.daysLeft(_d(2026, 12, 31)), 3);
      expect(kMidwinterAirlift.daysLeft(_d(2027, 1, 2)), 1);
      expect(kMidwinterAirlift.daysLeft(_d(2027, 1, 3)), 0);
      expect(kRelicStorm.daysLeft(_d(2026, 10, 24)), 9);
      expect(kRelicStorm.daysLeft(_d(2026, 11, 1)), 1);
    });

    test('seasons never overlap', () {
      for (var day = _d(2027, 1, 1); day.year < 2029; day = day.add(const Duration(days: 1))) {
        expect(kSalvageSeasons.where((s) => s.covers(day)).length, lessThanOrEqualTo(1),
            reason: '$day');
      }
    });

    test('SEASON= forces a season or none', () {
      expect(seasonOn(_d(2026, 12, 20), define: 'none'), isNull);
      expect(seasonOn(_d(2026, 3, 10), define: 'relic_storm'), kRelicStorm);
      expect(seasonOn(_d(2026, 3, 10), define: 'midwinter_airlift'), kMidwinterAirlift);
      expect(seasonOn(_d(2026, 12, 20), define: 'bogus'), kMidwinterAirlift, reason: 'unknown id: by date');
    });

    test('radio lines fit and come from the cast', () {
      final ids = <String>{};
      for (final s in kSalvageSeasons) {
        expect(ids.add(s.id), isTrue);
        expect(s.line.length, lessThanOrEqualTo(kMaxBeatChars), reason: s.id);
        expect(Callsign.all, contains(s.callsign), reason: s.id);
        expect(s.name.length, lessThanOrEqualTo(20), reason: 'hangar chip');
      }
    });
  });

  group('season odds', () {
    test('Relic Storm: about 45% curses, featured curses come up more', () {
      final (base, baseCounts) = _roll(const SalvageContext());
      final (good, counts) = _roll(const SalvageContext(season: kRelicStorm));
      expect(base, closeTo(kSalvageGoodChance, 0.02));
      expect(good, closeTo(0.55, 0.02));
      double share(Map<SalvageEffect, int> c, SalvageEffect e) {
        final curses = c.entries.where((x) => !salvageSpec(x.key).good).fold(0, (a, x) => a + x.value);
        return (c[e] ?? 0) / curses;
      }

      for (final e in [SalvageEffect.sporeTrip, SalvageEffect.blackout, SalvageEffect.hiccups]) {
        expect(share(counts, e), greaterThan(1.4 * share(baseCounts, e)), reason: e.name);
      }
      expect(share(counts, SalvageEffect.sputter), lessThan(share(baseCounts, SalvageEffect.sputter)));
    });

    test('Midwinter Airlift: boons favoured, Lucky Salvage and Top-off featured', () {
      final (_, baseCounts) = _roll(const SalvageContext());
      final (good, counts) = _roll(const SalvageContext(season: kMidwinterAirlift));
      expect(good, closeTo(0.8, 0.02));
      for (final e in [SalvageEffect.lucky, SalvageEffect.topOff]) {
        expect(counts[e]! / 20000, greaterThan(1.4 * baseCounts[e]! / 20000), reason: e.name);
      }
      expect(kMidwinterAirlift.cacheChance, greaterThan(NarrowHaulGame.kSalvageChance));
      expect(kMidwinterAirlift.quipFor(salvageSpec(SalvageEffect.lucky)), contains('+${2 * kLuckyCoins}'));
      expect(kRelicStorm.quipFor(salvageSpec(SalvageEffect.lucky)), salvageSpec(SalvageEffect.lucky).quip);
    });

    test('Relic Storm: more caches than year-round, fewer than Midwinter', () {
      expect(kRelicStorm.cacheChance, 0.5);
      expect(kMidwinterAirlift.cacheChance, 0.6);
      expect(kRelicStorm.cacheChance, greaterThan(NarrowHaulGame.kSalvageChance));
      expect(kRelicStorm.blurb, contains('more caches'));
    });

    test('the Grit line names a season\'s multiplier', () {
      final spore = salvageSpec(SalvageEffect.sporeTrip);
      final plain = gritXpLine(spore);
      expect(plain.label, 'Grit: Spore Trip');
      expect(plain.xp, kSalvageGritXp);
      final storm = gritXpLine(spore, mul: kRelicStorm.gritMul);
      expect(storm.label, 'Grit ×2: Spore Trip');
      expect(storm.xp, 2 * kSalvageGritXp);
      expect(gritXpLine(spore, mul: kMidwinterAirlift.gritMul).label, 'Grit: Spore Trip');
    });

    test('fairness holds in every season', () {
      for (final season in kSalvageSeasons) {
        final rng = math.Random(9);
        for (var i = 0; i < 3000; i++) {
          expect(pickSalvage(rng, SalvageContext(season: season, lastWasCurse: true)).good, isTrue);
          expect(pickSalvage(rng, SalvageContext(season: season, nearPad: true)).good, isTrue);
        }
        // Context-only effects stay in their context.
        final (_, counts) = _roll(SalvageContext(season: season, unarmed: false), n: 6000);
        expect(counts.keys, isNot(contains(SalvageEffect.stealth)));
        expect(counts.keys, isNot(contains(SalvageEffect.heavyHeart)));
        expect(counts.keys, isNot(contains(SalvageEffect.ammoCache)));
        // A chaos daily keeps its 50/50; the featured effects still apply.
        final (chaosGood, _) = _roll(SalvageContext(season: season, chaos: true));
        expect(chaosGood, closeTo(kSalvageChaosGoodChance, 0.02), reason: season.id);
      }
    });
  });

  group('seasons in the game', () {
    final h = GameHarness();
    setUpAll(h.boot);
    setUp(() => ProgressService.clock = () => DateTime.utc(2026, 12, 20, 12));
    tearDown(() {
      ProgressService.clock = DateTime.now;
      h.game
        ..debugNoSalvage = true
        ..demoMode = false
        ..salvageRng = math.Random();
    });

    Future<NarrowHaulGame> load(String id, {bool salvage = true}) async {
      final game = h.game;
      await h.loadLevel(levelIndexOf(id));
      game
        ..debugNoSalvage = !salvage
        ..salvageRng = _LoadedDice();
      await game.loadCurrentLevel(retry: true);
      await game.ready();
      return game;
    }

    test('a season shapes the caches, the pay and the analytics', () async {
      final game = await load('mine_01');
      expect(game.flightSeason, kMidwinterAirlift);
      final cache = game.salvageCache!;
      expect(cache.look, CacheLook.frost);
      final mark = Analytics.debugLog.length;
      game.debugCollectSalvage(cache);
      final opened = Analytics.debugLog.sublist(mark).where((e) => e.$1 == 'salvage_opened').single;
      expect(opened.$2['season'], 'midwinter_airlift');
      game.debugApplySalvage(salvageSpec(SalvageEffect.lucky));
      expect(game.debugLuckyCoins, kLuckyCoins * 2);
    });

    test('outside a season the analytics say none', () async {
      ProgressService.clock = () => DateTime.utc(2026, 3, 10, 12);
      final game = await load('mine_01');
      expect(game.flightSeason, isNull);
      expect(game.salvageCache!.look, CacheLook.standard);
      final mark = Analytics.debugLog.length;
      game.debugCollectSalvage(game.salvageCache!);
      final opened = Analytics.debugLog.sublist(mark).where((e) => e.$1 == 'salvage_opened').single;
      expect(opened.$2['season'], 'none');
    });

    test('no season for the autopilot, in demos or in the tutorial', () async {
      expect((await load('mine_01', salvage: false)).flightSeason, isNull, reason: 'bot');
      expect((await load('tut_04')).flightSeason, isNull, reason: 'TMX');
      final game = await load('mine_01');
      expect(game.flightSeason, isNotNull);
      game.demoMode = true;
      await game.loadCurrentLevel(retry: true);
      await game.ready();
      expect(game.flightSeason, isNull, reason: 'demo');
      expect(game.salvageCache, isNull);
    });
  });

  group('hangar chip', () {
    tearDown(() => ProgressService.clock = DateTime.now);

    for (final size in const [Size(844, 390), Size(568, 320), Size(1366, 1024)]) {
      testWidgets('shows the season and fits at $size', (tester) async {
        SharedPreferences.setMockInitialValues({'credits_seen': true, 'save_v2': true, 'save_v3': true});
        await ProgressService.init();
        ProgressService.clock = () => DateTime.utc(2026, 12, 20, 12);
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpWidget(MaterialApp(
          theme: ThemeData.dark(),
          home: Scaffold(body: MenuOverlay(game: NarrowHaulGame())),
        ));
        await tester.pump(const Duration(milliseconds: 400));
        expect(tester.takeException(), isNull);
        expect(find.text('MIDWINTER AIRLIFT · 14D'), findsOneWidget);
      });
    }

    testWidgets('no chip outside a season', (tester) async {
      SharedPreferences.setMockInitialValues({'credits_seen': true, 'save_v2': true, 'save_v3': true});
      await ProgressService.init();
      ProgressService.clock = () => DateTime.utc(2026, 3, 10, 12);
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(body: MenuOverlay(game: NarrowHaulGame())),
      ));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.textContaining('MIDWINTER'), findsNothing);
      expect(find.textContaining('RELIC STORM'), findsNothing);
    });
  });
}

/// Dice that always roll a cache, the first spot and the first boon.
class _LoadedDice implements math.Random {
  @override
  double nextDouble() => 0;
  @override
  int nextInt(int max) => 0;
  @override
  bool nextBool() => false;
}
