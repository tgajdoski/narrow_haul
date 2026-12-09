import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/services/rank_service.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/ui/result_overlays.dart';

/// Two or more achievement lines fold into one, in every language: the
/// fold used to look for the English "Achievement: " prefix only.
void main() {
  for (final code in ['en', 'de', 'fr', 'es', 'pt', 'ja', 'ko']) {
    test('achievement lines fold in $code', () {
      final t = lookupAppLocalizations(Locale(code));
      final lines = XpSummary.foldXpLines([
        XpLine(t.xpFirstDelivery, 60),
        XpLine(t.xpAchievement('First Flight'), 100),
        XpLine(t.xpAchievement('First Delivery'), 100),
        XpLine(t.xpCleanFlight, 15),
      ], strings: t);
      expect(lines, hasLength(3));
      expect(lines[1].label, t.rewardAchievementsFolded(2));
      expect(lines[1].xp, 200);
    });
  }

  test('lines booked in English still fold after a switch to German', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final de = lookupAppLocalizations(const Locale('de'));
    final lines = XpSummary.foldXpLines([
      XpLine(en.xpAchievement('A'), 100),
      XpLine(en.xpAchievement('B'), 100),
    ], strings: de);
    expect(lines.single.label, de.rewardAchievementsFolded(2));
  });
}
