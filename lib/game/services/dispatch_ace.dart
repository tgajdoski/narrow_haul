import 'package:flutter/foundation.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/dispatch.dart';
import 'package:narrow_haul/game/services/progress_service.dart';

/// A top-[DispatchAce.topN] finish that won the livery.
class DispatchAceAward {
  const DispatchAceAward(this.tier, this.rank);
  final DispatchTier tier;
  final int rank;
}

/// The Dispatch Ace livery ([kDispatchAceSkinId]): won once by a top-10
/// finish on a Daily dispatch board. `GamesService` reads the rank after a
/// daily time goes up and calls [award]. The flag is a plain
/// `cosmetic_unlocked_` key, so it travels in the cloud save, and it is
/// kept on a progress reset ([CosmeticItem.keptOnReset]).
abstract final class DispatchAce {
  /// Best rank that still earns it.
  static const topN = 10;

  static bool qualifies(int? rank) => rank != null && rank >= 1 && rank <= topN;

  static bool get earned =>
      ProgressService.instance.isCosmeticUnlocked(kDispatchAceSkinId);

  /// Set when the livery is won (the toast host shows it).
  static final ValueNotifier<DispatchAceAward?> awarded = ValueNotifier(null);

  /// Unlocks the livery if [rank] qualifies and it isn't owned yet. True
  /// only for the unlock itself.
  static Future<bool> award(DispatchTier tier, int? rank) async {
    if (rank == null || !qualifies(rank) || earned) return false;
    await ProgressService.instance.unlockCosmetic(kDispatchAceSkinId);
    Analytics.dispatchAce(tier.name, rank);
    awarded.value = DispatchAceAward(tier, rank);
    return true;
  }

  @visibleForTesting
  static void debugReset() => awarded.value = null;
}
