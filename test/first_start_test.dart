// A new pilot's first start: play first, story and sign-in after
// (FirstStart, beginPlay, the result flow's chapter card, deferred
// Play Games / Game Center sign-in).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/app/bootstrap.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/overlay_ids.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/dispatch.dart';
import 'package:narrow_haul/game/services/first_start.dart';
import 'package:narrow_haul/game/services/games_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/ui/story_card.dart';

import 'autopilot/harness.dart';
import 'helpers/pump.dart';

/// In-memory Play Games / Game Center.
class _FakeBackend implements GamesBackend {
  int signIns = 0;
  String? save;

  @override
  Future<bool> signIn() async {
    signIns++;
    return true;
  }

  @override
  Future<void> unlockAchievement(String localId) async {}
  @override
  Future<void> submitStars(int stars) async {}
  @override
  Future<String?> loadSave(String slot) async => save;
  @override
  Future<void> writeSave(String slot, String data) async => save = data;
  @override
  Future<void> showAchievements() async {}
  @override
  Future<void> showLeaderboard() async {}
  @override
  Future<void> submitDailyTime(DispatchTier tier, int ms) async {}
  @override
  Future<void> showDailyLeaderboard(DispatchTier tier) async {}

  @override
  Future<int?> dailyRank(DispatchTier tier) async => null;
}

Future<void> _yield() async {
  for (var i = 0; i < 3; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  final introKey = FirstStart.trainingIntroKey;

  group('FirstStart.isFreshCareer', () {
    test('an empty save is fresh, and only LAUNCH on tut_01 skips the briefing', () async {
      await freshSave();
      expect(introKey, 'intro_tutorial');
      expect(FirstStart.isFreshCareer(), isTrue);
      expect(FirstStart.launchesWithoutBriefing(0), isTrue);
      expect(FirstStart.launchesWithoutBriefing(1), isFalse);
    });

    test('any star ends it, career or Expedition', () async {
      await freshSave({'stars2_${LevelRegistry.defAt(4).saveId}': 1});
      expect(FirstStart.isFreshCareer(), isFalse);
      final exp = LevelRegistry.flat.lastWhere((d) => d.saveId.startsWith('exp_'));
      await freshSave({'stars2_${exp.saveId}': 2});
      expect(FirstStart.isFreshCareer(), isFalse);
    });

    test('the Training Grounds chapter seen ends it', () async {
      await freshSave({'story_intro_tutorial': true});
      expect(FirstStart.isFreshCareer(), isFalse);
      expect(FirstStart.launchesWithoutBriefing(0), isFalse);
    });
  });

  group('first start in the game', () {
    final h = GameHarness();
    setUpAll(() async {
      await h.boot();
      for (final id in [OverlayIds.briefing, OverlayIds.story]) {
        h.game.overlays.addEntry(id, (_, _) => const SizedBox());
      }
    });

    Future<void> launch() async {
      final g = h.game;
      g.debugNoCrates = true;
      g.debugNoSalvage = true;
      g.overlays.removeAll(g.overlays.activeOverlays.toList());
      g.overlays.add(OverlayIds.menu);
      await g.beginPlay();
      await g.ready();
      await _yield();
    }

    test('fresh career: LAUNCH flies tut_01 with no briefing or story', () async {
      final g = h.game;
      expect(FirstStart.isFreshCareer(), isTrue);
      final mark = Analytics.debugLog.length;
      await launch();
      expect(g.overlays.isActive(OverlayIds.briefing), isFalse);
      expect(g.overlays.isActive(OverlayIds.story), isFalse);
      expect(g.overlays.isActive(OverlayIds.menu), isFalse);
      expect(g.runState, RunState.playing);
      expect(g.currentLevelDef.saveId, LevelRegistry.defAt(0).saveId);
      final start = Analytics.debugLog
          .sublist(mark)
          .lastWhere((e) => e.$1 == 'level_start')
          .$2;
      expect(start['fresh'], 1);
      expect(
        Analytics.debugLog.sublist(mark).where((e) => e.$1 == 'briefing_opened'),
        isEmpty,
      );
    });

    test('the first tut_01 delivery shows the Training Grounds chapter once', () async {
      final g = h.game;
      await g.debugDeliver();
      expect(g.runState, RunState.won);
      expect(g.showStoryOutroIfDue(), isTrue);
      expect(g.overlays.isActive(OverlayIds.story), isTrue);
      expect(g.storyChapterIntro, isTrue);
      expect(g.storyOutroWorld, LevelRegistry.worlds.first);
      expect(ProgressService.instance.storySeen(introKey), isTrue);
      expect(FirstStart.isFreshCareer(), isFalse);
      g.closeStoryOutro();
      expect(g.overlays.isActive(OverlayIds.story), isFalse);
      expect(g.storyChapterIntro, isFalse);

      // Never again: not on this result screen, not on a later delivery.
      expect(g.showStoryOutroIfDue(), isFalse);
      await h.loadLevel(0);
      await g.debugDeliver();
      expect(g.showStoryOutroIfDue(), isFalse);
      g.backToMenu();
    });

    test('a returning career: LAUNCH briefs the next new mission as before', () async {
      final g = h.game;
      await launch();
      // tut_01 has a star now: LAUNCH briefs tut_02.
      expect(g.overlays.isActive(OverlayIds.briefing), isTrue);
      expect(g.briefingLevel, 1);
      expect(g.overlays.isActive(OverlayIds.menu), isTrue);
      g.closeBriefing();
    });

    test('chapter read but nothing flown: LAUNCH briefs tut_01 as before', () async {
      final g = h.game;
      await freshSave({'story_intro_tutorial': true});
      expect(FirstStart.isFreshCareer(), isFalse);
      await launch();
      expect(g.overlays.isActive(OverlayIds.briefing), isTrue);
      expect(g.briefingLevel, 0);
      g.closeBriefing();
    });
  });

  testWidgets('the story overlay shows the prologue after a first delivery', (tester) async {
    await freshSave();
    final game = NarrowHaulGame()
      ..storyOutroWorld = LevelRegistry.worlds.first
      ..storyChapterIntro = true;
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: StoryChapterOverlay(game: game))),
    );
    await tester.pump();
    expect(find.byKey(const ValueKey('chapter-card')), findsOneWidget);
    expect(find.textContaining('OPERATION LIFELINE'), findsOneWidget);
  });

  group('Play Games / Game Center sign-in', () {
    setUp(GamesService.debugReset);
    tearDown(GamesService.debugReset);

    test('a fresh install waits for the first delivery', () async {
      await freshSave();
      final fake = _FakeBackend();
      await startGamesService(backend: fake, signInShowsSheet: true);
      expect(fake.signIns, 0);
      expect(GamesService.initDeferredPending, isTrue);
      expect(GamesService.signedIn.value, isFalse);

      await GamesService.releaseDeferredInit();
      expect(fake.signIns, 1);
      expect(GamesService.signedIn.value, isTrue);
      expect(fake.save, isNotNull, reason: 'the cloud save syncs on sign-in');

      await GamesService.releaseDeferredInit();
      expect(fake.signIns, 1, reason: 'once');
    });

    test('a release before the privacy prompts end signs in at once', () async {
      await freshSave();
      await GamesService.releaseDeferredInit();
      final fake = _FakeBackend();
      await startGamesService(backend: fake, signInShowsSheet: true);
      expect(fake.signIns, 1);
      expect(GamesService.initDeferredPending, isFalse);
    });

    test('Android (no sign-in sheet) signs a fresh install in at once', () async {
      await freshSave();
      final fake = _FakeBackend();
      await startGamesService(backend: fake, signInShowsSheet: false);
      expect(fake.signIns, 1);
      expect(GamesService.initDeferredPending, isFalse);
    });

    test('a returning pilot signs in right away', () async {
      await freshSave({'stars2_${LevelRegistry.defAt(0).saveId}': 3});
      final fake = _FakeBackend();
      await startGamesService(backend: fake, signInShowsSheet: true);
      expect(fake.signIns, 1);
      expect(GamesService.signedIn.value, isTrue);
    });
  });

  group('deferred sign-in in the game', () {
    final h = GameHarness();
    setUpAll(h.boot);
    setUp(GamesService.debugReset);
    tearDown(GamesService.debugReset);

    test('opening Settings starts it', () async {
      final fake = _FakeBackend();
      await startGamesService(backend: fake, signInShowsSheet: true);
      expect(fake.signIns, 0);
      h.game.overlays.add(OverlayIds.menu);
      h.game.openScreen(OverlayIds.settings);
      await _yield();
      expect(fake.signIns, 1);
      h.game.closeSettings();
    });

    test('the first delivery starts it', () async {
      final fake = _FakeBackend();
      await startGamesService(backend: fake, signInShowsSheet: true);
      await h.loadLevel(0);
      expect(fake.signIns, 0);
      await h.game.debugDeliver();
      await _yield();
      expect(fake.signIns, 1);
      h.game.backToMenu();
    });
  });
}
