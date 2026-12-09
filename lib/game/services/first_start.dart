import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/services/progress_service.dart';

/// A brand-new pilot's first start: play first, story and sign-in after.
/// A fresh career has no stars on any mission and has never seen the
/// Training Grounds chapter card. Then hangar LAUNCH flies tut_01 straight
/// away (no chapter card, no briefing), the chapter card follows the first
/// tut_01 delivery, and Play Games / Game Center sign-in waits for the first
/// delivery or Settings.
class FirstStart {
  FirstStart._();

  /// Seen flag of the Training Grounds chapter card (prologue + intro).
  static String get trainingIntroKey => 'intro_${LevelRegistry.worlds.first.id}';

  static bool isFreshCareer() {
    final progress = ProgressService.instance;
    if (progress.storySeen(trainingIntroKey)) return false;
    return LevelRegistry.starsIn(LevelRegistry.flat) == 0;
  }

  /// Hangar LAUNCH flies [index] without its briefing: tut_01 on a fresh
  /// career.
  static bool launchesWithoutBriefing(int index) =>
      index == 0 && isFreshCareer();
}
