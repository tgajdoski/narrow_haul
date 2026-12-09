import 'package:narrow_haul/game/salvage/salvage.dart';
import 'package:narrow_haul/game/salvage/seasons.dart';
import 'package:narrow_haul/game/services/achievement_service.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/rank_service.dart';
import 'package:narrow_haul/game/ship/loadout.dart';
import 'package:narrow_haul/game/ship/ship_spec.dart';
import 'package:narrow_haul/game/ship/weapons.dart';
import 'package:narrow_haul/l10n/app_localizations.dart';

// The game data's descriptions in the app's language. Names (ships, gear,
// weapons, salvage effects, achievement and rank titles) stay English; the
// sentences about them are translated here. The data files keep their
// English text as the source of truth (tools, analytics and tests read it),
// so every display site goes through these helpers, never the data field.
// An id these switches don't know falls back to the English field.

/// A ship's blurb (Garage, briefing, OPS's ship intro).
String shipBlurb(AppLocalizations l, ShipSpec ship) => switch (ship.id) {
  'kestrel' => l.shipBlurbKestrel,
  'hopper' => l.shipBlurbHopper,
  'mule' => l.shipBlurbMule,
  'skate' => l.shipBlurbSkate,
  'vector' => l.shipBlurbVector,
  'talon' => l.shipBlurbTalon,
  _ => ship.blurb,
};

/// A tow gear's blurb.
String ropeBlurb(AppLocalizations l, RopeSpec rope) => switch (rope.id) {
  'rope_cable' => l.gearBlurbRopeCable,
  'rope_chain' => l.gearBlurbRopeChain,
  'rope_braided' => l.gearBlurbRopeBraided,
  'rope_energy' => l.gearBlurbRopeEnergy,
  'rope_neon' => l.gearBlurbRopeNeon,
  'rope_tractor' => l.gearBlurbRopeTractor,
  _ => rope.blurb,
};

/// A handling kit's blurb.
String kitBlurb(AppLocalizations l, KitSpec kit) => switch (kit.id) {
  'kit_none' => l.gearBlurbKitNone,
  'kit_gyro' => l.gearBlurbKitGyro,
  'kit_verniers' => l.gearBlurbKitVerniers,
  'kit_dampers' => l.gearBlurbKitDampers,
  _ => kit.blurb,
};

/// A weapon's Armory blurb.
String weaponBlurb(AppLocalizations l, WeaponSpec weapon) =>
    switch (weapon.id) {
      'cannon' => l.weaponBlurbCannon,
      'demo_charge' => l.weaponBlurbDemoCharge,
      'gravity_bomb' => l.weaponBlurbGravityBomb,
      'mining_laser' => l.weaponBlurbMiningLaser,
      'seeker' => l.weaponBlurbSeeker,
      'flak' => l.weaponBlurbFlak,
      _ => weapon.blurb,
    };

/// The radio line when a salvage cache turns out to be [spec].
String salvageQuip(AppLocalizations l, SalvageSpec spec) =>
    switch (spec.effect) {
      SalvageEffect.overshield => l.salvageQuipOvershield,
      SalvageEffect.topOff => l.salvageQuipTopOff,
      SalvageEffect.afterburner => l.salvageQuipAfterburner,
      SalvageEffect.fuelSaver => l.salvageQuipFuelSaver,
      SalvageEffect.stealth => l.salvageQuipStealth,
      SalvageEffect.compactor => l.salvageQuipCompactor,
      SalvageEffect.chrono => l.salvageQuipChrono,
      SalvageEffect.antiGrav => l.salvageQuipAntiGrav,
      SalvageEffect.lucky => l.salvageQuipLucky(kLuckyCoins),
      SalvageEffect.ammoCache => l.salvageQuipAmmoCache,
      SalvageEffect.swarmSting => l.salvageQuipSwarmSting,
      SalvageEffect.fuelLeak => l.salvageQuipFuelLeak,
      SalvageEffect.sporeTrip => l.salvageQuipSporeTrip,
      SalvageEffect.crossedWires => l.salvageQuipCrossedWires,
      SalvageEffect.sputter => l.salvageQuipSputter,
      SalvageEffect.blackout => l.salvageQuipBlackout,
      SalvageEffect.hiccups => l.salvageQuipHiccups,
      SalvageEffect.heavyHeart => l.salvageQuipHeavyHeart,
      SalvageEffect.flareBeacon => l.salvageQuipFlareBeacon,
    };

/// What [spec] does, for the Logbook's relic catalogue.
String salvageBlurb(AppLocalizations l, SalvageSpec spec) =>
    switch (spec.effect) {
      SalvageEffect.overshield => l.salvageBlurbOvershield,
      SalvageEffect.topOff => l.salvageBlurbTopOff,
      SalvageEffect.afterburner => l.salvageBlurbAfterburner,
      SalvageEffect.fuelSaver => l.salvageBlurbFuelSaver,
      SalvageEffect.stealth => l.salvageBlurbStealth,
      SalvageEffect.compactor => l.salvageBlurbCompactor,
      SalvageEffect.chrono => l.salvageBlurbChrono,
      SalvageEffect.antiGrav => l.salvageBlurbAntiGrav,
      SalvageEffect.lucky => l.salvageBlurbLucky(kLuckyCoins),
      SalvageEffect.ammoCache => l.salvageBlurbAmmoCache,
      SalvageEffect.swarmSting => l.salvageBlurbSwarmSting,
      SalvageEffect.fuelLeak => l.salvageBlurbFuelLeak,
      SalvageEffect.sporeTrip => l.salvageBlurbSporeTrip,
      SalvageEffect.crossedWires => l.salvageBlurbCrossedWires,
      SalvageEffect.sputter => l.salvageBlurbSputter,
      SalvageEffect.blackout => l.salvageBlurbBlackout,
      SalvageEffect.hiccups => l.salvageBlurbHiccups,
      SalvageEffect.heavyHeart => l.salvageBlurbHeavyHeart,
      SalvageEffect.flareBeacon => l.salvageBlurbFlareBeacon,
    };

/// The reveal line for [spec] during [season] (null: none), naming the
/// season's payout like [SalvageSeason.quipFor].
String salvageRevealLine(
  AppLocalizations l,
  SalvageSpec spec, {
  SalvageSeason? season,
}) {
  if (season != null &&
      spec.effect == SalvageEffect.lucky &&
      season.luckyMul > 1) {
    return l.salvageQuipLucky(kLuckyCoins * season.luckyMul);
  }
  return salvageQuip(l, spec);
}

/// A salvage season's one-line blurb (hangar chip).
String seasonBlurb(AppLocalizations l, SalvageSeason season) =>
    switch (season.id) {
      'midwinter_airlift' => l.seasonBlurbMidwinterAirlift,
      'relic_storm' => l.seasonBlurbRelicStorm,
      _ => season.blurb,
    };

/// A salvage season's radio line.
String seasonLine(AppLocalizations l, SalvageSeason season) =>
    switch (season.id) {
      'midwinter_airlift' => l.seasonLineMidwinterAirlift,
      'relic_storm' => l.seasonLineRelicStorm,
      _ => season.line,
    };

/// An achievement's description (its title stays English).
String achievementDescription(AppLocalizations l, AchievementMeta meta) =>
    switch (meta.id) {
      AchievementIds.firstHaul => l.achDescFirstHaul,
      AchievementIds.fuelMiser => l.achDescFuelMiser,
      AchievementIds.speedHauler => l.achDescSpeedHauler,
      AchievementIds.noScratch => l.achDescNoScratch,
      AchievementIds.perfectPilot => l.achDescPerfectPilot,
      AchievementIds.level10 => l.achDescLevel10,
      AchievementIds.level20 => l.achDescLevel20,
      AchievementIds.dailyPilot => l.achDescDailyPilot,
      AchievementIds.cargoSwinger => l.achDescCargoSwinger,
      AchievementIds.rankCommercial => l.achDescRankCommercial,
      AchievementIds.rankCaptain => l.achDescRankCaptain,
      AchievementIds.rankChief => l.achDescRankChief,
      AchievementIds.fullManifest => l.achDescFullManifest,
      AchievementIds.weekOnDuty => l.achDescWeekOnDuty,
      AchievementIds.centuryHauler => l.achDescCenturyHauler,
      AchievementIds.fleetQualified => l.achDescFleetQualified,
      AchievementIds.offType => l.achDescOffType,
      AchievementIds.stormRider => l.achDescStormRider,
      AchievementIds.orbitalMechanic => l.achDescOrbitalMechanic,
      AchievementIds.heavyLifter => l.achDescHeavyLifter,
      AchievementIds.testPilot => l.achDescTestPilot,
      AchievementIds.weaponsHot => l.achDescWeaponsHot,
      AchievementIds.meltdownEscape => l.achDescMeltdownEscape,
      AchievementIds.holdFire => l.achDescHoldFire,
      AchievementIds.hotRefuel => l.achDescHotRefuel,
      AchievementIds.openedTheBox => l.achDescOpenedTheBox,
      AchievementIds.gambler => l.achDescGambler,
      AchievementIds.ghostProtocol => l.achDescGhostProtocol,
      AchievementIds.beeLieveIt => l.achDescBeeLieveIt,
      AchievementIds.badTrip => l.achDescBadTrip,
      AchievementIds.shakeItOff => l.achDescShakeItOff,
      AchievementIds.clover => l.achDescClover,
      AchievementIds.salvageCollector => l.achDescSalvageCollector,
      AchievementIds.flawlessWorld => l.achDescFlawlessWorld,
      _ => meta.description,
    };

/// A rank's perk line (its title stays English; Garage item names in it
/// stay English too).
String rankPerk(AppLocalizations l, PilotRank rank) => switch (rank.index) {
  0 => l.rankPerkStudent,
  1 => l.rankPerkPrivate,
  2 => l.rankPerkCommercial,
  3 => l.rankPerkSecondOfficer,
  4 => l.rankPerkFirstOfficer,
  5 => l.rankPerkSeniorFirstOfficer,
  6 => l.rankPerkCaptain,
  7 => l.rankPerkSeniorCaptain,
  8 => l.rankPerkTrainingCaptain,
  9 => l.rankPerkChiefPilot,
  _ => rank.perk,
};

/// How to earn an earned-only Garage item (null: it's for sale).
String? earnHow(AppLocalizations l, CosmeticItem item) {
  final how = item.earnHow;
  if (how == null) return null;
  return switch (item.id) {
    kDispatchAceSkinId => l.looksEarnHowDispatchAce,
    _ => how,
  };
}
