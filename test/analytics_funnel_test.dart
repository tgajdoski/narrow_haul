// First-session funnel analytics: intro_done, briefing_opened, screen_view,
// setting_changed, rewarded_offered and level_end's camera.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/overlay_ids.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/monetization_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/ship/flight_tuning.dart';
import 'package:narrow_haul/ui/launch_intro.dart';
import 'package:narrow_haul/ui/rewarded_button.dart';

import 'autopilot/harness.dart';
import 'helpers/pump.dart';

List<(String, Map<String, Object>)> _since(int mark) =>
    Analytics.debugLog.sublist(mark);

List<Map<String, Object>> _events(int mark, String name) => [
  for (final e in _since(mark))
    if (e.$1 == name) e.$2,
];

void main() {
  group('game funnel events', () {
    final h = GameHarness();
    setUpAll(() async {
      await h.boot();
      for (final id in [OverlayIds.briefing, OverlayIds.story]) {
        h.game.overlays.addEntry(id, (_, _) => const SizedBox());
      }
    });
    setUp(Analytics.debugLog.clear);

    test('intro_done: once per start, back key counts as a skip', () {
      final game = h.game;
      game.introVisible.value = true;
      game.creditsVisible.value = false;
      expect(game.handleBack(), isTrue);
      final done = _events(0, 'intro_done').single;
      expect(done['kind'], 'intro');
      expect(done['skipped'], 1);
      expect(done['seconds'], isA<num>());

      // A credits replay from Settings later isn't the start-up cover.
      game.introClosed('credits');
      expect(_events(0, 'intro_done'), hasLength(1));
    });

    test('briefing_opened says where it came from', () async {
      final game = h.game;
      // Training Grounds chapter read, nothing flown: LAUNCH briefs tut_01
      // (a fresh career flies it at once, test/first_start_test.dart).
      await ProgressService.instance.markStorySeen('intro_tutorial');
      await game.beginPlay();
      var e = _events(0, 'briefing_opened').single;
      expect(e['level_name'], LevelRegistry.defAt(0).saveId);
      expect(e['from'], 'hangar_launch');
      game.closeBriefing();

      var mark = Analytics.debugLog.length;
      game.openBriefing(3);
      e = _events(mark, 'briefing_opened').single;
      expect(e['level_name'], LevelRegistry.defAt(3).saveId);
      expect(e['from'], 'map');
      game.closeBriefing();

      mark = Analytics.debugLog.length;
      game.openDailyBriefing();
      e = _events(mark, 'briefing_opened').single;
      expect(e['from'], 'daily');
      expect(e['level_name'], isNotEmpty);
      game.closeBriefing();
    });

    test('screen_view once per appearance, never for a re-add', () {
      final game = h.game;
      expect(game.overlays.isActive(OverlayIds.menu), isTrue);
      game.openScreen(OverlayIds.levelSelect);
      var views = _events(0, 'screen_view');
      expect(views.map((v) => v['screen_name']), [OverlayIds.levelSelect]);
      expect(views.single['screen_class'], OverlayIds.levelSelect);

      // Already up: adding it again is no new screen.
      game.overlays.add(OverlayIds.levelSelect);
      game.openScreen(OverlayIds.levelSelect);
      expect(_events(0, 'screen_view'), hasLength(1));

      game.closeScreen(OverlayIds.levelSelect);
      views = _events(0, 'screen_view');
      expect(views.last['screen_name'], OverlayIds.menu);
      expect(views, hasLength(2));
    });

    test('setting_changed only for a real change', () async {
      final p = ProgressService.instance;
      final camera = p.cameraMode ?? FlightTuning.camera.name;
      final other = CameraMode.values.firstWhere((m) => m.name != camera).name;
      await p.setCameraMode(other);
      await p.setCameraMode(other);
      final e = _events(0, 'setting_changed').single;
      expect(e, {'key': 'camera_mode', 'setting_value': other});

      final mark = Analytics.debugLog.length;
      await p.setMusicEnabled(!p.musicEnabled);
      final music = _events(mark, 'setting_changed').single;
      expect(music['key'], 'music');
      expect(music['setting_value'], p.musicEnabled ? 'on' : 'off');
      await p.setMusicEnabled(!p.musicEnabled); // put it back
      await p.setCameraMode(camera);
    });

    test('level_end carries the camera mode', () async {
      await h.loadLevel(0);
      final mark = Analytics.debugLog.length;
      await h.game.debugDeliver();
      final end = _events(mark, 'level_end').single;
      expect(end['camera'], FlightTuning.camera.name);
      expect(end['steer'], isNotEmpty);
      h.game.backToMenu();
    });
  });

  group('widgets', () {
    setUp(Analytics.debugLog.clear);

    testWidgets('rewarded_offered once, when the button first shows', (tester) async {
      final ready = MonetizationService.instance.rewardedReady;
      final before = ready.value;
      addTearDown(() => ready.value = before);
      ready.value = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RewardedButton(
              label: 'Continue',
              note: 'watch an ad',
              icon: Icons.play_arrow,
              placement: 'continue',
              onReward: () {},
            ),
          ),
        ),
      );
      expect(_events(0, 'rewarded_offered'), isEmpty);

      ready.value = true;
      await tester.pump();
      ready.value = false;
      await tester.pump();
      ready.value = true;
      await tester.pump();
      expect(_events(0, 'rewarded_offered'), [
        {'placement': 'continue'},
      ]);
    });

    testWidgets('a tap that closes the launch intro reports a skip', (tester) async {
      tester.view.physicalSize = const Size(844, 390);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var skips = 0;
      var done = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: LaunchIntro(
            ready: Future<void>.value(),
            onDone: () => done++,
            onSkip: () => skips++,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.byType(LaunchIntro));
      await tester.tap(find.byType(LaunchIntro));
      await advance(tester, const Duration(milliseconds: 600));
      expect(skips, 1);
      expect(done, 1);
    });
  });
}
