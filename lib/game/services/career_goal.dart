import 'package:narrow_haul/l10n/l10n.dart';

/// The hangar's "what next" for the career, shown under Missions: the next
/// world's star gate, then the stars still to earn, then flawless runs.
/// Pure: the caller passes the numbers (and [strings], English if null).
String careerGoal({
  required int stars,
  required int missions,
  required int flawless,
  required List<({String name, int starsRequired})> worlds,
  AppLocalizations? strings,
}) {
  final s = strings ?? kEnglishStrings;
  final locked = [
    for (final w in worlds)
      if (w.starsRequired > stars) w,
  ]..sort((a, b) => a.starsRequired.compareTo(b.starsRequired));
  if (locked.isNotEmpty) {
    final w = locked.first;
    return s.goalStarsToWorld(w.starsRequired - stars, w.name);
  }
  final starsLeft = missions * 3 - stars;
  if (starsLeft > 0) return s.goalStarsLeft(starsLeft);
  final notFlawless = missions - flawless;
  if (notFlawless > 0) return s.goalFlawlessToGo(notFlawless);
  return s.goalAllFlawless;
}
