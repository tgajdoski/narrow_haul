/// Seasonal salvage: date windows that change the mystery caches across the
/// whole game (career, Expeditions and dailies) so the store can run a
/// recurring In-App Event without a new build. Pure Dart
/// (`test/salvage_seasons_test.dart`).
///
/// The window follows the shared dispatch day (08:00 UTC rollover,
/// `services/dispatch.dart`), so it opens and closes at the same moment for
/// every pilot, in step with the store event's times.
///
/// With a Salvage Chaos daily: the daily keeps its 3 caches and 50/50 odds;
/// the season adds its featured effects, payouts, cache look and radio line.
/// Other dailies follow the season like any flight (same day, same odds for
/// every pilot). Seasons never touch stars.
library;

import 'package:narrow_haul/game/salvage/salvage.dart';
import 'package:narrow_haul/game/services/dispatch.dart';

/// `--dart-define=SEASON=<id>|none` forces a season, or none, any day.
const String kSeasonDefine = String.fromEnvironment('SEASON');

/// How a season's caches look (drawn procedurally by `SalvageCache`).
enum CacheLook {
  /// Gold ↔ purple, the year-round cache.
  standard,

  /// Frosted shell, a snow cap and twinkling ice sparkles.
  frost,

  /// A sickly green glow and a pulsing ring.
  blight,
}

class SalvageSeason {
  const SalvageSeason({
    required this.id,
    required this.name,
    required this.from,
    required this.to,
    required this.blurb,
    required this.callsign,
    required this.line,
    this.cacheChance,
    this.goodChance,
    this.featured = const {},
    this.luckyMul = 1,
    this.gritMul = 1,
    this.look = CacheLook.standard,
  });

  /// Save/analytics id (`season` param of `salvage_opened`).
  final String id;

  /// Display name (hangar chip, store event).
  final String name;

  /// First and last dispatch day, as (month, day); [from] after [to] wraps
  /// the year end.
  final (int, int) from;
  final (int, int) to;

  /// One line for the hangar and the store.
  final String blurb;

  /// The radio line on the session's first salvage-able flight.
  final String callsign;
  final String line;

  /// Chance of a cache per attempt (null: the year-round 40%).
  final double? cacheChance;

  /// Share of boons (null: the year-round 70%). The fairness rules still
  /// hold: never a curse twice in a row or near the pad, and a chaos daily
  /// keeps its 50/50.
  final double? goodChance;

  /// Weight multipliers for featured effects.
  final Map<SalvageEffect, double> featured;

  /// Lucky Salvage coins and the Grit bonus (XP and coins) are multiplied.
  final int luckyMul;
  final int gritMul;

  final CacheLook look;

  double weightFor(SalvageEffect e) => featured[e] ?? 1;

  static int _md((int, int) d) => d.$1 * 100 + d.$2;

  bool get wraps => _md(from) > _md(to);

  /// Whether dispatch day [day] (a UTC date) is in the window.
  bool covers(DateTime day) {
    final md = day.month * 100 + day.day;
    final s = _md(from), e = _md(to);
    return wraps ? md >= s || md <= e : md >= s && md <= e;
  }

  /// Dispatch days left including [day] (1 on the last day); 0 outside.
  int daysLeft(DateTime day) {
    if (!covers(day)) return 0;
    final md = day.month * 100 + day.day;
    final year = wraps && md >= _md(from) ? day.year + 1 : day.year;
    final last = DateTime.utc(year, to.$1, to.$2);
    return last.difference(DateTime.utc(day.year, day.month, day.day)).inDays + 1;
  }

  /// The reveal line for [spec], naming this season's payout.
  String quipFor(SalvageSpec spec) => spec.effect == SalvageEffect.lucky && luckyMul > 1
      ? 'Valuables! Bring them home: +${kLuckyCoins * luckyMul} coins on delivery.'
      : spec.quip;
}

/// Winter relief: NRAS's midwinter airlift (real-world "airlift": a relief
/// supply run by air). More caches, kinder ones, lucky finds pay double.
const kMidwinterAirlift = SalvageSeason(
  id: 'midwinter_airlift',
  name: 'Midwinter Airlift',
  from: (12, 18),
  to: (1, 2),
  blurb: 'More relic caches, more boons, lucky finds pay double.',
  callsign: 'OPS',
  line: 'Midwinter Airlift is on. More relic caches out there, and lucky finds pay double.',
  cacheChance: 0.6,
  goodChance: 0.8,
  featured: {SalvageEffect.lucky: 2.5, SalvageEffect.topOff: 2.0},
  luckyMul: 2,
  look: CacheLook.frost,
);

/// The Xenar caves' hum peaks and the relics misbehave (the Grove's
/// xenobiologist calls it in). More caches, more curses, double Grit.
const kRelicStorm = SalvageSeason(
  id: 'relic_storm',
  name: 'Relic Storm',
  from: (10, 24),
  to: (11, 1),
  blurb: 'Relics misbehave: more caches, more curses, double Grit pay.',
  callsign: 'GROVE',
  line: 'The caves are humming hard. Relics are waking up wrong. Fly a curse home: grit pays double.',
  cacheChance: 0.5,
  goodChance: 0.55,
  featured: {
    SalvageEffect.sporeTrip: 2.5,
    SalvageEffect.blackout: 2.5,
    SalvageEffect.hiccups: 2.5,
  },
  gritMul: 2,
  look: CacheLook.blight,
);

const List<SalvageSeason> kSalvageSeasons = [kMidwinterAirlift, kRelicStorm];

SalvageSeason? seasonById(String id) {
  for (final s in kSalvageSeasons) {
    if (s.id == id) return s;
  }
  return null;
}

/// The season on dispatch day [day]; [define] (`SEASON=`) forces one by id,
/// or `none`.
SalvageSeason? seasonOn(DateTime day, {String define = kSeasonDefine}) {
  if (define == 'none') return null;
  if (define.isNotEmpty) {
    final forced = seasonById(define);
    if (forced != null) return forced;
  }
  for (final s in kSalvageSeasons) {
    if (s.covers(day)) return s;
  }
  return null;
}

/// The season at instant [now] (its dispatch day).
SalvageSeason? seasonAt(DateTime now, {String define = kSeasonDefine}) =>
    seasonOn(dispatchDay(now), define: define);
