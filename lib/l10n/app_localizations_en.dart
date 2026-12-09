// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'SETTINGS';

  @override
  String get settingsCockpit => 'Cockpit';

  @override
  String get settingsAccountInfo => 'Account & info';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => 'Sound effects';

  @override
  String get settingsMusic => 'Music';

  @override
  String get settingsVibration => 'Vibration';

  @override
  String get settingsVibrationBlurb => 'Crash, landing and rope hook';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get settingsRemindersBlurb =>
      'Daily dispatch and the next run, at most once a day';

  @override
  String get settingsRemindersBlocked =>
      'Notifications are off for Narrow Haul. Turn them on in the phone\'s Settings.';

  @override
  String get settingsLeftHanded => 'Left-handed controls';

  @override
  String get settingsLeftHandedBlurb =>
      'Thrust on the left, steering on the right';

  @override
  String get settingsMinimap => 'Minimap';

  @override
  String get settingsSteerWith => 'Steer with';

  @override
  String get settingsSteerTilt => 'Tilt';

  @override
  String get settingsSteerTiltBlurb =>
      'Tilt the phone like a wheel, no stick on screen';

  @override
  String get settingsJoystick => 'Joystick';

  @override
  String get settingsSteerJoystickBlurb => 'The on-screen stick';

  @override
  String get settingsSteerClassic => 'Classic';

  @override
  String get settingsSteerClassicBlurb =>
      'One speed, full stick = ship turn rate';

  @override
  String get settingsSteerTwoSpeed => 'Two-speed';

  @override
  String get settingsSteerTwoSpeedBlurb =>
      'Precise inside, fast past the gold notch';

  @override
  String get settingsSteerSmooth => 'Smooth';

  @override
  String get settingsSteerSmoothBlurb =>
      'Two-speed with inertia, eases in and out';

  @override
  String get settingsSteerAgile => 'Agile';

  @override
  String get settingsSteerAgileBlurb =>
      'Fast everywhere: half stick = ship turn rate';

  @override
  String get settingsSteerPoint => 'Point';

  @override
  String get settingsSteerPointBlurb =>
      'The nose turns to where you point the stick';

  @override
  String get settingsTiltMode => 'Tilt mode';

  @override
  String get settingsTiltAngle => 'Angle';

  @override
  String get settingsTiltAngleBlurb => 'The nose follows the phone\'s lean';

  @override
  String get settingsTiltSpeed => 'Speed';

  @override
  String get settingsTiltSpeedBlurb => 'Lean to turn, like the stick';

  @override
  String get settingsTiltSensitivity => 'Tilt sensitivity';

  @override
  String get settingsTiltLow => 'Low';

  @override
  String get settingsTiltLowBlurb => 'Lean further to turn';

  @override
  String get settingsTiltNormal => 'Normal';

  @override
  String get settingsTiltNormalBlurb => 'A small lean turns the nose';

  @override
  String get settingsTiltHigh => 'High';

  @override
  String get settingsTiltHighBlurb => 'The slightest lean turns it';

  @override
  String get settingsCamera => 'Camera';

  @override
  String get settingsCameraDynamic => 'Dynamic';

  @override
  String get settingsCameraDynamicBlurb =>
      'Zooms out when fast, in when you let go';

  @override
  String get settingsCameraLookAhead => 'Look-ahead';

  @override
  String get settingsCameraLookAheadBlurb =>
      'Leads where you fly, opens up while towing';

  @override
  String get settingsCameraCentred => 'Centred';

  @override
  String get settingsCameraCentredBlurb => 'Locked on the ship, no zooming';

  @override
  String get settingsCameraWide => 'Wide';

  @override
  String get settingsCameraWideBlurb => 'See more of the cave, smaller ship';

  @override
  String get settingsCameraClassic => 'Classic';

  @override
  String get settingsCameraClassicBlurb =>
      'Still view, scrolls only at the screen edge';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsZoomBlurb =>
      'Pinch with two fingers in flight (mouse wheel or + / −)';

  @override
  String get settingsZoomBlurbReset =>
      'Tap to reset · pinch with two fingers in flight';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsFeedback => 'Send feedback · ideas';

  @override
  String get settingsCredits => 'Credits · Approved by';

  @override
  String get settingsLicenses => 'Open-source licenses';

  @override
  String get settingsResetProgress => 'Reset progress';

  @override
  String get settingsResetTitle => 'Reset progress?';

  @override
  String get settingsResetButton => 'Reset';

  @override
  String get settingsResetBody =>
      'This erases your stars, times, rank, coins, achievements and Garage items. Purchases (ad removal, Supporter Livery), the Dispatch Ace livery and settings are kept. This cannot be undone.';

  @override
  String settingsGamesAchievements(String platform) {
    return '$platform achievements';
  }

  @override
  String get settingsGamesAchievementsBlurb => 'Progress saved to the cloud';

  @override
  String get settingsStarLeaderboard => 'Star leaderboard';

  @override
  String settingsGamesSignIn(String platform) {
    return 'Sign in to $platform';
  }

  @override
  String get settingsGamesSignInBlurb =>
      'Cloud save, achievements, leaderboard';

  @override
  String get pausePaused => 'PAUSED';

  @override
  String get pauseResume => 'Resume';

  @override
  String get pauseRestart => 'Restart';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb =>
      'Every Expedition, and no ads between missions. Yours for good.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (you already own the Full Game)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      'Every ship now, and every ship to come. Each one is also earned by play.';

  @override
  String get storeAdsRemoved => 'Ads removed';

  @override
  String get storeThanksSupporting => 'Thanks for supporting Narrow Haul!';

  @override
  String storeAdFreeUntil(String date) {
    return 'Ad-free until $date';
  }

  @override
  String get storeThanksSupport => 'Thanks for your support!';

  @override
  String get storeRestore => 'Restore purchases';

  @override
  String get storeResetDev => 'Reset purchases (dev)';

  @override
  String get storeResetDevBlurb => 'Forget test purchases on this device';

  @override
  String get storePrivacyOptions => 'Privacy options';

  @override
  String get storePrivacyOptionsBlurb => 'Change your ad consent choices';

  @override
  String get storePending =>
      'Purchase pending: it unlocks as soon as the store approves it.';

  @override
  String get storeNeedsConnection =>
      'Purchases need an internet connection. Check it and try again.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack delivered to your Armory: $items';
  }

  @override
  String get storeAmmoFallback => 'Ammo';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass active: every ship is in your hangar. Thanks!';

  @override
  String storeSupporterDelivered(int coins) {
    return 'Thanks for your support! Every Expedition is open, ads are gone, and the Supporter Livery and $coins 💰 are yours.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game unlocked: every Expedition is open and ads are gone. Thanks!';

  @override
  String get storeRestoreFailed =>
      'Couldn\'t reach the store. Check your connection and try again.';

  @override
  String get storeRestoreNone => 'No purchases to restore on this account.';

  @override
  String get storeRestored => 'Purchases restored.';

  @override
  String get routeShowRoute => 'Show route';

  @override
  String get routeWatchDemo => 'Watch a demo';

  @override
  String get routeGuidedCap => 'A guided flight can earn up to 2★';

  @override
  String get routeDemoFlight => 'DEMO FLIGHT';

  @override
  String get routeFlyItYourself => 'Fly it yourself';

  @override
  String get routeTakeControls => 'Take the controls';

  @override
  String get routeGuide => 'Route guide';

  @override
  String get routeGuideBlurb => 'Guided flights earn up to 2★';

  @override
  String get routeRaceMyBest => 'Race my best';

  @override
  String get routeRaceBlurbNone => 'Your best flight as a gold ghost';

  @override
  String routeRaceBlurb(String time) {
    return 'Gold ghost · $time · stars unaffected';
  }

  @override
  String miscNoMailApp(String email) {
    return 'No mail app found. Write to $email';
  }

  @override
  String get miscCopy => 'Copy';

  @override
  String get miscReminderTitle => 'Radio calls';

  @override
  String get miscReminderNotNow => 'Not now';

  @override
  String get miscReminderYes => 'Yes, call me';

  @override
  String get miscReminderBody =>
      'Want OPS to call when the daily dispatch is posted or a relief run is waiting? At most once a day, never while you fly. You can switch it off in Settings.';

  @override
  String get miscLicensesBack => 'Licenses';

  @override
  String get miscLoading => 'LOADING…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packages',
      one: '1 package',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. Built with open-source software. Thanks to everyone who made these.';

  @override
  String get miscLicensesGame => 'GAME';

  @override
  String get miscAchievementUnlocked => 'ACHIEVEMENT UNLOCKED';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APPROVED BY';

  @override
  String get miscCopiedToClipboard => 'Copied to the clipboard';

  @override
  String get menuTagline => 'DEEP-SPACE CARGO TOW';

  @override
  String get menuLaunch => 'Launch';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'Daily';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'DAILY ✓';

  @override
  String get menuMissions => 'Missions';

  @override
  String get menuGarage => 'Garage';

  @override
  String get menuGarageSubtitle => 'Gear · Armory';

  @override
  String menuGarageNotFitted(String item) {
    return '$item not fitted';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count NEW',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => 'FIT';

  @override
  String get menuLogbook => 'Logbook';

  @override
  String get menuAwards => 'Awards';

  @override
  String get menuSettingsSubtitle => 'Sound · Controls';

  @override
  String get menuReliefRequests => 'Relief requests';

  @override
  String contractRewardDone(int xp, int coins) {
    return '+$xp XP · $coins 💰';
  }

  @override
  String contractRewardProgress(int progress, int target, int xp, int coins) {
    return '$progress/$target · $xp XP · $coins 💰';
  }

  @override
  String get contractAllDoneToday =>
      'All done for today. New contracts tomorrow.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deliver $count cargos in $world',
      one: 'Deliver 1 cargo in $world',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Land $count times with ≥ $fuel% fuel',
      one: 'Land with ≥ $fuel% fuel',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deliveries without crashing',
      one: '1 delivery without crashing',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => 'Beat a personal best time';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Earn $count new stars',
      one: 'Earn 1 new star',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return 'Deliver in under ${seconds}s';
  }

  @override
  String get contractDailyChallenge => 'Complete today\'s daily challenge';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Destroy $count turrets and deliver',
      one: 'Destroy 1 turret and deliver',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Open a mystery cache and deliver, $count times',
      one: 'Open a mystery cache and deliver',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery => 'Deliver after a salvage curse';

  @override
  String contractXpLine(String task) {
    return 'Contract: $task';
  }

  @override
  String get contractAllDoneXp => 'All contracts done';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$stars★ to $world';
  }

  @override
  String goalStarsLeft(int stars) {
    return '$stars★ left to earn';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flawless runs to go',
      one: '1 flawless run to go',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => 'Every mission flawless';

  @override
  String get mapTitle => 'Missions';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight: another ship';

  @override
  String factsNewShip(String ship) {
    return '$ship · new ship';
  }

  @override
  String get factsZeroG => 'Zero-g';

  @override
  String factsHeavyGravity(String g) {
    return 'Heavy gravity $g g';
  }

  @override
  String factsLightGravity(String g) {
    return 'Light gravity $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return 'Fuel burn ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return 'Fuel lasts ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return 'Heavy cargo ×$mul';
  }

  @override
  String get factsIcyWalls => 'Icy walls';

  @override
  String get factsGustingWind => 'Gusting wind';

  @override
  String get factsWind => 'Wind';

  @override
  String get factsZeroGPocket => 'Zero-g pocket';

  @override
  String get factsSidewaysGravity => 'Sideways gravity';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gravity wells',
      one: 'Gravity well',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moving hazards',
      one: 'Moving hazard',
    );
    return '$_temp0';
  }

  @override
  String factsTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turrets',
      one: 'Turret',
    );
    return '$_temp0';
  }

  @override
  String get factsReactor => 'Reactor';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fuel canisters',
      one: 'Fuel canister',
    );
    return '$_temp0';
  }

  @override
  String factsStar3Target(int fuel, String time) {
    return '≥ $fuel% fuel · ≤ $time';
  }

  @override
  String factsStar2Target(int fuel) {
    return '≥ $fuel% fuel';
  }

  @override
  String get briefingChapterDone => 'Briefing';

  @override
  String briefingDispatchLine(String tier, String next) {
    return 'Every $tier pilot flies this one today · next dispatch in $next';
  }

  @override
  String briefingHoursMinutes(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String briefingMinutes(int m) {
    return '${m}m';
  }

  @override
  String briefingDailyTitle(String modifier) {
    return 'Daily · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'Mission $number · $world';
  }

  @override
  String get briefingTestFlightNote => 'You fly a different ship today.';

  @override
  String briefingBest(String time) {
    return 'Best $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'Best $time · $fuel% fuel';
  }

  @override
  String get briefingFullGameNote =>
      'Part of the Full Game: one purchase, every Expedition for good, and no ads.';

  @override
  String briefingRaceMyBest(String time) {
    return 'Race my best · $time';
  }

  @override
  String get briefingRaceMyBestOff => 'Race my best · off';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · streak +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · first clear today';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => 'every Expedition · no ads';

  @override
  String get briefingFlyPreviousFirst => 'Fly the one before first';

  @override
  String get briefingLaunch => 'Launch';

  @override
  String get briefingWithRoute => 'With route';

  @override
  String get briefingWithRouteSub => 'max 2★';

  @override
  String briefingShipPar(String ship) {
    return '$ship · par';
  }

  @override
  String briefingShipChip(String ship) {
    return '$ship  ▾';
  }

  @override
  String briefingShipChipNew(String ship) {
    return '$ship · new  ▾';
  }

  @override
  String get briefingShipNotOwned => 'not in your hangar';

  @override
  String get briefingGetMoreShips => 'Get more ships…';

  @override
  String briefingOwnGearOne(String item) {
    return 'You own $item: not fitted';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You own $count gear items you haven\'t fitted',
      one: 'You own 1 gear item you haven\'t fitted',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return 'Loadout: $rope · $kit';
  }

  @override
  String get briefingFitGear => 'Fit gear';

  @override
  String get briefingGarage => 'Garage';

  @override
  String get awardsTitle => 'Awards';

  @override
  String get logbookTitle => 'Pilot Logbook';

  @override
  String get logbookFlightHours => 'Flight hours';

  @override
  String logbookHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get logbookFlights => 'Flights';

  @override
  String get logbookDeliveries => 'Deliveries';

  @override
  String get logbookCrashes => 'Crashes';

  @override
  String get logbookFuelBurned => 'Fuel burned';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => 'Stars';

  @override
  String get logbookTotalXp => 'Total XP';

  @override
  String get logbookDailyStreak => 'Daily streak';

  @override
  String get logbookFlightRecord => 'Flight record';

  @override
  String logbookMissionLog(int read, int total) {
    return 'Mission log  $read/$total';
  }

  @override
  String get logbookTypeRatings => 'Type ratings';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return 'Relic catalogue  $found/$total';
  }

  @override
  String get logbookIdeasTitle => 'Ideas or trouble?';

  @override
  String get logbookIdeasBody =>
      'Tell the developer what to fix or what you would like next.';

  @override
  String get logbookWriteToUs => 'Write to us';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ Rated';

  @override
  String get logbookNotRated => 'Not rated';

  @override
  String get logbookUndiscoveredBoon => 'An undiscovered boon.';

  @override
  String get logbookUndiscoveredCurse => 'An undiscovered curse.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  next: $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  next: ★$stars';
  }

  @override
  String get garageTitle => 'Garage';

  @override
  String get garageTabShips => 'Ships';

  @override
  String get garageTabLiveries => 'Liveries';

  @override
  String get garageTabTowGear => 'Tow gear';

  @override
  String get garageTabHandling => 'Handling';

  @override
  String get garageTabPlumes => 'Plumes';

  @override
  String get garageTabArmory => 'Armory';

  @override
  String get garageCaptionShips =>
      'Each ship flies differently · fly any you own where it fits · stars stay fair (fuel scaled by range)';

  @override
  String get garageCaptionLooks => 'Looks only · no effect on flight';

  @override
  String get garageCaptionRopes =>
      'Sidegrades: each line trades one strength for a weakness · ▲▼ compare with the one you fly now';

  @override
  String get garageCaptionKits =>
      'Sidegrades: easier handling, paid in fuel or tank · ▲▼ compare with the one you fly now';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item is free at $rank — $xp XP to go. Fly missions to earn XP.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return 'Need $coins more 💰 for $item. Stars and promotions pay coins.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · preview';
  }

  @override
  String get garageBuyFit => 'Buy & fit';

  @override
  String get garageBuyWear => 'Buy & wear';

  @override
  String garageBuyPrice(int cost) {
    return 'Buy · $cost 💰';
  }

  @override
  String get garageLookNote =>
      'A new look. It does not change how the ship flies.';

  @override
  String garageBalanceGear(int coins, int left) {
    return 'You have $coins 💰 · $left 💰 left after. You can switch back to any gear you own at any time.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return 'You have $coins 💰 · $left 💰 left after. Switch looks any time.';
  }

  @override
  String get garageTry => 'Try';

  @override
  String get garageOnTrial => 'ON TRIAL · NEXT LEVEL';

  @override
  String garageOwnItFor(int cost) {
    return 'own it for $cost 💰';
  }

  @override
  String get garageFitted => 'FITTED';

  @override
  String get garageEquipped => 'EQUIPPED';

  @override
  String get garageFit => 'FIT';

  @override
  String get garageUse => 'USE';

  @override
  String get garageOwned => 'owned';

  @override
  String garageFreeXpToGo(int xp) {
    return 'free · $xp XP to go';
  }

  @override
  String garageNeedMore(int coins) {
    return 'need $coins more';
  }

  @override
  String get garageRibbonNew => 'NEW';

  @override
  String get garageRibbonAffordable => 'AFFORDABLE';

  @override
  String get garageRibbonNotFitted => 'NOT FITTED';

  @override
  String get shipsTraitCannon => 'Cannon';

  @override
  String get shipsTraitHoverAssist => 'Hover assist';

  @override
  String get shipsTraitAutoLevels => 'Auto-levels';

  @override
  String get shipsTraitLongWinch => 'Long winch';

  @override
  String get shipsTraitCompactHull => 'Compact hull';

  @override
  String get shipsTraitAllRounder => 'All-rounder';

  @override
  String get shipsMissionShip => 'Mission ship';

  @override
  String get shipsMissionShipBlurb =>
      'Each mission flies the ship it was built for.';

  @override
  String get shipsDefault => 'DEFAULT';

  @override
  String get shipsFly => 'FLY';

  @override
  String get shipsTypeRated => 'type-rated';

  @override
  String get shipsStock => 'stock';

  @override
  String shipsOrEarn(String world) {
    return 'or earn: $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Flies $count of $total missions',
      one: 'Flies $count of 1 mission',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return 'Get the $ship';
  }

  @override
  String get shipsNotNow => 'Not now';

  @override
  String shipsFreeRating(String world) {
    return 'Free: fly its type rating, the first mission of $world. Or skip ahead now and fly it on every mission it fits.';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'Need $coins more 💰';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · every ship · $price';
  }

  @override
  String get statsLift => 'LIFT';

  @override
  String get statsTurn => 'TURN';

  @override
  String get statsRange => 'RANGE';

  @override
  String get statsSteady => 'STEADY';

  @override
  String get statsSmall => 'SMALL';

  @override
  String get statsReach => 'REACH';

  @override
  String get statsGive => 'GIVE';

  @override
  String get statsFuel => 'FUEL';

  @override
  String get statsPower => 'POWER';

  @override
  String get statsMining => 'MINING';

  @override
  String get statsAim => 'AIM';

  @override
  String get armoryIntro =>
      'Supply crates turn up on some levels: their ammo is free and keeps 3★ possible. Ammo you carry from here works on any level (not in the daily), but caps that run at 2★.';

  @override
  String get armoryNone => 'none';

  @override
  String get armoryAmmoPacks => 'AMMO PACKS';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'MISSION COMPLETE';

  @override
  String get resultChallengeComplete => 'CHALLENGE COMPLETE';

  @override
  String resultDelivered(String mission) {
    return '\"$mission\" delivered.';
  }

  @override
  String resultFuelChip(int percent) {
    return '$percent% FUEL';
  }

  @override
  String get resultBadgeFlawless => 'FLAWLESS';

  @override
  String resultBadgeNewBest(String seconds) {
    return 'NEW BEST −$seconds s';
  }

  @override
  String get resultBadgeBestFuel => 'BEST FUEL';

  @override
  String get resultNoteContinued => 'Continued flight · max 2★';

  @override
  String get resultNoteCarriedWeapons =>
      'Carried weapons used · max 2★ (crate finds are free)';

  @override
  String resultNoteTrial(String item, int cost) {
    return 'Enjoying the $item? Own it in the Garage for $cost 💰';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'New in the Garage: $item ($cost 💰) and $more more',
      zero: 'New in the Garage: $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ needs $need% fuel left (you had $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ needs a time under ${seconds}s';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ needs $need% fuel left (you had $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return 'Today\'s board · $tier pilots';
  }

  @override
  String get resultDoubleCoins => 'Double coins';

  @override
  String get resultWatchAd => 'Watch an ad';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · Expeditions, no ads · $price';
  }

  @override
  String get resultShare => 'Share';

  @override
  String get resultDone => 'Done';

  @override
  String get resultReplay => 'Replay';

  @override
  String get resultNextMission => 'Next mission';

  @override
  String get rewardPilotXp => 'Pilot XP';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return 'Achievements ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more bonuses',
      one: '1 more bonus',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => 'HULL BREACH';

  @override
  String get crashContinue => 'Continue';

  @override
  String get crashContinueNote => 'Ad · from before the crash · max 2★';

  @override
  String get crashChargeNote => 'Ad · blast a way through · max 2★';

  @override
  String get crashRestart => 'Restart';

  @override
  String get crashTryAgain => 'Try again';

  @override
  String get crashTryAgainNote => 'from just before the crash';

  @override
  String crashResumePad(int pad) {
    return 'Resume · pad $pad';
  }

  @override
  String get crashMaxTwoStars => 'max 2★';

  @override
  String get crashRetry => 'Retry';

  @override
  String get rankUpPromoted => 'PROMOTED';

  @override
  String rankUpPromotionBonus(int coins) {
    return 'Promotion bonus +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return 'Next: $rank at $xp XP';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return 'Next: $rank at $xp XP · $items';
  }

  @override
  String get rankUpFreeGear => 'Free · new tow gear in your Garage';

  @override
  String get rankUpFreeLook => 'Free · in your Garage';

  @override
  String get rankUpFitted => 'FITTED';

  @override
  String get rankUpEquipped => 'EQUIPPED';

  @override
  String get rankUpFitNow => 'Fit now';

  @override
  String get rankUpUseNow => 'Use now';

  @override
  String get rankUpContinue => 'Continue';

  @override
  String get commonBack => 'Back';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonOk => 'OK';

  @override
  String get commonHangar => 'Hangar';

  @override
  String get commonPause => 'Pause';

  @override
  String get commonSettings => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsLanguageBlurb =>
      'Menus, controls and guidance. The story stays in English.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return 'Follows the phone: $language';
  }

  @override
  String get hudCountdownGo => 'GO';

  @override
  String hudReactorCritical(String time) {
    return 'REACTOR CRITICAL — ESCAPE  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return 'TURRETS OFFLINE  ${seconds}s';
  }

  @override
  String get hudFuel => 'FUEL';

  @override
  String get hudLowFuel => 'LOW FUEL';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return 'keep ≥$fuel% fuel · ${seconds}s left';
  }

  @override
  String hudTargetTwo(int fuel) {
    return 'keep ≥$fuel% fuel';
  }

  @override
  String get hudTargetOne => 'deliver the cargo';

  @override
  String get hudThrust => 'THRUST';

  @override
  String get hudFire => 'FIRE';

  @override
  String get hudTow => 'TOW';

  @override
  String get hudDrop => 'DROP';

  @override
  String get hudSalvageSpinning => 'SALVAGE  ? ? ?';

  @override
  String get hudSalvageOpening => 'OPENING…';

  @override
  String get hudSalvageBoon => 'BOON';

  @override
  String get hudSalvageCurse => 'CURSE';

  @override
  String get hudSalvageBoonInstant => 'BOON · INSTANT';

  @override
  String hudLeg(int leg, int count) {
    return 'Leg $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'Daily dispatch · $modifier';
  }

  @override
  String get markerTurret => 'TURRET';

  @override
  String get markerFuel => '+FUEL';

  @override
  String get markerHook => 'HOOK';

  @override
  String get markerLower => 'LOWER ▼';

  @override
  String get markerPod => 'POD';

  @override
  String get markerPad => 'PAD';

  @override
  String get markerNoseUp => 'NOSE UP';

  @override
  String get markerLandBoth => 'LAND BOTH';

  @override
  String get coachSteer => 'STEER';

  @override
  String get coachThrustDetail => 'Hold to fire the engine';

  @override
  String get coachSteerDesktop => 'Rotate the ship';

  @override
  String get coachSteerTilt => 'Tilt the phone like a wheel to rotate';

  @override
  String get coachSteerPoint => 'Drag toward where the nose should point';

  @override
  String get coachSteerDrag => 'Drag left or right to rotate';

  @override
  String get coachFireDesktop => 'Knock out turrets';

  @override
  String get coachFireTouch => 'Tap to knock out turrets';

  @override
  String coachFireCost(String percent) {
    return '$percent fuel / shot';
  }

  @override
  String get coachCrateDesktop => 'Loaded. Fire with';

  @override
  String coachCrateTouch(String label) {
    return 'Loaded. Tap $label to fire';
  }

  @override
  String get drillHoldLabel => 'HOLD HERE';

  @override
  String get drillHoldTower =>
      'Lift into the ring and hold her there. Feather the thrust: short taps, not one long burn.';

  @override
  String get drillReachLabel => 'FLY HERE';

  @override
  String get drillReachTower =>
      'Tilt a little toward the ring, not a lot. Small tilt, small push. Level out to stop.';

  @override
  String get drillLandLabel => 'SET DOWN';

  @override
  String get drillLandTower =>
      'Now set her down in the ring. Nose up, ease off, let her settle.';

  @override
  String get tipNoseDown =>
      'The nose was pointing down, so the engine pushed you into the rock. Keep the nose within a quarter turn of up.';

  @override
  String get tipHardLanding =>
      'Came down too fast. Short taps of thrust slow the fall before the floor.';

  @override
  String get tipWallHit =>
      'Hit the rock too fast. Slow touches only scrape, so ease in near walls.';

  @override
  String get tipMachinery =>
      'Moving machinery breaks the hull on any touch. Wait for the gap.';

  @override
  String get tipShot =>
      'A turret shell got you. Shoot first, or stay out of its sight line.';

  @override
  String get tipMeltdown =>
      'The reactor blew. After a reactor kill, head for the pad straight away.';

  @override
  String get commsRouteArmed =>
      'Route is on your screen. Hold at each red ⊕ and fire along its dashes. Red dots are under fire.';

  @override
  String get commsStarRules =>
      'Stars: ★ deliver, ★★ save fuel, ★★★ save more and beat the clock. Your target is under the fuel bar.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return 'You\'re flying the $ship. $blurb';
  }

  @override
  String get commsCanister =>
      'Fuel canister marked. Fly through it to top up the tank.';

  @override
  String commsCameraTipTouch(String mode) {
    return 'Camera: $mode. Pinch to zoom; more in Pause → Settings → Camera.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'Camera: $mode. Scroll to zoom; more in Pause → Settings → Camera.';
  }

  @override
  String get commsDrillsSkipped =>
      'Good enough for now. Go and hook the pod: hover low over it.';

  @override
  String get commsDrillsDone =>
      'Nicely flown. Now the pod: hover low over it and the hook catches it.';

  @override
  String get commsNoseDown =>
      'Nose down! The engine pushes where the nose points. Turn back toward up before you burn.';

  @override
  String get commsTiltFlat =>
      'Hold the phone up like a wheel to steer by tilt.';

  @override
  String get commsScrapeHint =>
      'Shields take slow touches. Hit the rock fast and you crash.';

  @override
  String get commsTowTipDesktop =>
      'Line control is yours: E drops the pod, Z and X reel it in and out.';

  @override
  String get commsTowTipTouch =>
      'Line control is yours: tap TOW to drop the pod, drag it to reel the line.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'Pod $pod delivered. Tanks full, this pad saves your place. Leg $leg of $count: pod marked.';
  }

  @override
  String get commsLeakPatched => 'Leak patched. Nice.';

  @override
  String get commsBeeGone => 'Bee\'s gone. Good shake.';

  @override
  String get commsCompactorEnding =>
      'Compactor\'s wearing off. You\'ll grow back when there\'s room.';

  @override
  String get commsOvershieldUsed => 'Overshield took that one. It\'s gone now.';

  @override
  String get shipsFitTooBig => 'Too wide for these tunnels';

  @override
  String get shipsFitLowLift => 'Not enough lift here';

  @override
  String get shipsFitLowFuel => 'Tank too small for this run';

  @override
  String get shipsFitNeedsCannon => 'Needs a cannon for the turrets';

  @override
  String get shipsFitParOnly => 'Type rating: fly the rated ship';

  @override
  String get xpDailyChallenge => 'Daily challenge';

  @override
  String xpStreak(int days) {
    return 'Streak ×$days';
  }

  @override
  String get xpFirstDelivery => 'First delivery';

  @override
  String xpNewStars(int count) {
    return 'New stars ×$count';
  }

  @override
  String get xpRepeatDelivery => 'Repeat delivery';

  @override
  String get xpPersonalBest => 'Personal best';

  @override
  String get xpCleanFlight => 'Clean flight';

  @override
  String get xpReplayLimit => 'Daily replay XP limit reached';

  @override
  String get xpReactorEscape => 'Reactor escape';

  @override
  String xpGrit(String curse) {
    return 'Grit: $curse';
  }

  @override
  String xpAchievement(String title) {
    return 'Achievement: $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · free at $rank';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · $coins 💰 to go';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return 'Grit ×$mul: $curse';
  }

  @override
  String get toastAceKicker => 'LIVERY EARNED · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return '#$rank on today\'s $tier board  ·  in the Garage';
  }

  @override
  String get garageEarnedOnly => 'Earned';

  @override
  String get reminderChannelName => 'Mission reminders';

  @override
  String get reminderChannelDesc =>
      'Daily dispatch, streaks and the next relief run';

  @override
  String reminderStreakTitle(int days) {
    return '$days-day streak';
  }

  @override
  String get reminderStreakBodyA =>
      'Today\'s dispatch keeps it alive. One flight.';

  @override
  String reminderStreakBodyB(int next) {
    return 'One dispatch today and the streak holds at $next.';
  }

  @override
  String get reminderStalledRoute =>
      'Still waiting on that run, pilot. The route guide is ready when you are.';

  @override
  String get reminderStalledRetry =>
      'Still waiting on that run, pilot. Tank\'s full for another try.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0 to $place';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'Fly a cleared mission again on less fuel and $place opens.';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'A better score on any cleared mission and $place opens up.';
  }

  @override
  String get reminderGearTitle => 'Hangar note';

  @override
  String reminderGearBodyA(String gear) {
    return 'You have the coins for the $gear. The Garage is holding it for you.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return 'The $gear is in reach. The Garage is holding it for you.';
  }

  @override
  String get reminderContractsTitle => 'Relief requests';

  @override
  String get reminderContractsBodyA =>
      'Three new requests on the board. Bonus XP for all three.';

  @override
  String get reminderContractsBodyB =>
      'New relief requests are up. Clear all three for a bonus.';

  @override
  String get reminderDailyTitle => 'Daily dispatch';

  @override
  String get reminderDailyBodyA =>
      'A new relief run is posted. One flight, today only.';

  @override
  String get reminderDailyBodyB =>
      'Today\'s dispatch is up: one run, one twist, today only.';

  @override
  String reminderExpeditionBody(String brief) {
    return 'Expedition: $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place is holding your next run: $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'The Narrows still need pilots. $cargo is waiting at $place.';
  }

  @override
  String get storySkip => 'Skip';

  @override
  String get storyNext => 'Next';

  @override
  String get storyContinue => 'Continue';

  @override
  String storyChapter(int n) {
    return 'Chapter $n';
  }

  @override
  String storyChapterComplete(int n) {
    return 'Chapter $n complete';
  }

  @override
  String get storyActTwo => 'Act II';

  @override
  String get storyActTwoComplete => 'Act II complete';

  @override
  String get storyOperationLifeline => 'Operation Lifeline';

  @override
  String get dailyStandardRun => 'Standard Run';

  @override
  String get dailyStandardRunDesc => 'Normal physics.';

  @override
  String get dailyLowGravity => 'Low Gravity';

  @override
  String get dailyLowGravityDesc => 'Half gravity — floatier flight.';

  @override
  String get dailyHeavyHaul => 'Heavy Haul';

  @override
  String get dailyHeavyHaulDesc => 'Extra gravity — heavier control.';

  @override
  String get dailyFuelCrisis => 'Fuel Crisis';

  @override
  String get dailyFuelCrisisDesc => 'Twice the fuel burn rate.';

  @override
  String get dailyFuelRich => 'Fuel Rich';

  @override
  String get dailyFuelRichDesc => 'Half the fuel burn rate.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return 'Fly the $ship today.';
  }

  @override
  String get dailySalvageChaos => 'Salvage Chaos';

  @override
  String get dailySalvageChaosDesc =>
      'Three mystery caches. Boon or curse: 50/50.';
}
