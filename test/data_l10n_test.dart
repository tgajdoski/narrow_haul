import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/level/cave/geom.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/level/theme_spec.dart';
import 'package:narrow_haul/game/salvage/salvage.dart';
import 'package:narrow_haul/game/salvage/seasons.dart';
import 'package:narrow_haul/game/services/achievement_service.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/garage_notices.dart';
import 'package:narrow_haul/game/services/rank_service.dart';
import 'package:narrow_haul/game/ship/fleet.dart';
import 'package:narrow_haul/game/ship/loadout.dart';
import 'package:narrow_haul/game/ship/ship_spec.dart';
import 'package:narrow_haul/game/ship/weapons.dart';
import 'package:narrow_haul/l10n/data_labels.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/ui/share_card.dart';
import 'package:narrow_haul/ui/share_run.dart';

/// The game data's descriptions (blurbs, quips, perks, achievement texts)
/// go through `data_labels.dart`: English is the data field exactly, and
/// every other language has its own text.
void main() {
  final en = kEnglishStrings;
  final locales = {
    'de': lookupAppLocalizations(const Locale('de')),
    'fr': lookupAppLocalizations(const Locale('fr')),
    'es': lookupAppLocalizations(const Locale('es')),
    'pt': lookupAppLocalizations(const Locale('pt', 'BR')),
    'ja': lookupAppLocalizations(const Locale('ja')),
    'ko': lookupAppLocalizations(const Locale('ko')),
  };

  /// Every (label, English data field, helper) to check.
  List<(String, String, String Function(AppLocalizations))> entries() => [
    for (final s in kShips.values)
      ('ship ${s.id}', s.blurb, (l) => shipBlurb(l, s)),
    for (final r in kRopes.values)
      ('rope ${r.id}', r.blurb, (l) => ropeBlurb(l, r)),
    for (final k in kKits.values)
      ('kit ${k.id}', k.blurb, (l) => kitBlurb(l, k)),
    for (final w in [kCannon, ...kWeapons])
      ('weapon ${w.id}', w.blurb, (l) => weaponBlurb(l, w)),
    for (final s in kSalvage) ...[
      ('quip ${s.id}', s.quip, (l) => salvageQuip(l, s)),
      ('salvage ${s.id}', s.blurb, (l) => salvageBlurb(l, s)),
    ],
    for (final s in kSalvageSeasons) ...[
      ('season blurb ${s.id}', s.blurb, (l) => seasonBlurb(l, s)),
      ('season line ${s.id}', s.line, (l) => seasonLine(l, s)),
    ],
    for (final a in AchievementService.all)
      ('achievement ${a.id}', a.description, (l) => achievementDescription(l, a)),
    for (final r in kRanks)
      ('rank ${r.title}', r.perk, (l) => rankPerk(l, r)),
    for (final i in CosmeticsService.all)
      if (i.earnHow case final how?)
        ('earn ${i.id}', how, (l) => earnHow(l, i)!),
  ];

  test('every data description in English is the data field exactly', () {
    for (final (what, english, of) in entries()) {
      expect(of(en), english, reason: what);
    }
    for (final s in kSalvageSeasons) {
      for (final e in kSalvage) {
        expect(salvageRevealLine(en, e, season: s), s.quipFor(e), reason: '${s.id} ${e.id}');
      }
    }
    expect(shipBlurb(en, kKestrel), kKestrel.blurb);
  });

  for (final MapEntry(key: code, value: l) in locales.entries) {
    test('every data description has a $code text', () {
      for (final (what, english, of) in entries()) {
        final text = of(l);
        expect(text.trim(), isNotEmpty, reason: '$code $what');
        expect(text, isNot(english), reason: '$code $what is still English');
      }
    });

    test('$code rank perks still name the Garage items they unlock', () {
      for (final r in kRanks) {
        for (final i in unlocksAtRank(CosmeticsService.all, r.index)) {
          expect(rankPerk(l, r), contains(i.name), reason: '$code ${r.title} → ${i.id}');
        }
      }
    });

    test('$code salvage radio lines stay short', () {
      // The comms HUD types one line at a time: keep each quip within 30%
      // of the longest English one.
      final budget = (kSalvage.map((s) => s.quip.length).reduce((a, b) => a > b ? a : b) * 1.3)
          .round();
      for (final s in kSalvage) {
        expect(salvageQuip(l, s).length, lessThanOrEqualTo(budget), reason: '$code ${s.id}');
      }
      for (final s in kSalvageSeasons) {
        expect(seasonLine(l, s).length, lessThanOrEqualTo(130), reason: '$code ${s.id}');
      }
    });

    test('$code season payout names the doubled coins', () {
      final lucky = salvageSpec(SalvageEffect.lucky);
      expect(
        salvageRevealLine(l, lucky, season: kMidwinterAirlift),
        contains('${kLuckyCoins * kMidwinterAirlift.luckyMul}'),
      );
      expect(salvageRevealLine(l, lucky, season: kRelicStorm), salvageQuip(l, lucky));
    });

    test('$code share text and card', () {
      final daily = shareRunText(
        mission: 'Tow Basics',
        world: 'Training Grounds',
        stars: 3,
        time: '0:21.4',
        fuelPct: 72,
        dailyTier: 'Line',
        strings: l,
      );
      expect(daily, allOf(contains('Line'), contains('72'), contains(kShareUrl)));
      expect(daily, isNot(contains('fuel left')));
      final career = shareRunText(
        mission: 'Tow Basics',
        world: 'Training Grounds',
        stars: 2,
        time: '0:21.4',
        fuelPct: 72,
        cargo: 'Water Filters',
        badge: 'X',
        strings: l,
      );
      expect(
        career,
        allOf(contains('Tow Basics'), contains('water filters'), contains(' X.'), contains(kShareUrl)),
      );
    });
  }

  test('a ship is earned in a real world', () {
    final ids = {for (final w in LevelRegistry.worlds) w.id};
    for (final id in kFleetOrder) {
      expect(ids, contains(kShipEarnedIn[id]), reason: id);
    }
  });

  test('the share card lays out in German', () {
    final de = locales['de']!;
    final scene = ShareCardScene(
      theme: tutorialTheme,
      worldW: 100,
      worldH: 40,
      route: const [Pt(10, 10), Pt(20, 12), Pt(30, 14)],
      spawn: const Pt(10, 10),
      pods: const [Pt(20, 12), Pt(21, 12)],
      pads: [
        for (var i = 0; i < 2; i++)
          Rect.fromCenter(center: Offset(30.0 + i * 10, 14), width: 3, height: 1),
      ],
    );
    final l = layoutShareCard(
      const ShareCardInfo(
        mission: 'Tow Basics',
        world: 'Training Grounds',
        stars: 3,
        time: '0:21.4',
        fuelPct: 72,
        dailyTier: 'Line',
      ),
      scene,
      strings: de,
    );
    expect(l.header, 'TAGESEINSATZ · LINE-PILOTEN');
    expect(l.stats.map((s) => s.$1), ['ZEIT', 'SPRIT ÜBRIG']);
    expect(l.tagline, de.shareCardTagline);
    expect(l.pods.map((p) => p.label), ['KAPSEL 1', 'KAPSEL 2']);
    expect(l.pads.map((p) => p.label), ['FELD A', 'FELD B']);
  });
}
