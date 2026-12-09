import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/services/rank_service.dart';

/// Exclusive ship skin granted by the Supporter Pack.
const kSupporterSkinId = 'ship_supporter';

/// Livery earned by a top-10 finish on a Daily dispatch board
/// (`DispatchAce`); never sold.
const kDispatchAceSkinId = 'ship_dispatch_ace';

class CosmeticItem {
  const CosmeticItem({
    required this.id,
    required this.name,
    required this.category,
    required this.cost,
    required this.icon,
    this.rankRequired = 0,
    this.supporterOnly = false,
    this.earnHow,
  });

  final String id;
  final String name;
  final String category;
  final int cost; // 0 means default/free
  final String icon;

  /// [kRanks] index needed. Rank items are free once that rank is reached.
  final int rankRequired;

  /// Granted only by the Supporter Pack IAP — never sold for currency.
  final bool supporterOnly;

  /// How an earned-only item is won (e.g. the Dispatch Ace livery). Such
  /// items are owned only once granted: never sold, never on trial.
  final String? earnHow;

  bool get earnedOnly => earnHow != null;

  /// Not sold for coins: granted by a purchase or earned.
  bool get notForSale => supporterOnly || earnedOnly;

  /// Kept by a progress reset (a purchase, or a board result a reset
  /// can't undo).
  bool get keptOnReset => supporterOnly || earnedOnly;

  PilotRank get requiredRank => kRanks[rankRequired];
}

class CosmeticsService {
  static const String catShip = 'ship';
  static const String catRope = 'rope';
  static const String catPlume = 'plume';
  static const String catKit = 'kit';

  static const List<CosmeticItem> all = [
    // Ships
    CosmeticItem(id: 'ship_standard', name: 'Standard', category: catShip, cost: 0, icon: '🚀'),
    CosmeticItem(id: 'ship_neon', name: 'Neon', category: catShip, cost: 100, icon: '✨'),
    CosmeticItem(id: 'ship_stealth', name: 'Stealth', category: catShip, cost: 150, icon: '🦇'),
    CosmeticItem(id: 'ship_gold', name: 'Golden Hauler', category: catShip, cost: 300, icon: '🏆'),
    CosmeticItem(id: 'ship_carbon', name: 'Carbon', category: catShip, cost: 0, icon: '🛩️', rankRequired: 4),
    CosmeticItem(id: 'ship_gold_trim', name: 'Captain\'s Gold Trim', category: catShip, cost: 0, icon: '🎖️', rankRequired: 6),
    // World liveries: the premium tier, priced to match each world's payouts
    // so the Garage stays a goal through the late game.
    CosmeticItem(id: 'ship_xenar', name: 'Xenar Crystal', category: catShip, cost: 200, icon: '💠'),
    CosmeticItem(id: 'ship_rust', name: 'Rustshaft', category: catShip, cost: 250, icon: '⛏️'),
    CosmeticItem(id: 'ship_glacier', name: 'Glacier', category: catShip, cost: 300, icon: '🧊'),
    CosmeticItem(id: 'ship_ember', name: 'Ember', category: catShip, cost: 350, icon: '🌋'),
    CosmeticItem(id: 'ship_orbit', name: 'Outer Ring', category: catShip, cost: 400, icon: '🪐'),
    CosmeticItem(id: 'ship_redoubt', name: 'Redoubt Olive', category: catShip, cost: 450, icon: '🎯'),
    CosmeticItem(id: kSupporterSkinId, name: 'Supporter Livery', category: catShip, cost: 0, icon: '💎', supporterOnly: true),
    CosmeticItem(
      id: kDispatchAceSkinId,
      name: 'Dispatch Ace',
      category: catShip,
      cost: 0,
      icon: '🏅',
      earnHow: 'Finish top 10 on a Daily dispatch board',
    ),

    // Tow gear: each one flies differently (stats in ship/loadout.dart).
    CosmeticItem(id: 'rope_cable', name: 'Steel Winch Cable', category: catRope, cost: 0, icon: '🪢'),
    CosmeticItem(id: 'rope_chain', name: 'Tow Chain', category: catRope, cost: 80, icon: '🔗'),
    CosmeticItem(id: 'rope_energy', name: 'Magnetic Grapple', category: catRope, cost: 200, icon: '🧲'),
    CosmeticItem(id: 'rope_neon', name: 'Shock Cord', category: catRope, cost: 350, icon: '💗'),
    CosmeticItem(id: 'rope_braided', name: 'Long Line', category: catRope, cost: 0, icon: '🧶', rankRequired: 3),
    CosmeticItem(id: 'rope_tractor', name: 'Tractor Beam', category: catRope, cost: 500, icon: '🛸'),
    // Handling kits: sidegrades (stats in ship/loadout.dart).
    CosmeticItem(id: 'kit_none', name: 'Standard Fit', category: catKit, cost: 0, icon: '🛠️'),
    CosmeticItem(id: 'kit_gyro', name: 'Gyro Stabiliser', category: catKit, cost: 150, icon: '🧭'),
    CosmeticItem(id: 'kit_verniers', name: 'Vernier Thrusters', category: catKit, cost: 200, icon: '🌀'),
    CosmeticItem(id: 'kit_dampers', name: 'Inertial Dampers', category: catKit, cost: 250, icon: '🛡️'),
    // Plumes
    CosmeticItem(id: 'plume_blue', name: 'Standard Blue', category: catPlume, cost: 0, icon: '🔥'),
    CosmeticItem(id: 'plume_green', name: 'Toxic Green', category: catPlume, cost: 50, icon: '🧪'),
    CosmeticItem(id: 'plume_red', name: 'Crimson Red', category: catPlume, cost: 50, icon: '🧨'),
    CosmeticItem(id: 'plume_rainbow', name: 'Rainbow', category: catPlume, cost: 250, icon: '🌈'),
    CosmeticItem(id: 'plume_cryo', name: 'Cryo', category: catPlume, cost: 300, icon: '❄️'),
    CosmeticItem(id: 'plume_plasma', name: 'Plasma', category: catPlume, cost: 400, icon: '🔮'),
    CosmeticItem(id: 'plume_afterburner', name: 'Afterburner', category: catPlume, cost: 0, icon: '💥', rankRequired: 5),
    CosmeticItem(id: 'plume_aurora', name: 'Aurora', category: catPlume, cost: 0, icon: '🌌', rankRequired: 9),
  ];

  static bool isRankLocked(CosmeticItem item) =>
      CareerService.rank.index < item.rankRequired;

  static bool isUnlocked(CosmeticItem item) {
    if (item.notForSale) {
      return ProgressService.instance.isCosmeticUnlocked(item.id);
    }
    if (isRankLocked(item)) return false;
    if (item.cost == 0) return true;
    return ProgressService.instance.isCosmeticUnlocked(item.id);
  }

  static Future<bool> unlock(CosmeticItem item) async {
    if (isUnlocked(item)) return true;
    if (isRankLocked(item) || item.notForSale) return false;
    final balance = ProgressService.instance.getCosmeticCurrency();
    if (balance >= item.cost) {
      await ProgressService.instance.spendCosmeticCurrency(item.cost);
      await ProgressService.instance.unlockCosmetic(item.id);
      Analytics.spendCoins(item.cost, item.id);
      return true;
    }
    return false;
  }

  /// One-run trial items (rewarded ad in the Garage), by category. Checked
  /// before the equipped item so ship, plume and rope rendering pick it up;
  /// cleared by the game when the next level after the trial ends.
  static final Map<String, String> trialOverride = {};

  /// Item ids a trial is running for (empty when none).
  static Iterable<String> get activeTrials => trialOverride.values;

  static void startTrial(CosmeticItem item) =>
      trialOverride[item.category] = item.id;

  static void clearTrials() => trialOverride.clear();

  static CosmeticItem? byId(String id) {
    for (final item in all) {
      if (item.id == id) return item;
    }
    return null;
  }

  /// Item actually rendered: a running trial wins over the saved choice.
  static String getEquippedId(String category) =>
      trialOverride[category] ?? getSavedEquippedId(category);

  /// The player's own equipped item (Garage "EQUIPPED" badge).
  static String getSavedEquippedId(String category) {
    String def = '';
    if (category == catShip) def = 'ship_standard';
    if (category == catRope) def = 'rope_cable';
    if (category == catPlume) def = 'plume_blue';
    if (category == catKit) def = 'kit_none';
    return ProgressService.instance.getEquippedCosmetic(category, def);
  }

  static Future<void> equip(CosmeticItem item) async {
    if (isUnlocked(item)) {
      await ProgressService.instance.equipCosmetic(item.category, item.id);
      if (item.category == catRope || item.category == catKit) {
        await ProgressService.instance.markGearFitted(item.id);
      }
    }
  }
}
