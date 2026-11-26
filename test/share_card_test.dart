import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/level/cave/geom.dart';
import 'package:narrow_haul/game/level/level_data.dart';
import 'package:narrow_haul/game/level/level_def.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/level/theme_spec.dart';
import 'package:narrow_haul/game/level/tiled_level_loader.dart';
import 'package:narrow_haul/game/route/flight_route.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/ship/ship_spec.dart';
import 'package:narrow_haul/ui/share_card.dart';
import 'package:narrow_haul/ui/share_run.dart';
import 'package:share_plus/share_plus.dart';

import 'helpers/levels.dart';

/// Set to a directory to write the rendered sample cards there.
final _outDir = Platform.environment['SHARE_CARD_OUT'];

FlightRoute _route(String saveId) => FlightRoute.fromJson(
  jsonDecode(File('assets/routes/$saveId.json').readAsStringSync())
      as Map<String, dynamic>,
);

Future<LevelData> _level(String id) async {
  final def = LevelRegistry.flat[levelIndexOf(id)];
  return switch (def) {
    CaveLevelDef() => buildCaveLevelData(def),
    TmxLevelDef() => loadLevelFromTmx(def.assetPath, levelIndex: levelIndexOf(id)),
  };
}

ShareCardInfo _info({
  String mission = 'Shaft Seven',
  String? badge,
  String? tier,
  String sprite = 'ship.png',
}) => ShareCardInfo(
  mission: mission,
  world: 'Rustshaft Mines',
  stars: 2,
  time: '42.3s',
  fuelPct: 64,
  badge: badge,
  dailyTier: tier,
  shipSprite: sprite,
);

ShareCardScene _scene({int legs = 1}) => ShareCardScene(
  theme: tutorialTheme,
  worldW: 100,
  worldH: 40,
  route: const [Pt(10, 10), Pt(20, 12), Pt(30, 14)],
  spawn: const Pt(10, 10),
  pods: [for (var i = 0; i < legs; i++) Pt(20.0 + i, 12)],
  pads: [
    for (var i = 0; i < legs; i++)
      Rect.fromCenter(center: Offset(30.0 + i * 10, 14), width: 3, height: 1),
  ],
);

void _expectPng(Uint8List bytes) {
  expect(bytes.sublist(0, 8), [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
  final d = ByteData.sublistView(bytes);
  expect(d.getUint32(16), kShareCardW.toInt());
  expect(d.getUint32(20), kShareCardH.toInt());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('layout', () {
    test('a career run: world header, stats, no tagline', () {
      final l = layoutShareCard(_info(), _scene());
      expect(l.header, 'RUSTSHAFT MINES');
      expect(l.title, 'SHAFT SEVEN');
      expect(l.stars, 2);
      expect(l.stats, [('TIME', '42.3s'), ('FUEL LEFT', '64%')]);
      expect(l.badge, isNull);
      expect(l.tagline, isNull);
      expect(l.footer, 'zafrk.com/narrow-haul');
      expect(l.pods.single.label, 'POD');
      expect(l.pads.single.label, 'PAD');
      expect(l.spawn.label, 'START');
    });

    test('the badge shows when earned', () {
      final l = layoutShareCard(_info(badge: 'FLAWLESS'), _scene());
      expect(l.badge, 'FLAWLESS');
    });

    test('a daily names the tier and dares', () {
      final l = layoutShareCard(_info(tier: 'Line'), _scene());
      expect(l.header, 'DAILY DISPATCH · LINE PILOTS');
      expect(l.tagline, 'Can you beat it?');
    });

    test('an Expedition marks every pod and pad', () {
      final l = layoutShareCard(_info(), _scene(legs: 3));
      expect([for (final m in l.pods) m.label], ['POD 1', 'POD 2', 'POD 3']);
      expect([for (final m in l.pads) m.label], ['PAD A', 'PAD B', 'PAD C']);
    });

    test('long names get a smaller title', () {
      expect(layoutShareCard(_info(), _scene()).titleSize, 40);
      expect(
        layoutShareCard(_info(mission: 'A very long mission name here'), _scene()).titleSize,
        lessThan(40),
      );
    });

    test('the route and markers fit inside the map plate', () {
      final s = _scene(legs: 3);
      final l = layoutShareCard(_info(), s);
      final plate = kShareMapRect.inflate(0.5);
      for (final p in s.route) {
        expect(plate.contains(l.toCard(p)), isTrue);
      }
      for (final m in [l.spawn, ...l.pods, ...l.pads]) {
        expect(plate.contains(m.at), isTrue);
      }
      // The crop stays inside the world where it can.
      expect(l.toCard(const Pt(0, 0)).dx, lessThanOrEqualTo(kShareMapRect.left + 0.01));
    });

    test('scene from a cave Expedition has every leg', () async {
      final d = await _level('exp_00');
      final s = ShareCardScene.fromLevel(d, route: _route('exp_00'));
      expect(s.isExpedition, isTrue);
      expect(s.pads.length, d.legs.length);
      expect(s.route, isNotEmpty);
      expect(s.caveLoops, isNotEmpty);
    });
  });

  group('render', () {
    setUpAll(() async {
      final font = FontLoader('RussoOne')
        ..addFont(rootBundle.load('assets/fonts/RussoOne-Regular.ttf'));
      await font.load();
    });

    Future<Uint8List> render(
      WidgetTester tester,
      String id,
      ShareCardInfo info,
    ) async {
      final bytes = await tester.runAsync(() async {
        final d = await _level(id);
        final scene = ShareCardScene.fromLevel(d, route: _route(id));
        return renderShareCard(
          info,
          scene,
          ship: await loadShareShip(info.shipSprite),
        );
      });
      _expectPng(bytes!);
      final out = _outDir;
      if (out != null) {
        Directory(out).createSync(recursive: true);
        File('$out/$id${info.dailyTier == null ? '' : '_daily'}.png').writeAsBytesSync(bytes);
      }
      return bytes;
    }

    testWidgets('a cave career run with a badge', (tester) async {
      final i = levelIndexOf('mine_04');
      await render(
        tester,
        'mine_04',
        ShareCardInfo(
          mission: LevelRegistry.flat[i].name,
          world: LevelRegistry.worldOf(i).$1.name,
          stars: 3,
          time: '41.7s',
          fuelPct: 72,
          badge: 'FLAWLESS · NEW BEST −2.4 s',
          shipSprite: LevelRegistry.shipFor(i).sprite,
        ),
      );
    });

    testWidgets('a tutorial run', (tester) async {
      final i = levelIndexOf('tut_04');
      await render(
        tester,
        'tut_04',
        ShareCardInfo(
          mission: LevelRegistry.flat[i].name,
          world: LevelRegistry.worldOf(i).$1.name,
          stars: 2,
          time: '23.9s',
          fuelPct: 48,
        ),
      );
    });

    testWidgets('a daily', (tester) async {
      final i = levelIndexOf('ice_03');
      await render(
        tester,
        'ice_03',
        ShareCardInfo(
          mission: LevelRegistry.flat[i].name,
          world: LevelRegistry.worldOf(i).$1.name,
          stars: 3,
          time: '1m02s',
          fuelPct: 55,
          badge: 'BEST FUEL',
          dailyTier: 'Senior',
          shipSprite: LevelRegistry.shipFor(i).sprite,
        ),
      );
    });

    testWidgets('an Expedition', (tester) async {
      final i = levelIndexOf('exp_00');
      await render(
        tester,
        'exp_00',
        ShareCardInfo(
          mission: LevelRegistry.flat[i].name,
          world: LevelRegistry.worldOf(i).$1.name,
          stars: 3,
          time: '2m48s',
          fuelPct: 61,
          shipSprite: LevelRegistry.shipFor(i).sprite,
        ),
      );
    });

    test('a missing ship sprite falls back to the Kestrel', () async {
      expect(await loadShareShip('no_such_ship.png'), isNotNull);
      expect(kKestrel.sprite, 'ship.png');
    });
  });

  group('sharing', () {
    late List<ShareParams> shared;
    setUp(() {
      shared = [];
      debugShareSink = (p) async => shared.add(p);
    });
    tearDown(() => debugShareSink = null);

    Future<void> tapShare(
      WidgetTester tester,
      Future<Uint8List> Function()? card,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () {},
                child: Builder(
                  builder: (ctx) {
                    _ctx = ctx;
                    return const Text('Share');
                  },
                ),
              ),
            ),
          ),
        ),
      );
      await tester.runAsync(
        () => shareRun(
          _ctx,
          'hello',
          levelId: 'mine_04',
          daily: false,
          card: card,
          tempDir: () => Directory.systemTemp.createTemp('share_card'),
        ),
      );
    }

    testWidgets('the card goes with the text', (tester) async {
      await tapShare(tester, () async => Uint8List.fromList([1, 2, 3]));
      expect(shared.single.text, 'hello');
      expect(shared.single.files, hasLength(1));
      expect(shared.single.files!.single.mimeType, 'image/png');
      expect(Analytics.debugLog.last.$2['image'], 1);
    });

    testWidgets('a render failure still shares the text', (tester) async {
      await tapShare(tester, () async => throw StateError('boom'));
      expect(shared.single.text, 'hello');
      expect(shared.single.files ?? const [], isEmpty);
      expect(Analytics.debugLog.last.$1, 'run_shared');
      expect(Analytics.debugLog.last.$2['image'], 0);
    });

    testWidgets('a slow render shares the text', (tester) async {
      await tapShare(tester, () => Completer<Uint8List>().future);
      expect(shared.single.text, 'hello');
      expect(shared.single.files ?? const [], isEmpty);
    });
  });
}

late BuildContext _ctx;
