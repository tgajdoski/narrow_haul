import 'package:flame/components.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/l10n/l10n.dart';

/// The game's current strings for a HUD component, read when it draws
/// (never cached: the language can change from the pause menu). English
/// while the component isn't mounted in a [NarrowHaulGame].
extension HudStrings on Component {
  AppLocalizations get hudStrings {
    final g = findGame();
    return g is NarrowHaulGame ? g.strings : kEnglishStrings;
  }
}
