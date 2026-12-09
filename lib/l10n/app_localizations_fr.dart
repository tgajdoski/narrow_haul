// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settingsTitle => 'RÉGLAGES';

  @override
  String get settingsCockpit => 'Cockpit';

  @override
  String get settingsAccountInfo => 'Compte et infos';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title : $value';
  }

  @override
  String get settingsSoundEffects => 'Effets sonores';

  @override
  String get settingsMusic => 'Musique';

  @override
  String get settingsVibration => 'Vibrations';

  @override
  String get settingsVibrationBlurb =>
      'Crash, atterrissage et accroche du câble';

  @override
  String get settingsReminders => 'Rappels';

  @override
  String get settingsRemindersBlurb =>
      'Mission du jour et prochain vol, une fois par jour au plus';

  @override
  String get settingsRemindersBlocked =>
      'Les notifications sont coupées pour Narrow Haul. Active-les dans les réglages du téléphone.';

  @override
  String get settingsLeftHanded => 'Commandes pour gaucher';

  @override
  String get settingsLeftHandedBlurb => 'Poussée à gauche, direction à droite';

  @override
  String get settingsMinimap => 'Minicarte';

  @override
  String get settingsSteerWith => 'Piloter avec';

  @override
  String get settingsSteerTilt => 'Inclinaison';

  @override
  String get settingsSteerTiltBlurb =>
      'Incline le téléphone comme un volant, pas de stick à l\'écran';

  @override
  String get settingsJoystick => 'Joystick';

  @override
  String get settingsSteerJoystickBlurb => 'Le stick à l\'écran';

  @override
  String get settingsSteerClassic => 'Classique';

  @override
  String get settingsSteerClassicBlurb =>
      'Une vitesse, stick à fond = rotation du vaisseau';

  @override
  String get settingsSteerTwoSpeed => 'Deux vitesses';

  @override
  String get settingsSteerTwoSpeedBlurb =>
      'Précis au centre, rapide après le cran doré';

  @override
  String get settingsSteerSmooth => 'Fluide';

  @override
  String get settingsSteerSmoothBlurb =>
      'Deux vitesses avec inertie, démarre et freine en douceur';

  @override
  String get settingsSteerAgile => 'Agile';

  @override
  String get settingsSteerAgileBlurb =>
      'Rapide partout : mi-stick = rotation du vaisseau';

  @override
  String get settingsSteerPoint => 'Visée';

  @override
  String get settingsSteerPointBlurb =>
      'Le nez se tourne là où tu pointes le stick';

  @override
  String get settingsTiltMode => 'Mode d\'inclinaison';

  @override
  String get settingsTiltAngle => 'Angle';

  @override
  String get settingsTiltAngleBlurb =>
      'Le nez suit l\'inclinaison du téléphone';

  @override
  String get settingsTiltSpeed => 'Vitesse';

  @override
  String get settingsTiltSpeedBlurb => 'Penche pour tourner, comme le stick';

  @override
  String get settingsTiltSensitivity => 'Sensibilité';

  @override
  String get settingsTiltLow => 'Faible';

  @override
  String get settingsTiltLowBlurb => 'Penche plus pour tourner';

  @override
  String get settingsTiltNormal => 'Normale';

  @override
  String get settingsTiltNormalBlurb => 'Une légère inclinaison tourne le nez';

  @override
  String get settingsTiltHigh => 'Forte';

  @override
  String get settingsTiltHighBlurb => 'La moindre inclinaison le fait tourner';

  @override
  String get settingsCamera => 'Caméra';

  @override
  String get settingsCameraDynamic => 'Dynamique';

  @override
  String get settingsCameraDynamicBlurb =>
      'Recule en vitesse, se rapproche quand tu lâches';

  @override
  String get settingsCameraLookAhead => 'Anticipation';

  @override
  String get settingsCameraLookAheadBlurb =>
      'Regarde où tu vas, s\'élargit pendant le remorquage';

  @override
  String get settingsCameraCentred => 'Centrée';

  @override
  String get settingsCameraCentredBlurb => 'Fixée sur le vaisseau, sans zoom';

  @override
  String get settingsCameraWide => 'Large';

  @override
  String get settingsCameraWideBlurb =>
      'Plus de grotte en vue, vaisseau plus petit';

  @override
  String get settingsCameraClassic => 'Classique';

  @override
  String get settingsCameraClassicBlurb => 'Vue fixe, défile seulement au bord';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsZoomBlurb =>
      'Pince à deux doigts en vol (molette ou + / −)';

  @override
  String get settingsZoomBlurbReset =>
      'Touche pour réinitialiser · pince à deux doigts en vol';

  @override
  String get settingsPrivacyPolicy => 'Confidentialité';

  @override
  String get settingsSupport => 'Assistance';

  @override
  String get settingsFeedback => 'Avis · idées';

  @override
  String get settingsCredits => 'Crédits · Approuvé par';

  @override
  String get settingsLicenses => 'Licences open source';

  @override
  String get settingsResetProgress => 'Réinitialiser la progression';

  @override
  String get settingsResetTitle => 'Réinitialiser la progression ?';

  @override
  String get settingsResetButton => 'Réinitialiser';

  @override
  String get settingsResetBody =>
      'Tes étoiles, temps, grade, pièces, succès et objets du Garage seront effacés. Les achats (suppression des pubs, Supporter Livery), la livrée Dispatch Ace et les réglages sont conservés. Action irréversible.';

  @override
  String settingsGamesAchievements(String platform) {
    return 'Succès $platform';
  }

  @override
  String get settingsGamesAchievementsBlurb =>
      'Progression sauvegardée dans le cloud';

  @override
  String get settingsStarLeaderboard => 'Classement des étoiles';

  @override
  String settingsGamesSignIn(String platform) {
    return 'Se connecter à $platform';
  }

  @override
  String get settingsGamesSignInBlurb => 'Sauvegarde cloud, succès, classement';

  @override
  String get pausePaused => 'PAUSE';

  @override
  String get pauseResume => 'Reprendre';

  @override
  String get pauseRestart => 'Recommencer';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb =>
      'Toutes les expéditions, et plus de pubs entre les missions. À toi pour de bon.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (tu as déjà le Full Game)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      'Tous les vaisseaux, actuels et à venir. Chacun se gagne aussi en jouant.';

  @override
  String get storeAdsRemoved => 'Pubs supprimées';

  @override
  String get storeThanksSupporting => 'Merci de soutenir Narrow Haul !';

  @override
  String storeAdFreeUntil(String date) {
    return 'Sans pub jusqu\'au $date';
  }

  @override
  String get storeThanksSupport => 'Merci pour ton soutien !';

  @override
  String get storeRestore => 'Restaurer les achats';

  @override
  String get storeResetDev => 'Réinitialiser les achats (dev)';

  @override
  String get storeResetDevBlurb =>
      'Oublier les achats de test sur cet appareil';

  @override
  String get storePrivacyOptions => 'Options de confidentialité';

  @override
  String get storePrivacyOptionsBlurb =>
      'Modifier tes choix de consentement publicitaire';

  @override
  String get storePending =>
      'Achat en attente : il se débloque dès que la boutique l\'approuve.';

  @override
  String get storeNeedsConnection =>
      'Les achats nécessitent une connexion internet. Vérifie-la et réessaie.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack livré à ton armurerie : $items';
  }

  @override
  String get storeAmmoFallback => 'Munitions';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass actif : tous les vaisseaux sont dans ton hangar. Merci !';

  @override
  String storeSupporterDelivered(int coins) {
    return 'Merci pour ton soutien ! Toutes les expéditions sont ouvertes, les pubs ont disparu, et la Supporter Livery et $coins 💰 sont à toi.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game débloqué : toutes les expéditions sont ouvertes et les pubs ont disparu. Merci !';

  @override
  String get storeRestoreFailed =>
      'Boutique injoignable. Vérifie ta connexion et réessaie.';

  @override
  String get storeRestoreNone => 'Aucun achat à restaurer sur ce compte.';

  @override
  String get storeRestored => 'Achats restaurés.';

  @override
  String get routeShowRoute => 'Itinéraire';

  @override
  String get routeWatchDemo => 'Voir une démo';

  @override
  String get routeGuidedCap => 'Un vol guidé rapporte au plus 2★';

  @override
  String get routeDemoFlight => 'VOL DE DÉMO';

  @override
  String get routeFlyItYourself => 'À toi de jouer';

  @override
  String get routeTakeControls => 'Prendre les commandes';

  @override
  String get routeGuide => 'Guide d\'itinéraire';

  @override
  String get routeGuideBlurb => 'Les vols guidés rapportent au plus 2★';

  @override
  String get routeRaceMyBest => 'Battre mon record';

  @override
  String get routeRaceBlurbNone => 'Ton meilleur vol en fantôme doré';

  @override
  String routeRaceBlurb(String time) {
    return 'Fantôme doré · $time · sans effet sur les étoiles';
  }

  @override
  String miscNoMailApp(String email) {
    return 'Aucune app de mail trouvée. Écris à $email';
  }

  @override
  String get miscCopy => 'Copier';

  @override
  String get miscReminderTitle => 'Appels radio';

  @override
  String get miscReminderNotNow => 'Pas maintenant';

  @override
  String get miscReminderYes => 'Oui, appelle-moi';

  @override
  String get miscReminderBody =>
      'OPS t\'appelle quand la mission du jour est publiée ou qu\'un vol de secours t\'attend ? Une fois par jour au plus, jamais en vol. Tu peux couper ça dans les Réglages.';

  @override
  String get miscLicensesBack => 'Licences';

  @override
  String get miscLoading => 'CHARGEMENT…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paquets',
      one: '1 paquet',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. Conçu avec des logiciels open source. Merci à tous ceux qui les ont créés.';

  @override
  String get miscLicensesGame => 'JEU';

  @override
  String get miscAchievementUnlocked => 'SUCCÈS DÉBLOQUÉ';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APPROUVÉ PAR';

  @override
  String get miscCopiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get menuTagline => 'REMORQUAGE DE FRET SPATIAL';

  @override
  String get menuLaunch => 'Décoller';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'Du jour';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'JOUR ✓';

  @override
  String get menuMissions => 'Missions';

  @override
  String get menuGarage => 'Garage';

  @override
  String get menuGarageSubtitle => 'Matériel · Armurerie';

  @override
  String menuGarageNotFitted(String item) {
    return '$item non monté';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count NOUVEAUX',
      one: '$count NOUVEAU',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => 'À MONTER';

  @override
  String get menuLogbook => 'Carnet';

  @override
  String get menuAwards => 'Succès';

  @override
  String get menuSettingsSubtitle => 'Son · Commandes';

  @override
  String get menuReliefRequests => 'Demandes de secours';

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
      'Tout est fait pour aujourd\'hui. Nouveaux contrats demain.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Livrer $count cargaisons dans $world',
      one: 'Livrer 1 cargaison dans $world',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se poser $count fois avec ≥ $fuel% de carburant',
      one: 'Se poser avec ≥ $fuel% de carburant',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livraisons sans crash',
      one: '1 livraison sans crash',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => 'Battre un record personnel';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gagner $count nouvelles étoiles',
      one: 'Gagner 1 nouvelle étoile',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return 'Livrer en moins de $seconds s';
  }

  @override
  String get contractDailyChallenge => 'Réussir le défi du jour';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Détruire $count tourelles et livrer',
      one: 'Détruire 1 tourelle et livrer',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ouvrir une cache mystère et livrer, $count fois',
      one: 'Ouvrir une cache mystère et livrer',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery => 'Livrer après un malus d\'épave';

  @override
  String contractXpLine(String task) {
    return 'Contrat : $task';
  }

  @override
  String get contractAllDoneXp => 'Tous les contrats remplis';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$stars★ avant $world';
  }

  @override
  String goalStarsLeft(int stars) {
    return '$stars★ à gagner';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count vols sans faute',
      one: 'Encore 1 vol sans faute',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => 'Toutes les missions sans faute';

  @override
  String get mapTitle => 'Missions';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight : autre vaisseau';

  @override
  String factsNewShip(String ship) {
    return '$ship · nouveau vaisseau';
  }

  @override
  String get factsZeroG => 'Apesanteur';

  @override
  String factsHeavyGravity(String g) {
    return 'Gravité $g g';
  }

  @override
  String factsLightGravity(String g) {
    return 'Gravité $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return 'Consommation ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return 'Carburant dure ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return 'Fret lourd ×$mul';
  }

  @override
  String get factsIcyWalls => 'Parois glacées';

  @override
  String get factsGustingWind => 'Rafales';

  @override
  String get factsWind => 'Vent';

  @override
  String get factsZeroGPocket => 'Poche d\'apesanteur';

  @override
  String get factsSidewaysGravity => 'Gravité latérale';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puits de gravité',
      one: 'Puits de gravité',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count obstacles mobiles',
      one: 'Obstacle mobile',
    );
    return '$_temp0';
  }

  @override
  String factsTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tourelles',
      one: 'Tourelle',
    );
    return '$_temp0';
  }

  @override
  String get factsReactor => 'Réacteur';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bidons',
      one: 'Bidon',
    );
    return '$_temp0';
  }

  @override
  String factsStar3Target(int fuel, String time) {
    return '≥ $fuel% carbu · ≤ $time';
  }

  @override
  String factsStar2Target(int fuel) {
    return '≥ $fuel% carbu';
  }

  @override
  String get briefingChapterDone => 'Briefing';

  @override
  String briefingDispatchLine(String tier, String next) {
    return 'Tous les pilotes $tier font celle-ci aujourd\'hui · prochaine mission dans $next';
  }

  @override
  String briefingHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String briefingMinutes(int m) {
    return '$m min';
  }

  @override
  String briefingDailyTitle(String modifier) {
    return 'Du jour · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'Mission $number · $world';
  }

  @override
  String get briefingTestFlightNote =>
      'Tu pilotes un autre vaisseau aujourd\'hui.';

  @override
  String briefingBest(String time) {
    return 'Record $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'Record $time · $fuel% carburant';
  }

  @override
  String get briefingFullGameNote =>
      'Dans le Full Game : un achat, toutes les expéditions, sans pubs.';

  @override
  String briefingRaceMyBest(String time) {
    return 'Battre mon record · $time';
  }

  @override
  String get briefingRaceMyBestOff => 'Battre mon record · non';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · série +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · première réussite du jour';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => 'toutes les expéditions · sans pub';

  @override
  String get briefingFlyPreviousFirst => 'Fais d\'abord la précédente';

  @override
  String get briefingLaunch => 'Décoller';

  @override
  String get briefingWithRoute => 'Avec guide';

  @override
  String get briefingWithRouteSub => 'max 2★';

  @override
  String briefingShipPar(String ship) {
    return '$ship · prévu';
  }

  @override
  String briefingShipChip(String ship) {
    return '$ship  ▾';
  }

  @override
  String briefingShipChipNew(String ship) {
    return '$ship · nouveau  ▾';
  }

  @override
  String get briefingShipNotOwned => 'pas dans ton hangar';

  @override
  String get briefingGetMoreShips => 'Plus de vaisseaux…';

  @override
  String briefingOwnGearOne(String item) {
    return 'Tu as $item : non monté';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tu as $count équipements non montés',
      one: 'Tu as 1 équipement non monté',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return 'Équipement : $rope · $kit';
  }

  @override
  String get briefingFitGear => 'Monter';

  @override
  String get briefingGarage => 'Garage';

  @override
  String get awardsTitle => 'Succès';

  @override
  String get logbookTitle => 'Carnet de vol';

  @override
  String get logbookFlightHours => 'Heures de vol';

  @override
  String logbookHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get logbookFlights => 'Vols';

  @override
  String get logbookDeliveries => 'Livraisons';

  @override
  String get logbookCrashes => 'Crashs';

  @override
  String get logbookFuelBurned => 'Carburant brûlé';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => 'Étoiles';

  @override
  String get logbookTotalXp => 'XP total';

  @override
  String get logbookDailyStreak => 'Série quotidienne';

  @override
  String get logbookFlightRecord => 'États de service';

  @override
  String logbookMissionLog(int read, int total) {
    return 'Journal de mission  $read/$total';
  }

  @override
  String get logbookTypeRatings => 'Qualifications de type';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return 'Catalogue des reliques  $found/$total';
  }

  @override
  String get logbookIdeasTitle => 'Des idées ou un souci ?';

  @override
  String get logbookIdeasBody =>
      'Dis au développeur ce qu\'il faut corriger ou ce que tu aimerais voir ensuite.';

  @override
  String get logbookWriteToUs => 'Nous écrire';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ Qualifié';

  @override
  String get logbookNotRated => 'Non qualifié';

  @override
  String get logbookUndiscoveredBoon => 'Un bonus encore inconnu.';

  @override
  String get logbookUndiscoveredCurse => 'Un malus encore inconnu.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  suivant : $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  suivant : ★$stars';
  }

  @override
  String get garageTitle => 'Garage';

  @override
  String get garageTabShips => 'Vaisseaux';

  @override
  String get garageTabLiveries => 'Livrées';

  @override
  String get garageTabTowGear => 'Remorquage';

  @override
  String get garageTabHandling => 'Pilotage';

  @override
  String get garageTabPlumes => 'Panaches';

  @override
  String get garageTabArmory => 'Armurerie';

  @override
  String get garageCaptionShips =>
      'Chaque vaisseau a son pilotage · pilote ceux que tu possèdes là où ils passent · étoiles équitables (carburant ajusté à l\'autonomie)';

  @override
  String get garageCaptionLooks => 'Look seulement · aucun effet sur le vol';

  @override
  String get garageCaptionRopes =>
      'Compromis : chaque câble échange un atout contre un défaut · ▲▼ comparé à celui que tu utilises';

  @override
  String get garageCaptionKits =>
      'Compromis : pilotage plus facile, payé en carburant ou en réservoir · ▲▼ comparé à celui que tu utilises';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item est gratuit au grade $rank : encore $xp XP. Fais des missions pour gagner de l\'XP.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return 'Il te manque $coins 💰 pour $item. Les étoiles et les promotions rapportent des pièces.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · aperçu';
  }

  @override
  String get garageBuyFit => 'Acheter et monter';

  @override
  String get garageBuyWear => 'Acheter et utiliser';

  @override
  String garageBuyPrice(int cost) {
    return 'Acheter · $cost 💰';
  }

  @override
  String get garageLookNote =>
      'Un nouveau look. Il ne change pas le pilotage du vaisseau.';

  @override
  String garageBalanceGear(int coins, int left) {
    return 'Tu as $coins 💰 · il t\'en restera $left 💰. Tu peux remonter tout matériel que tu possèdes à tout moment.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return 'Tu as $coins 💰 · il t\'en restera $left 💰. Change de look quand tu veux.';
  }

  @override
  String get garageTry => 'Essayer';

  @override
  String get garageOnTrial => 'À L\'ESSAI · NIVEAU SUIVANT';

  @override
  String garageOwnItFor(int cost) {
    return 'à toi pour $cost 💰';
  }

  @override
  String get garageFitted => 'MONTÉ';

  @override
  String get garageEquipped => 'ÉQUIPÉ';

  @override
  String get garageFit => 'MONTER';

  @override
  String get garageUse => 'ÉQUIPER';

  @override
  String get garageOwned => 'possédé';

  @override
  String garageFreeXpToGo(int xp) {
    return 'gratuit · encore $xp XP';
  }

  @override
  String garageNeedMore(int coins) {
    return 'il manque $coins';
  }

  @override
  String get garageRibbonNew => 'NOUVEAU';

  @override
  String get garageRibbonAffordable => 'ABORDABLE';

  @override
  String get garageRibbonNotFitted => 'NON MONTÉ';

  @override
  String get shipsTraitCannon => 'Canon';

  @override
  String get shipsTraitHoverAssist => 'Aide au vol stationnaire';

  @override
  String get shipsTraitAutoLevels => 'Auto-stabilisé';

  @override
  String get shipsTraitLongWinch => 'Treuil long';

  @override
  String get shipsTraitCompactHull => 'Coque compacte';

  @override
  String get shipsTraitAllRounder => 'Polyvalent';

  @override
  String get shipsMissionShip => 'Vaisseau de mission';

  @override
  String get shipsMissionShipBlurb =>
      'Chaque mission se vole avec le vaisseau prévu pour elle.';

  @override
  String get shipsDefault => 'PAR DÉFAUT';

  @override
  String get shipsFly => 'PILOTER';

  @override
  String get shipsTypeRated => 'qualifié';

  @override
  String get shipsStock => 'de série';

  @override
  String shipsOrEarn(String world) {
    return 'ou gagne-le : $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Vole sur $count missions sur $total',
      one: 'Vole sur $count mission sur 1',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return 'Obtenir le $ship';
  }

  @override
  String get shipsNotNow => 'Pas maintenant';

  @override
  String shipsFreeRating(String world) {
    return 'Gratuit : réussis sa qualification de type, la première mission de $world. Ou prends-le dès maintenant et pilote-le sur chaque mission où il passe.';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'Il manque $coins 💰';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · tous les vaisseaux · $price';
  }

  @override
  String get statsLift => 'LEVAGE';

  @override
  String get statsTurn => 'VIRAGE';

  @override
  String get statsRange => 'PORTÉE';

  @override
  String get statsSteady => 'STABLE';

  @override
  String get statsSmall => 'COMPACT';

  @override
  String get statsReach => 'ALLONGE';

  @override
  String get statsGive => 'SOUPLE';

  @override
  String get statsFuel => 'CARBU';

  @override
  String get statsPower => 'DÉGÂTS';

  @override
  String get statsMining => 'FORAGE';

  @override
  String get statsAim => 'VISÉE';

  @override
  String get armoryIntro =>
      'Des caisses de ravitaillement apparaissent sur certains niveaux : leurs munitions sont gratuites et laissent les 3★ possibles. Les munitions emportées d\'ici marchent sur tous les niveaux (pas le défi du jour), mais limitent le vol à 2★.';

  @override
  String get armoryNone => 'aucune';

  @override
  String get armoryAmmoPacks => 'PACKS DE MUNITIONS';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'MISSION ACCOMPLIE';

  @override
  String get resultChallengeComplete => 'DÉFI RELEVÉ';

  @override
  String resultDelivered(String mission) {
    return '« $mission » livrée.';
  }

  @override
  String resultFuelChip(int percent) {
    return '$percent% CARBU';
  }

  @override
  String get resultBadgeFlawless => 'SANS FAUTE';

  @override
  String resultBadgeNewBest(String seconds) {
    return 'RECORD −$seconds s';
  }

  @override
  String get resultBadgeBestFuel => 'RECORD CARBU';

  @override
  String get resultNoteContinued => 'Vol poursuivi · max 2★';

  @override
  String get resultNoteCarriedWeapons =>
      'Armes emportées utilisées · max 2★ (celles des caisses sont gratuites)';

  @override
  String resultNoteTrial(String item, int cost) {
    return '$item te plaît ? Il est à toi au Garage pour $cost 💰';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Nouveau au Garage : $item ($cost 💰) et $more de plus',
      zero: 'Nouveau au Garage : $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ demande $need% de carburant restant (tu avais $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ demande un temps sous $seconds s';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ demande $need% de carburant restant (tu avais $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return 'Classement du jour · pilotes $tier';
  }

  @override
  String get resultDoubleCoins => 'Pièces ×2';

  @override
  String get resultWatchAd => 'Regarder une pub';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · expéditions, sans pub · $price';
  }

  @override
  String get resultShare => 'Partager';

  @override
  String get resultDone => 'Terminé';

  @override
  String get resultReplay => 'Rejouer';

  @override
  String get resultNextMission => 'Mission suivante';

  @override
  String get rewardPilotXp => 'XP de pilote';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return 'Succès ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bonus de plus',
      one: '1 bonus de plus',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => 'COQUE PERCÉE';

  @override
  String get crashContinue => 'Continuer';

  @override
  String get crashContinueNote => 'Pub · d\'avant le crash · max 2★';

  @override
  String get crashChargeNote => 'Pub · fais-toi un passage · max 2★';

  @override
  String get crashRestart => 'Recommencer';

  @override
  String get crashTryAgain => 'Réessayer';

  @override
  String get crashTryAgainNote => 'juste avant le crash';

  @override
  String crashResumePad(int pad) {
    return 'Reprendre · plateforme $pad';
  }

  @override
  String get crashMaxTwoStars => 'max 2★';

  @override
  String get crashRetry => 'Rejouer';

  @override
  String get rankUpPromoted => 'PROMU';

  @override
  String rankUpPromotionBonus(int coins) {
    return 'Prime de promotion +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return 'Suivant : $rank à $xp XP';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return 'Suivant : $rank à $xp XP · $items';
  }

  @override
  String get rankUpFreeGear =>
      'Gratuit · nouveau matériel de remorquage au Garage';

  @override
  String get rankUpFreeLook => 'Gratuit · dans ton Garage';

  @override
  String get rankUpFitted => 'MONTÉ';

  @override
  String get rankUpEquipped => 'ÉQUIPÉ';

  @override
  String get rankUpFitNow => 'Monter';

  @override
  String get rankUpUseNow => 'Utiliser';

  @override
  String get rankUpContinue => 'Continuer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonOk => 'OK';

  @override
  String get commonHangar => 'Hangar';

  @override
  String get commonPause => 'Pause';

  @override
  String get commonSettings => 'Réglages';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Système';

  @override
  String get settingsLanguageBlurb =>
      'Menus, commandes et guidage. L\'histoire reste en anglais.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return 'Suit le téléphone : $language';
  }

  @override
  String get hudCountdownGo => 'GO';

  @override
  String hudReactorCritical(String time) {
    return 'RÉACTEUR CRITIQUE — FUIS  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return 'TOURELLES HS  $seconds s';
  }

  @override
  String get hudFuel => 'CARBU';

  @override
  String get hudLowFuel => 'CARBU BAS';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return 'garde ≥$fuel% carbu · $seconds s restantes';
  }

  @override
  String hudTargetTwo(int fuel) {
    return 'garde ≥$fuel% carbu';
  }

  @override
  String get hudTargetOne => 'livre la cargaison';

  @override
  String get hudThrust => 'POUSSÉE';

  @override
  String get hudFire => 'FEU';

  @override
  String get hudTow => 'TREUIL';

  @override
  String get hudDrop => 'LÂCHER';

  @override
  String get hudSalvageSpinning => 'ÉPAVE  ? ? ?';

  @override
  String get hudSalvageOpening => 'OUVERTURE…';

  @override
  String get hudSalvageBoon => 'BONUS';

  @override
  String get hudSalvageCurse => 'MALUS';

  @override
  String get hudSalvageBoonInstant => 'BONUS · IMMÉDIAT';

  @override
  String hudLeg(int leg, int count) {
    return 'Étape $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'Mission du jour · $modifier';
  }

  @override
  String get markerTurret => 'TOURELLE';

  @override
  String get markerFuel => '+CARBU';

  @override
  String get markerHook => 'ACCROCHE';

  @override
  String get markerLower => 'DESCENDS ▼';

  @override
  String get markerPod => 'CAPSULE';

  @override
  String get markerPad => 'PLATEFORME';

  @override
  String get markerNoseUp => 'NEZ EN HAUT';

  @override
  String get markerLandBoth => 'POSE LES DEUX';

  @override
  String get coachSteer => 'DIRECTION';

  @override
  String get coachThrustDetail => 'Maintiens pour allumer le moteur';

  @override
  String get coachSteerDesktop => 'Fais pivoter le vaisseau';

  @override
  String get coachSteerTilt =>
      'Incline le téléphone comme un volant pour pivoter';

  @override
  String get coachSteerPoint => 'Glisse vers où le nez doit pointer';

  @override
  String get coachSteerDrag => 'Glisse à gauche ou à droite pour pivoter';

  @override
  String get coachFireDesktop => 'Neutralise les tourelles';

  @override
  String get coachFireTouch => 'Touche pour neutraliser les tourelles';

  @override
  String coachFireCost(String percent) {
    return '$percent carbu / tir';
  }

  @override
  String get coachCrateDesktop => 'Chargé. Tire avec';

  @override
  String coachCrateTouch(String label) {
    return 'Chargé. Touche $label pour tirer';
  }

  @override
  String get drillHoldLabel => 'RESTE ICI';

  @override
  String get drillHoldTower =>
      'Monte dans l\'anneau et tiens-le là. Dose la poussée : petites pressions, pas un long jet.';

  @override
  String get drillReachLabel => 'PASSE ICI';

  @override
  String get drillReachTower =>
      'Penche un peu vers l\'anneau, pas trop. Petite inclinaison, petite poussée. Redresse pour stopper.';

  @override
  String get drillLandLabel => 'POSE-TOI ICI';

  @override
  String get drillLandTower =>
      'Maintenant, pose-le dans l\'anneau. Nez en haut, réduis, laisse-le se poser.';

  @override
  String get tipNoseDown =>
      'Le nez pointait vers le bas, le moteur t\'a poussé dans la roche. Garde le nez à moins d\'un quart de tour du haut.';

  @override
  String get tipHardLanding =>
      'Descente trop rapide. De petites pressions de poussée freinent la chute avant le sol.';

  @override
  String get tipWallHit =>
      'Choc trop rapide contre la roche. Un contact lent ne fait qu\'érafler : approche les parois en douceur.';

  @override
  String get tipMachinery =>
      'Les machines mobiles brisent la coque au moindre contact. Attends l\'ouverture.';

  @override
  String get tipShot =>
      'Un obus de tourelle t\'a eu. Tire le premier, ou reste hors de sa ligne de mire.';

  @override
  String get tipMeltdown =>
      'Le réacteur a explosé. Après l\'avoir détruit, file droit vers la plateforme.';

  @override
  String get commsRouteArmed =>
      'Itinéraire à l\'écran. Arrête-toi à chaque ⊕ rouge et tire le long des tirets. Points rouges = sous le feu.';

  @override
  String get commsStarRules =>
      'Étoiles : ★ livrer, ★★ économiser, ★★★ encore plus et battre le chrono. Ton objectif est sous la jauge.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return 'Tu pilotes le $ship. $blurb';
  }

  @override
  String get commsCanister =>
      'Bidon de carburant marqué. Passe dedans pour refaire le plein.';

  @override
  String commsCameraTipTouch(String mode) {
    return 'Caméra : $mode. Pince pour zoomer ; plus dans Pause → Réglages → Caméra.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'Caméra : $mode. Molette pour zoomer ; plus dans Pause → Réglages → Caméra.';
  }

  @override
  String get commsDrillsSkipped =>
      'Ça ira pour l\'instant. Va accrocher la capsule : survole-la de près.';

  @override
  String get commsDrillsDone =>
      'Joli vol. Maintenant la capsule : survole-la de près et le crochet l\'attrape.';

  @override
  String get commsNoseDown =>
      'Nez en bas ! Le moteur pousse là où pointe le nez. Remonte-le avant de mettre les gaz.';

  @override
  String get commsTiltFlat =>
      'Tiens le téléphone droit comme un volant pour piloter par inclinaison.';

  @override
  String get commsScrapeHint =>
      'Le bouclier encaisse les contacts lents. Touche la roche vite et c\'est le crash.';

  @override
  String get commsTowTipDesktop =>
      'Le câble est à toi : E lâche la capsule, Z et X enroulent et déroulent.';

  @override
  String get commsTowTipTouch =>
      'Le câble est à toi : touche TREUIL pour lâcher la capsule, glisse pour enrouler.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'Capsule $pod livrée. Plein fait, cette plateforme garde ta place. Étape $leg sur $count : capsule marquée.';
  }

  @override
  String get commsLeakPatched => 'Fuite colmatée. Bien joué.';

  @override
  String get commsBeeGone => 'L\'abeille est partie. Bien secoué.';

  @override
  String get commsCompactorEnding =>
      'Le compacteur s\'épuise. Tu reprendras ta taille quand il y aura la place.';

  @override
  String get commsOvershieldUsed =>
      'Le surbouclier a encaissé celui-là. Il est épuisé.';

  @override
  String get shipsFitTooBig => 'Trop large pour ces tunnels';

  @override
  String get shipsFitLowLift => 'Pas assez de poussée ici';

  @override
  String get shipsFitLowFuel => 'Réservoir trop petit pour ce vol';

  @override
  String get shipsFitNeedsCannon => 'Il faut un canon contre les tourelles';

  @override
  String get shipsFitParOnly => 'Qualification : vaisseau qualifié requis';

  @override
  String get xpDailyChallenge => 'Défi du jour';

  @override
  String xpStreak(int days) {
    return 'Série ×$days';
  }

  @override
  String get xpFirstDelivery => 'Première livraison';

  @override
  String xpNewStars(int count) {
    return 'Nouvelles étoiles ×$count';
  }

  @override
  String get xpRepeatDelivery => 'Livraison répétée';

  @override
  String get xpPersonalBest => 'Record personnel';

  @override
  String get xpCleanFlight => 'Vol propre';

  @override
  String get xpReplayLimit => 'Limite d\'XP quotidienne des rejeux atteinte';

  @override
  String get xpReactorEscape => 'Fuite du réacteur';

  @override
  String xpGrit(String curse) {
    return 'Cran : $curse';
  }

  @override
  String xpAchievement(String title) {
    return 'Succès : $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · gratuit au grade $rank';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · encore $coins 💰';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return 'Cran ×$mul : $curse';
  }

  @override
  String get toastAceKicker => 'LIVRÉE GAGNÉE · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return 'N°$rank du classement $tier du jour  ·  au Garage';
  }

  @override
  String get garageEarnedOnly => 'À gagner';

  @override
  String get reminderChannelName => 'Rappels de mission';

  @override
  String get reminderChannelDesc =>
      'Mission du jour, séries et le prochain vol de secours';

  @override
  String reminderStreakTitle(int days) {
    return 'Série de $days jours';
  }

  @override
  String get reminderStreakBodyA =>
      'La mission du jour la garde en vie. Un seul vol.';

  @override
  String reminderStreakBodyB(int next) {
    return 'Une mission du jour aujourd\'hui et la série passe à $next.';
  }

  @override
  String get reminderStalledRoute =>
      'Ce vol t\'attend toujours, pilote. Le guide d\'itinéraire est prêt quand tu l\'es.';

  @override
  String get reminderStalledRetry =>
      'Ce vol t\'attend toujours, pilote. Le réservoir est plein pour un nouvel essai.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
    );
    return '$_temp0 avant $place';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'Refais une mission réussie avec moins de carburant et $place s\'ouvre.';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'Un meilleur score sur une mission réussie et $place s\'ouvre.';
  }

  @override
  String get reminderGearTitle => 'Note du hangar';

  @override
  String reminderGearBodyA(String gear) {
    return 'Tu as les pièces pour : $gear. Le Garage te le met de côté.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear est à ta portée. Le Garage te le met de côté.';
  }

  @override
  String get reminderContractsTitle => 'Demandes de secours';

  @override
  String get reminderContractsBodyA =>
      'Trois nouvelles demandes au tableau. XP bonus pour les trois.';

  @override
  String get reminderContractsBodyB =>
      'Nouvelles demandes de secours. Remplis les trois pour un bonus.';

  @override
  String get reminderDailyTitle => 'Mission du jour';

  @override
  String get reminderDailyBodyA =>
      'Un nouveau vol de secours est publié. Un seul vol, aujourd\'hui seulement.';

  @override
  String get reminderDailyBodyB =>
      'La mission du jour est là : un vol, un twist, aujourd\'hui seulement.';

  @override
  String reminderExpeditionBody(String brief) {
    return 'Expédition : $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place te garde ton prochain vol : $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'Les Narrows ont encore besoin de pilotes. À $place, on attend : $cargo.';
  }

  @override
  String get storySkip => 'Passer';

  @override
  String get storyNext => 'Suivant';

  @override
  String get storyContinue => 'Continuer';

  @override
  String storyChapter(int n) {
    return 'Chapitre $n';
  }

  @override
  String storyChapterComplete(int n) {
    return 'Chapitre $n terminé';
  }

  @override
  String get storyActTwo => 'Acte II';

  @override
  String get storyActTwoComplete => 'Acte II terminé';

  @override
  String get storyOperationLifeline => 'Opération Lifeline';

  @override
  String get dailyStandardRun => 'Vol standard';

  @override
  String get dailyStandardRunDesc => 'Physique normale.';

  @override
  String get dailyLowGravity => 'Gravité faible';

  @override
  String get dailyLowGravityDesc =>
      'Gravité réduite de moitié : vol plus flottant.';

  @override
  String get dailyHeavyHaul => 'Charge lourde';

  @override
  String get dailyHeavyHaulDesc => 'Gravité accrue : pilotage plus lourd.';

  @override
  String get dailyFuelCrisis => 'Crise de carburant';

  @override
  String get dailyFuelCrisisDesc => 'Consommation de carburant doublée.';

  @override
  String get dailyFuelRich => 'Carburant abondant';

  @override
  String get dailyFuelRichDesc =>
      'Consommation de carburant réduite de moitié.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return 'Aujourd\'hui, tu pilotes : $ship.';
  }

  @override
  String get dailySalvageChaos => 'Chaos des caches';

  @override
  String get dailySalvageChaosDesc =>
      'Trois caches mystère. Bonus ou malus : 50/50.';

  @override
  String get shipBlurbKestrel => 'Cargo standard. Équilibré et indulgent.';

  @override
  String get shipBlurbHopper => 'Éclaireur léger. Vire vite, petit réservoir.';

  @override
  String get shipBlurbMule =>
      'Poids lourd. Gros moteur et réservoir, vire lentement.';

  @override
  String get shipBlurbSkate =>
      'Stabilisé. Se redresse tout seul quand tu lâches.';

  @override
  String get shipBlurbVector =>
      'Commandes électriques. Annule la gravité pendant la poussée.';

  @override
  String get shipBlurbTalon =>
      'Escorte armée. Canon de nez, chaque tir coûte du carburant.';

  @override
  String get gearBlurbRopeCable => 'Rigide et prévisible. La référence.';

  @override
  String get gearBlurbRopeChain =>
      'Des maillons lourds calment le balancement, mais alourdissent la charge.';

  @override
  String get gearBlurbRopeBraided =>
      'Attrape un peu plus loin et cède aux arrêts brusques ; balance plus large.';

  @override
  String get gearBlurbRopeEnergy =>
      'Attrape la capsule en vol stationnaire. Élastique : rebondit aux arrêts.';

  @override
  String get gearBlurbRopeNeon =>
      'Très élastique : absorbe les chocs, catapulte la capsule. Imprécis.';

  @override
  String get gearBlurbRopeTractor =>
      'Verrouille à distance, sans câble. Consomme du carburant ; la roche coupe le faisceau.';

  @override
  String get gearBlurbKitNone => 'Le vaisseau d\'origine.';

  @override
  String get gearBlurbKitGyro =>
      'Redresse le vaisseau quand tu lâches. Consomme 6 % de plus.';

  @override
  String get gearBlurbKitVerniers =>
      'Vire 25 % plus vite. Réservoir 10 % plus petit.';

  @override
  String get gearBlurbKitDampers =>
      'La dérive s\'éteint : arrêts et vol stationnaire faciles. Plus lent, 8 % de carburant en plus.';

  @override
  String get weaponBlurbCannon =>
      'Le canon de nez du Talon. Chaque obus coûte du carburant ; il neutralise les tourelles et abat leurs obus, mais ricoche sur la roche et les machines.';

  @override
  String get weaponBlurbDemoCharge =>
      'Une onde de choc autour du vaisseau : détruit obstacles et tourelles à portée, balaie les tirs ennemis et perce la roche. Ta coque est protégée ; la capsule est bousculée.';

  @override
  String get weaponBlurbGravityBomb =>
      'Larguée par le ventre, elle tombe : elle suit l\'attraction locale (vent et puits la dévient) et explose au contact.';

  @override
  String get weaponBlurbMiningLaser =>
      'Maintiens pour découper. Un court faisceau depuis le nez qui creuse la roche, tranche les machines et brûle les obus qui le croisent. Les munitions sont des secondes de faisceau.';

  @override
  String get weaponBlurbSeeker =>
      'Verrouille la tourelle, le réacteur ou l\'obstacle visible le plus proche et s\'y guide tout seul.';

  @override
  String get weaponBlurbFlak =>
      'Cinq plombs en éventail. Vient vite à bout des pendules et des canons ventouses, inutile contre la roche.';

  @override
  String get salvageQuipOvershield =>
      'Surbouclier actif. Il encaisse un coup pour toi.';

  @override
  String get salvageBlurbOvershield =>
      'Le prochain crash ou obus dans les 10 s rebondit, tout simplement.';

  @override
  String get salvageQuipTopOff =>
      'Du carburant de rab là-dedans. Plein refait.';

  @override
  String get salvageBlurbTopOff => 'Un tiers de réservoir, sur-le-champ.';

  @override
  String get salvageQuipAfterburner =>
      'Kit de postcombustion. Plus de poussée, même conso.';

  @override
  String get salvageBlurbAfterburner =>
      '40 % de poussée en plus pendant 8 s, sans surconsommation.';

  @override
  String get salvageQuipFuelSaver =>
      'Économiseur activé. Pousse autant que tu veux.';

  @override
  String get salvageBlurbFuelSaver =>
      'Le moteur ne consomme rien pendant 10 s.';

  @override
  String get salvageQuipStealth =>
      'Champ furtif. Les canons ne te voient plus.';

  @override
  String get salvageBlurbStealth =>
      'Les tourelles ne peuvent pas te verrouiller pendant 8 s.';

  @override
  String get salvageQuipCompactor =>
      'Compacteur ! Te voilà format poche. Faufile-toi tant que ça dure.';

  @override
  String get salvageBlurbCompactor =>
      'Le vaisseau rétrécit à 70 % pendant 15 s. Il reprend sa taille quand il y a la place.';

  @override
  String get salvageQuipChrono =>
      'Champ chrono. Tout ralentit. Prends ton temps.';

  @override
  String get salvageBlurbChrono =>
      'La grotte tourne à 60 % de sa vitesse pendant 6 s.';

  @override
  String get salvageQuipAntiGrav => 'Bulle antigrav. Léger comme une plume.';

  @override
  String get salvageBlurbAntiGrav =>
      'Moitié moins d\'attraction sur le vaisseau et la capsule pendant 10 s.';

  @override
  String salvageQuipLucky(int coins) {
    return 'Des objets de valeur ! Ramène-les : +$coins pièces à la livraison.';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins pièces, versées si tu livres.';
  }

  @override
  String get salvageQuipAmmoCache =>
      'Des munitions là-dedans. Regarde ton bouton FEU.';

  @override
  String get salvageBlurbAmmoCache =>
      'Des munitions d\'une arme au hasard pour ce vol.';

  @override
  String get salvageQuipSwarmSting =>
      'C\'était une ruche. Tu enfles. Tourne sur toi pour la chasser !';

  @override
  String get salvageBlurbSwarmSting =>
      'Une abeille pique la coque : elle enfle pendant 10 s. Tourner la chasse.';

  @override
  String get salvageQuipFuelLeak =>
      'Piège ! Tu perds du carburant. Pose-toi pour colmater.';

  @override
  String get salvageBlurbFuelLeak =>
      'Consommation doublée pendant 8 s. Un posé colmate la fuite.';

  @override
  String get salvageQuipSporeTrip =>
      'C\'étaient des spores. Tout risque de… tanguer. Fie-toi à tes jauges.';

  @override
  String get salvageBlurbSporeTrip =>
      'Spores extraterrestres : la grotte ondule et scintille pendant 8 s.';

  @override
  String get salvageQuipCrossedWires =>
      'Court-circuit ! La gauche est à droite, la droite à gauche. Doucement.';

  @override
  String get salvageBlurbCrossedWires =>
      'La direction s\'inverse pendant 5 s (jamais près de la plateforme).';

  @override
  String get salvageQuipSputter => 'Carburant sale. Le moteur tousse.';

  @override
  String get salvageBlurbSputter =>
      'Le moteur se coupe un instant chaque seconde, pendant 6 s.';

  @override
  String get salvageQuipBlackout =>
      'Plus de lumière ! Juste le phare. Sers-toi de la minicarte.';

  @override
  String get salvageBlurbBlackout =>
      'Seul le phare éclaire la grotte pendant 8 s.';

  @override
  String get salvageQuipHiccups => 'Le gyro a le hoquet. Accroche-toi… hic !';

  @override
  String get salvageBlurbHiccups => 'Le gyro secoue le nez pendant 6 s.';

  @override
  String get salvageQuipHeavyHeart =>
      'Quelque chose s\'est glissé dans la capsule. Elle est plus lourde.';

  @override
  String get salvageBlurbHeavyHeart =>
      'La capsule remorquée pèse 40 % de plus pendant 10 s.';

  @override
  String get salvageQuipFlareBeacon =>
      'Une fusée éclairante colle à ta coque. Tous les canons te repèrent !';

  @override
  String get salvageBlurbFlareBeacon =>
      'Les tourelles rechargent 50 % plus vite pendant 6 s.';

  @override
  String get seasonBlurbMidwinterAirlift =>
      'Plus de caches, plus de bonus, les trouvailles de valeur rapportent double.';

  @override
  String get seasonLineMidwinterAirlift =>
      'Le Midwinter Airlift a commencé. Plus de caches dehors, et les trouvailles de valeur rapportent double.';

  @override
  String get seasonBlurbRelicStorm =>
      'Les reliques font des siennes : plus de caches, plus de malus, Cran payé double.';

  @override
  String get seasonLineRelicStorm =>
      'Les grottes vibrent fort. Les reliques se réveillent de travers. Ramène un malus : le cran paie double.';

  @override
  String get achDescFirstHaul => 'Termine ta première mission.';

  @override
  String get achDescFuelMiser =>
      'Termine une mission avec au moins 85 % de carburant.';

  @override
  String get achDescSpeedHauler =>
      'Termine une mission en moins de 30 secondes.';

  @override
  String get achDescNoScratch =>
      'Termine 5 missions d\'affilée sans recommencer.';

  @override
  String get achDescPerfectPilot => 'Obtiens 3 étoiles sur chaque mission.';

  @override
  String get achDescLevel10 => 'Atteins la mission 10.';

  @override
  String get achDescLevel20 => 'Termine toutes les missions.';

  @override
  String get achDescDailyPilot => 'Réussis un défi du jour.';

  @override
  String get achDescCargoSwinger =>
      'Accroche la cargaison et fais-lui faire un tour complet avant d\'atterrir.';

  @override
  String get achDescRankCommercial => 'Obtiens ta licence de Commercial Pilot.';

  @override
  String get achDescRankCaptain => 'Deviens Captain.';

  @override
  String get achDescRankChief => 'Atteins le sommet de la carrière de pilote.';

  @override
  String get achDescFullManifest =>
      'Remplis toutes les demandes de secours d\'une journée.';

  @override
  String get achDescWeekOnDuty => 'Réussis le défi du jour 7 jours d\'affilée.';

  @override
  String get achDescCenturyHauler => 'Livre 100 cargaisons.';

  @override
  String get achDescFleetQualified =>
      'Obtiens la qualification de type de chaque vaisseau.';

  @override
  String get achDescOffType =>
      'Obtiens 3 étoiles sur une mission avec un autre vaisseau que celui prévu.';

  @override
  String get achDescStormRider =>
      'Obtiens 3 étoiles sur une mission avec du vent.';

  @override
  String get achDescOrbitalMechanic =>
      'Obtiens 3 étoiles sur une mission avec un puits de gravité.';

  @override
  String get achDescHeavyLifter => 'Livre une cargaison à 1,5 g ou plus.';

  @override
  String get achDescTestPilot => 'Réussis un défi du jour Test Flight.';

  @override
  String get achDescWeaponsHot => 'Détruis ta première tourelle de défense.';

  @override
  String get achDescMeltdownEscape =>
      'Détruis un cœur de réacteur et livre avant qu\'il n\'explose.';

  @override
  String get achDescHoldFire =>
      'Livre sur une mission défendue avec un vaisseau armé sans tirer un seul coup.';

  @override
  String get achDescHotRefuel => 'Ramasse 10 bidons de carburant en vol.';

  @override
  String get achDescOpenedTheBox => 'Ouvre ta première cache mystère.';

  @override
  String get achDescGambler => 'Ouvre 50 caches mystère.';

  @override
  String get achDescGhostProtocol =>
      'Traverse le viseur d\'une tourelle sous Stealth Field.';

  @override
  String get achDescBeeLieveIt =>
      'Livre en étant encore enflé par un Swarm Sting.';

  @override
  String get achDescBadTrip => 'Livre pendant un Spore Trip.';

  @override
  String get achDescShakeItOff =>
      'Chasse l\'abeille d\'un Swarm Sting en tournant avant la fin.';

  @override
  String get achDescClover => 'Ouvre trois bonus d\'affilée.';

  @override
  String get achDescSalvageCollector =>
      'Trouve tous les effets d\'épave mystère (voir le Carnet de vol).';

  @override
  String get achDescFlawlessWorld =>
      'Réussis toutes les missions d\'un monde sans faute : 3 étoiles et pas une éraflure.';

  @override
  String get rankPerkStudent => 'Bienvenue à bord';

  @override
  String get rankPerkPrivate => 'Ailes d\'argent';

  @override
  String get rankPerkCommercial => '+5 % de pièces · Demandes de secours';

  @override
  String get rankPerkSecondOfficer => 'Matériel de remorquage Long Line';

  @override
  String get rankPerkFirstOfficer => '+10 % de pièces · Livrée Carbon';

  @override
  String get rankPerkSeniorFirstOfficer => 'Panache Afterburner';

  @override
  String get rankPerkCaptain => '+15 % de pièces · Livrée Captain\'s Gold Trim';

  @override
  String get rankPerkSeniorCaptain => 'Étoile de commandement';

  @override
  String get rankPerkTrainingCaptain => 'Lauriers d\'instructeur';

  @override
  String get rankPerkChiefPilot => '+20 % de pièces · Panache Aurora';

  @override
  String get looksEarnHowDispatchAce =>
      'Finis dans le top 10 d\'un classement de la Mission du jour';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item ne s\'achète pas. Pour l\'obtenir : $how.';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · $fuel % de carburant restant';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return 'Mission du jour de Narrow Haul (pilotes $tier) : livrée en $result.$extra Tu fais mieux ? $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Livraison via « $mission » ($world) dans Narrow Haul : $result.$extra $url';
  }

  @override
  String shareHauled(
    String cargo,
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Transporté : $cargo, via « $mission » ($world) dans Narrow Haul : $result.$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return 'Mission du jour · pilotes $tier';
  }

  @override
  String get shareCardTime => 'TEMPS';

  @override
  String get shareCardFuelLeft => 'CARBU RESTANT';

  @override
  String get shareCardTagline => 'Tu fais mieux ?';

  @override
  String get shareCardStart => 'DÉPART';
}
