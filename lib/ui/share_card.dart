// The share card: a 1200×630 PNG of a delivered run (the cave, the flown
// route in gold, the ship and the result) attached to the Share text.
// Drawn off-screen with dart:ui, no widget tree. [layoutShareCard] is pure
// (what appears, where the map sits); [renderShareCard] only paints it.
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart' show Colors;
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:narrow_haul/game/level/cave/geom.dart';
import 'package:narrow_haul/game/level/level_data.dart';
import 'package:narrow_haul/game/level/theme_spec.dart';
import 'package:narrow_haul/game/route/flight_route.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/ui/fonts.dart';
import 'package:narrow_haul/ui/kit/shapes.dart';
import 'package:narrow_haul/ui/kit/tokens.dart';

/// Card size in pixels (the usual chat / og:image preview).
const double kShareCardW = 1200;
const double kShareCardH = 630;

/// Small print in the card's corner.
const kShareCardFooter = 'zafrk.com/narrow-haul';

/// Where the map plate and the result plate sit on the card.
const Rect kShareMapRect = Rect.fromLTWH(28, 28, 788, 574);
const Rect kSharePanelRect = Rect.fromLTWH(836, 28, 336, 574);

/// Where the route's bounds are fitted: the map plate less room for the
/// marker labels and the game's name.
final Rect kShareMapFitRect = Rect.fromLTRB(
  kShareMapRect.left + 56,
  kShareMapRect.top + 92,
  kShareMapRect.right - 56,
  kShareMapRect.bottom - 40,
);

/// The result side of the card.
class ShareCardInfo {
  const ShareCardInfo({
    required this.mission,
    required this.world,
    required this.stars,
    required this.time,
    required this.fuelPct,
    this.badge,
    this.dailyTier,
    this.shipSprite = 'ship.png',
  });

  final String mission;
  final String world;
  final int stars;

  /// Already formatted (`formatFlightTime`).
  final String time;
  final int fuelPct;

  /// FLAWLESS / NEW BEST −N s / BEST FUEL, as the result screen shows it.
  final String? badge;

  /// A daily dispatch: the tier's title ("Line").
  final String? dailyTier;

  /// Ship sprite path under `assets/`.
  final String shipSprite;
}

/// The map side of the card, in metres (y down, like the world).
class ShareCardScene {
  const ShareCardScene({
    required this.theme,
    required this.worldW,
    required this.worldH,
    this.caveLoops = const [],
    this.walls = const [],
    this.route = const [],
    this.towed = const [],
    required this.spawn,
    this.pods = const [],
    this.pads = const [],
  });

  /// From a loaded level (cave loops or TMX wall boxes) and the recorded
  /// flight (from launch on).
  factory ShareCardScene.fromLevel(LevelData d, {FlightRoute? route}) {
    final flown = route?.flown.toList() ?? const <RouteSample>[];
    // The first pod where it was hooked (a tutorial pod spawns anywhere in
    // its zone, so the loaded spot may not be the flown one).
    final attachT = route?.attachT;
    final hooked = route == null || attachT == null ? null : route.poseAt(attachT);
    return ShareCardScene(
      theme: d.theme,
      worldW: d.worldSize.x,
      worldH: d.worldSize.y,
      caveLoops: d.caveLoops,
      walls: [
        for (final w in d.walls)
          Rect.fromCenter(
            center: Offset(w.center.x, w.center.y),
            width: w.halfWidth * 2,
            height: w.halfHeight * 2,
          ),
      ],
      route: [for (final s in flown) Pt(s.x, s.y)],
      towed: [for (final s in flown) s.towing],
      spawn: Pt(d.shipSpawn.x, d.shipSpawn.y),
      pods: [
        for (final (i, l) in d.legs.indexed)
          i == 0 && hooked != null
              ? Pt(hooked.cx, hooked.cy)
              : Pt(l.cargoSpawn.x, l.cargoSpawn.y),
      ],
      pads: [
        for (final l in d.legs)
          Rect.fromCenter(
            center: Offset(l.goalCenter.x, l.goalCenter.y),
            width: l.goalHalfWidth * 2,
            height: l.goalHalfHeight * 2,
          ),
      ],
    );
  }

  final ThemeSpec theme;
  final double worldW;
  final double worldH;
  final List<List<Pt>> caveLoops;

  /// TMX wall boxes (metres).
  final List<Rect> walls;

  /// The flown ship path and, per point, whether the pod was in tow.
  final List<Pt> route;
  final List<bool> towed;
  final Pt spawn;

  /// Every leg's pod and pad (one each on a single haul).
  final List<Pt> pods;
  final List<Rect> pads;

  bool get isExpedition => pads.length > 1;
}

/// A marker on the map: card position and its label.
typedef ShareMarker = ({Offset at, String label});

/// Everything [renderShareCard] draws, decided without painting.
class ShareCardLayout {
  const ShareCardLayout({
    required this.header,
    required this.title,
    required this.titleSize,
    required this.stars,
    required this.stats,
    required this.badge,
    required this.tagline,
    required this.footer,
    required this.scale,
    required this.origin,
    required this.spawn,
    required this.pods,
    required this.pads,
  });

  /// World line, or "DAILY DISPATCH · LINE PILOTS".
  final String header;
  final String title;
  final double titleSize;

  /// Filled stars (of 3).
  final int stars;

  /// Label / value pairs.
  final List<(String, String)> stats;
  final String? badge;

  /// "Can you beat it?" on a daily.
  final String? tagline;
  final String footer;

  /// Map transform: card = origin + world × scale.
  final double scale;
  final Offset origin;

  final ShareMarker spawn;
  final List<ShareMarker> pods;
  final List<ShareMarker> pads;

  Offset toCard(Pt p) => origin + Offset(p.x, p.y) * scale;
}

/// Lays out the card: texts, and a fit of the route (plus spawn, pods and
/// pads, padded) into [kShareMapRect], grown to the plate's aspect and kept
/// inside the world where it can be. Labels are in [strings]' language
/// (English by default).
ShareCardLayout layoutShareCard(
  ShareCardInfo info,
  ShareCardScene scene, {
  AppLocalizations? strings,
}) {
  final s = strings ?? kEnglishStrings;
  final daily = info.dailyTier != null;
  final title = info.mission.toUpperCase();
  final titleSize = title.length <= 12
      ? 40.0
      : title.length <= 20
      ? 34.0
      : 28.0;

  // Bounds of what matters, in metres.
  final pts = <Pt>[
    ...scene.route,
    scene.spawn,
    ...scene.pods,
    for (final r in scene.pads) ...[Pt(r.left, r.top), Pt(r.right, r.bottom)],
  ];
  var minX = pts.map((p) => p.x).reduce(math.min);
  var maxX = pts.map((p) => p.x).reduce(math.max);
  var minY = pts.map((p) => p.y).reduce(math.min);
  var maxY = pts.map((p) => p.y).reduce(math.max);
  const pad = 2.0;
  minX -= pad;
  maxX += pad;
  minY -= pad;
  maxY += pad;
  // Fit into the plate minus room for the labels and the title, at most
  // 16 m across the plate.
  final inner = kShareMapFitRect;
  final scale = math.min(
    kShareMapRect.width / 16,
    math.min(inner.width / (maxX - minX), inner.height / (maxY - minY)),
  );
  // The plate's window onto the world: the bounds centred in the inner
  // rect, nudged to stay inside the world where it can.
  final w = kShareMapRect.width / scale;
  final h = kShareMapRect.height / scale;
  double place(double lo, double hi, double innerLo, double innerHi, double plateLo, double span, double world) {
    final c = (lo + hi) / 2;
    final innerC = (innerLo + innerHi) / 2;
    var start = c - (innerC - plateLo) / scale;
    if (span <= world) {
      // Keep the bounds inside the inner rect while clamping.
      final minStart = hi - (innerHi - plateLo) / scale;
      final maxStart = lo - (innerLo - plateLo) / scale;
      final lo2 = math.max(0.0, math.min(minStart, maxStart));
      final hi2 = math.min(world - span, math.max(minStart, maxStart));
      if (lo2 <= hi2) start = start.clamp(lo2, hi2);
    }
    return start;
  }

  final x0 = place(minX, maxX, inner.left, inner.right, kShareMapRect.left, w, scene.worldW);
  final y0 = place(minY, maxY, inner.top, inner.bottom, kShareMapRect.top, h, scene.worldH);
  final origin = kShareMapRect.topLeft - Offset(x0, y0) * scale;
  Offset at(Pt p) => origin + Offset(p.x, p.y) * scale;

  final multi = scene.isExpedition;
  return ShareCardLayout(
    header: daily
        ? s.shareCardDailyHeader(info.dailyTier!).toUpperCase()
        : info.world.toUpperCase(),
    title: title,
    titleSize: titleSize,
    stars: info.stars.clamp(0, 3),
    stats: [(s.shareCardTime, info.time), (s.shareCardFuelLeft, '${info.fuelPct}%')],
    badge: info.badge,
    tagline: daily ? s.shareCardTagline : null,
    footer: kShareCardFooter,
    scale: scale,
    origin: origin,
    spawn: (at: at(scene.spawn), label: s.shareCardStart),
    pods: [
      for (final (i, p) in scene.pods.indexed)
        (at: at(p), label: multi ? '${s.markerPod} ${i + 1}' : s.markerPod),
    ],
    pads: [
      for (final (i, r) in scene.pads.indexed)
        (
          at: at(Pt(r.center.dx, r.bottom)),
          label: multi
              ? '${s.markerPad} ${String.fromCharCode(65 + i)}'
              : s.markerPad,
        ),
    ],
  );
}

/// Loads a ship sprite from the bundle (the Kestrel's when it's missing).
Future<ui.Image?> loadShareShip(String sprite) async {
  for (final path in [sprite, 'ship.png']) {
    try {
      final data = await rootBundle.load('assets/$path');
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      return (await codec.getNextFrame()).image;
    } catch (_) {}
  }
  return null;
}

/// Paints the card and encodes it as PNG bytes.
Future<Uint8List> renderShareCard(
  ShareCardInfo info,
  ShareCardScene scene, {
  ui.Image? ship,
  AppLocalizations? strings,
}) async {
  final layout = layoutShareCard(info, scene, strings: strings);
  final rec = ui.PictureRecorder();
  final canvas = Canvas(rec, const Rect.fromLTWH(0, 0, kShareCardW, kShareCardH));
  _paintCard(canvas, layout, scene, ship);
  final picture = rec.endRecording();
  final image = await picture.toImage(kShareCardW.toInt(), kShareCardH.toInt());
  picture.dispose();
  try {
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    if (bytes == null) throw StateError('PNG encoding failed');
    return bytes.buffer.asUint8List();
  } finally {
    image.dispose();
  }
}

// ── Painting ────────────────────────────────────────────────────────────────

void _paintCard(Canvas canvas, ShareCardLayout l, ShareCardScene s, ui.Image? ship) {
  final theme = s.theme;
  final accent = theme.uiAccent;
  const full = Rect.fromLTWH(0, 0, kShareCardW, kShareCardH);

  // Backdrop: the world's colour fading into the kit's deep space.
  canvas.drawRect(
    full,
    Paint()
      ..shader = ui.Gradient.linear(full.topLeft, full.bottomRight, [
        Color.lerp(theme.backdropColor, SpaceColors.bg, 0.2)!,
        SpaceColors.bg,
      ]),
  );
  final rnd = math.Random(7);
  final starPaint = Paint();
  for (var i = 0; i < 90; i++) {
    starPaint.color = Colors.white.withValues(alpha: 0.15 + rnd.nextDouble() * 0.4);
    canvas.drawCircle(
      Offset(rnd.nextDouble() * kShareCardW, rnd.nextDouble() * kShareCardH),
      0.6 + rnd.nextDouble() * 1.2,
      starPaint,
    );
  }

  _paintMap(canvas, l, s);
  _paintPanel(canvas, l, s, ship);

  // Footer, bottom-right corner under the panel.
  _text(
    canvas,
    l.footer,
    hudLabel(14, color: SpaceColors.textDim, spacing: 1.2),
    Offset(kSharePanelRect.right - 12, kShareCardH - 22),
    align: TextAlign.right,
    width: 320,
    anchorRight: true,
  );
  // The game's name on the map plate.
  _text(
    canvas,
    'NARROW HAUL',
    hudLabel(18, color: Colors.white, spacing: 3),
    kShareMapRect.topLeft + const Offset(30, 18),
    width: 400,
  );
  canvas.drawRect(
    Rect.fromLTWH(kShareMapRect.left + 30, kShareMapRect.top + 42, 56, 3),
    Paint()..color = accent,
  );
}

void _paintMap(Canvas canvas, ShareCardLayout l, ShareCardScene s) {
  final theme = s.theme;
  final plate = chamferPath(kShareMapRect, 28);
  canvas.save();
  canvas.clipPath(plate);
  // Open cave (air).
  canvas.drawRect(kShareMapRect, Paint()..color = theme.backdropColor);

  canvas.save();
  canvas.translate(l.origin.dx, l.origin.dy);
  canvas.scale(l.scale);
  final px = 1 / l.scale;
  final rockPaint = Paint()..color = theme.rockFill;
  final edge = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.5 * px
    ..color = (theme.edgeGlow ?? theme.uiAccent).withValues(alpha: 0.75);
  final glow = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 9 * px
    ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6)
    ..color = (theme.edgeGlow ?? theme.uiAccent).withValues(alpha: 0.35);
  if (s.caveLoops.isNotEmpty) {
    final big = 2000.0;
    final rock = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Rect.fromLTWH(-big, -big, s.worldW + 2 * big, s.worldH + 2 * big));
    final edges = Path();
    for (final loop in s.caveLoops) {
      if (loop.length < 3) continue;
      final p = Path()..moveTo(loop.first.x, loop.first.y);
      for (final q in loop.skip(1)) {
        p.lineTo(q.x, q.y);
      }
      p.close();
      rock.addPath(p, Offset.zero);
      edges.addPath(p, Offset.zero);
    }
    canvas.drawPath(rock, rockPaint);
    canvas.drawPath(edges, glow);
    canvas.drawPath(edges, edge);
  } else {
    // TMX: rock outside the world and the wall boxes.
    final world = Rect.fromLTWH(0, 0, s.worldW, s.worldH);
    final outside = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(world.inflate(2000))
      ..addRect(world);
    canvas.drawPath(outside, rockPaint);
    final walls = Path();
    for (final w in s.walls) {
      walls.addRect(w);
    }
    canvas.drawPath(walls, rockPaint);
    canvas.drawPath(walls, glow);
    canvas.drawPath(walls, edge);
  }

  // Pads: a lit deck on each.
  for (final r in s.pads) {
    canvas.drawRect(r, Paint()..color = theme.padAccent.withValues(alpha: 0.18));
    canvas.drawRect(
      Rect.fromLTRB(r.left, r.bottom - 5 * px, r.right, r.bottom),
      Paint()..color = theme.padAccent,
    );
  }

  // The flown route: soft glow, then gold (dimmer before the hook-up).
  if (s.route.length > 1) {
    Path seg(bool towed) {
      final p = Path();
      var open = false;
      for (var i = 0; i < s.route.length; i++) {
        final t = i < s.towed.length && s.towed[i];
        if (t != towed) {
          open = false;
          continue;
        }
        final q = s.route[i];
        if (!open && i > 0) {
          final prev = s.route[i - 1];
          p.moveTo(prev.x, prev.y);
          p.lineTo(q.x, q.y);
        } else if (!open) {
          p.moveTo(q.x, q.y);
        } else {
          p.lineTo(q.x, q.y);
        }
        open = true;
      }
      return p;
    }

    final loose = seg(false);
    final tow = seg(true);
    final halo = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 12 * px
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5)
      ..color = SpaceColors.gold.withValues(alpha: 0.35);
    canvas.drawPath(tow, halo);
    canvas.drawPath(
      loose,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 3 * px
        ..color = SpaceColors.gold.withValues(alpha: 0.6),
    );
    canvas.drawPath(
      tow,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 4.5 * px
        ..color = SpaceColors.gold,
    );
  }
  canvas.restore();

  // Markers, in card pixels.
  _marker(canvas, l.spawn, SpaceColors.cyanBright, _MarkerKind.ring);
  for (final m in l.pods) {
    _marker(canvas, m, Colors.white, _MarkerKind.pod);
  }
  for (final m in l.pads) {
    _marker(canvas, m, theme.padAccent, _MarkerKind.pad);
  }

  // Inner vignette so the edge of the plate reads.
  canvas.drawRect(
    kShareMapRect,
    Paint()
      ..shader = ui.Gradient.radial(
        kShareMapRect.center,
        kShareMapRect.width * 0.62,
        [Colors.transparent, Colors.black.withValues(alpha: 0.45)],
        [0.7, 1],
      ),
  );
  canvas.restore();

  _plateFrame(canvas, kShareMapRect, theme.uiAccent);
}

enum _MarkerKind { ring, pod, pad }

void _marker(Canvas canvas, ShareMarker m, Color color, _MarkerKind kind) {
  final c = m.at;
  final stroke = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.5
    ..color = color;
  switch (kind) {
    case _MarkerKind.ring:
      canvas.drawCircle(c, 11, Paint()..color = color.withValues(alpha: 0.18));
      canvas.drawCircle(c, 11, stroke);
      canvas.drawCircle(c, 3.5, Paint()..color = color);
    case _MarkerKind.pod:
      canvas.drawCircle(c, 9, Paint()..color = color.withValues(alpha: 0.9));
      canvas.drawCircle(c, 13, stroke..color = color.withValues(alpha: 0.6));
    case _MarkerKind.pad:
      final p = hexPath(c, 10);
      canvas.drawPath(p, Paint()..color = color.withValues(alpha: 0.25));
      canvas.drawPath(p, stroke);
  }
  // Label in a dark chip above the marker.
  final style = hudLabel(13, color: color, spacing: 1.4);
  final para = _para(m.label, style, 200);
  final w = para.maxIntrinsicWidth + 12;
  final box = Rect.fromCenter(
    center: c - const Offset(0, 28),
    width: w,
    height: 20,
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(box, const Radius.circular(3)),
    Paint()..color = SpaceColors.bg.withValues(alpha: 0.78),
  );
  para.layout(ui.ParagraphConstraints(width: w));
  canvas.drawParagraph(para, Offset(box.left, box.top + (20 - para.height) / 2));
}

void _paintPanel(Canvas canvas, ShareCardLayout l, ShareCardScene s, ui.Image? ship) {
  final r = kSharePanelRect;
  final accent = s.theme.uiAccent;
  final daily = l.tagline != null;
  canvas.drawPath(
    chamferPath(r, 28),
    Paint()..color = SpaceColors.panelDeep,
  );
  _plateFrame(canvas, r, accent);

  const inset = 26.0;
  final left = r.left + inset;
  final width = r.width - 2 * inset;
  var y = r.top + 24;

  // Header + title.
  // Header on one line: shrink to fit.
  var headerStyle = hudLabel(14, color: daily ? SpaceColors.gold : accent, spacing: 1.6);
  for (final (size, spacing) in [(13.0, 1.2), (12.0, 1.0), (11.0, 0.8)]) {
    if (_para(l.header, headerStyle, 2000).maxIntrinsicWidth <= width) break;
    headerStyle = hudLabel(size, color: headerStyle.color!, spacing: spacing);
  }
  y += _text(canvas, l.header, headerStyle, Offset(left, y), width: width);
  y += 8;
  y += _text(
    canvas,
    l.title,
    hudLabel(l.titleSize, color: Colors.white, spacing: 1.2),
    Offset(left, y),
    width: width,
    maxLines: 2,
  );
  y += 10;

  // Ship on a holo pad.
  const shipBox = 132.0;
  final shipCenter = Offset(r.center.dx, y + shipBox / 2);
  canvas.drawOval(
    Rect.fromCenter(center: shipCenter + const Offset(0, shipBox * 0.36), width: 150, height: 26),
    Paint()
      ..color = accent.withValues(alpha: 0.28)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
  );
  canvas.drawOval(
    Rect.fromCenter(center: shipCenter + const Offset(0, shipBox * 0.36), width: 150, height: 26),
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = accent.withValues(alpha: 0.7),
  );
  if (ship != null) {
    // The hull sits in x 58–198, y ~40–181 of the 256 px frame.
    const src = Rect.fromLTRB(40, 20, 216, 196);
    canvas.drawImageRect(
      ship,
      src,
      Rect.fromCenter(center: shipCenter, width: shipBox, height: shipBox),
      Paint()..filterQuality = FilterQuality.medium,
    );
  }
  y += shipBox + 12;

  // Stars.
  const starR = 20.0;
  for (var i = 0; i < 3; i++) {
    final c = Offset(r.center.dx + (i - 1) * 56, y + starR);
    final p = starPath(c, starR, inner: 0.45);
    if (i < l.stars) {
      canvas.drawPath(
        p,
        Paint()
          ..color = SpaceColors.gold.withValues(alpha: 0.5)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawPath(p, Paint()..color = SpaceColors.gold);
    } else {
      canvas.drawPath(p, Paint()..color = Colors.white.withValues(alpha: 0.06));
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..color = SpaceColors.textFaint,
      );
    }
  }
  y += starR * 2 + 18;

  // Stats, two columns.
  final colW = width / l.stats.length;
  var statH = 0.0;
  for (final (i, (label, value)) in l.stats.indexed) {
    final x = left + i * colW;
    final h1 = _text(
      canvas,
      label,
      hudLabel(12, color: SpaceColors.textDim, spacing: 1.6),
      Offset(x, y),
      width: colW,
      align: TextAlign.center,
    );
    final h2 = _text(
      canvas,
      value,
      hudLabel(30, color: Colors.white, spacing: 0.8),
      Offset(x, y + h1 + 4),
      width: colW,
      align: TextAlign.center,
    );
    statH = math.max(statH, h1 + 4 + h2);
  }
  y += statH + 16;

  // Gold badge.
  final badge = l.badge;
  if (badge != null) {
    final size = badge.length <= 18 ? 16.0 : 13.0;
    final para = _para(badge, hudLabel(size, color: SpaceColors.bg, spacing: 1.2), width - 24,
        align: TextAlign.center);
    para.layout(ui.ParagraphConstraints(width: width - 24));
    final box = Rect.fromLTWH(left, y, width, para.height + 14);
    canvas.drawPath(
      chamferPath(box.inflate(3), 10),
      Paint()
        ..color = SpaceColors.gold.withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(chamferPath(box, 10), Paint()..color = SpaceColors.gold);
    canvas.drawParagraph(para, Offset(left + 12, y + 7));
    y += box.height + 14;
  }

  final tagline = l.tagline;
  if (tagline != null) {
    _text(
      canvas,
      tagline,
      hudLabel(22, color: SpaceColors.gold, spacing: 1),
      Offset(left, y),
      width: width,
      align: TextAlign.center,
    );
  }
}

/// Chamfered frame with corner brackets (the kit's HoloPanel edge).
void _plateFrame(Canvas canvas, Rect r, Color accent) {
  canvas.drawPath(
    chamferPath(r, 28),
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = accent.withValues(alpha: 0.7),
  );
  final bracket = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3
    ..color = accent;
  const k = 22.0;
  canvas.drawPath(
    Path()
      ..moveTo(r.right - k - 10, r.top + 6)
      ..lineTo(r.right - 6, r.top + 6)
      ..lineTo(r.right - 6, r.top + k + 10),
    bracket,
  );
  canvas.drawPath(
    Path()
      ..moveTo(r.left + 6, r.bottom - k - 10)
      ..lineTo(r.left + 6, r.bottom - 6)
      ..lineTo(r.left + k + 10, r.bottom - 6),
    bracket,
  );
}

ui.Paragraph _para(
  String text,
  TextStyle style,
  double width, {
  TextAlign align = TextAlign.left,
  int maxLines = 1,
}) {
  final b = ui.ParagraphBuilder(
    ui.ParagraphStyle(
      textAlign: align,
      maxLines: maxLines,
      ellipsis: '…',
      fontFamily: kDisplayFont,
    ),
  )
    ..pushStyle(style.getTextStyle())
    ..addText(text);
  return b.build()..layout(ui.ParagraphConstraints(width: width));
}

/// Draws [text] at [at] (its top-left, or top-right with [anchorRight]) and
/// returns its height.
double _text(
  Canvas canvas,
  String text,
  TextStyle style,
  Offset at, {
  required double width,
  TextAlign align = TextAlign.left,
  int maxLines = 1,
  bool anchorRight = false,
}) {
  final p = _para(text, style, width, align: align, maxLines: maxLines);
  final x = anchorRight ? at.dx - width : at.dx;
  final y = anchorRight ? at.dy - p.height / 2 : at.dy;
  canvas.drawParagraph(p, Offset(x, y));
  return p.height;
}
