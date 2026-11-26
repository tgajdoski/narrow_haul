import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/app/deep_link.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';

import 'autopilot/harness.dart';

void main() {
  group('parseDeepLink', () {
    DeepLinkTarget p(String s) => parseDeepLink(Uri.parse(s));

    test('routes', () {
      expect(p('narrowhaul://daily'), DeepLinkTarget.daily);
      expect(p('narrowhaul://event'), DeepLinkTarget.event);
      expect(p('narrowhaul://hangar'), DeepLinkTarget.hangar);
    });

    test('case, slashes, path, query and fragment do not matter', () {
      expect(p('NarrowHaul://DAILY'), DeepLinkTarget.daily);
      expect(p('narrowhaul://event/'), DeepLinkTarget.event);
      expect(p('narrowhaul://event/midwinter?utm=store#x'), DeepLinkTarget.event);
      expect(p('narrowhaul:daily'), DeepLinkTarget.daily);
      expect(p('narrowhaul:///event'), DeepLinkTarget.event);
    });

    test('unknown routes and other schemes open the hangar', () {
      expect(p('narrowhaul://'), DeepLinkTarget.hangar);
      expect(p('narrowhaul://garage'), DeepLinkTarget.hangar);
      expect(p('https://zafrk.com/narrow-haul/'), DeepLinkTarget.hangar);
      expect(p('https://daily'), DeepLinkTarget.hangar);
    });

    test('only daily and event open the briefing', () {
      expect(DeepLinkTarget.daily.opensDailyBriefing, isTrue);
      expect(DeepLinkTarget.event.opensDailyBriefing, isTrue);
      expect(DeepLinkTarget.hangar.opensDailyBriefing, isFalse);
    });
  });

  group('DeepLinkInbox', () {
    test('holds a link until ready, then delivers it once', () {
      final inbox = DeepLinkInbox()..offer(DeepLinkTarget.event);
      final opened = <DeepLinkTarget>[];
      expect(inbox.tryDeliver(ready: false, open: opened.add), isFalse);
      expect(inbox.pending, DeepLinkTarget.event);
      expect(inbox.tryDeliver(ready: true, open: opened.add), isTrue);
      expect(inbox.tryDeliver(ready: true, open: opened.add), isFalse);
      expect(opened, [DeepLinkTarget.event]);
    });

    test('the newest link wins; hangar clears a waiting one', () {
      final inbox = DeepLinkInbox()
        ..offer(DeepLinkTarget.daily)
        ..offer(DeepLinkTarget.event);
      expect(inbox.pending, DeepLinkTarget.event);
      inbox.offer(DeepLinkTarget.hangar);
      expect(inbox.pending, isNull);
    });
  });

  test('game waits for the hangar, then opens the daily briefing', () async {
    final h = GameHarness();
    await h.boot();
    final game = h.game..overlays.addEntry('briefing', (_, _) => const SizedBox());
    final active = game.overlays.activeOverlays;
    expect(game.isLoaded, isTrue);
    expect(active, contains('menu'));

    // Fresh save: the first-launch credits cover the hangar.
    expect(game.creditsVisible.value, isTrue);
    expect(game.readyForDeepLink, isFalse);
    game.creditsVisible.value = false;
    game.introVisible.value = false;
    expect(game.readyForDeepLink, isTrue);

    // Not in a sub-screen…
    game.overlays
      ..clear()
      ..add('levelSelect');
    expect(game.readyForDeepLink, isFalse);

    // …nor mid-flight.
    game.overlays
      ..clear()
      ..add('menu');
    game.runState = RunState.playing;
    expect(game.readyForDeepLink, isFalse);
    game.runState = RunState.menu;
    expect(game.readyForDeepLink, isTrue);

    game.openDeepLink(DeepLinkTarget.hangar);
    expect(active, ['menu']);

    // A mission briefing gives way to the daily's.
    game.openBriefing(3);
    expect(game.briefingDaily, isFalse);
    game.openDeepLink(DeepLinkTarget.event);
    expect(active, containsAll(['menu', 'briefing']));
    expect(game.briefingDaily, isTrue);
  });
}
