// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get settingsTitle => 'EINSTELLUNGEN';

  @override
  String get settingsCockpit => 'Cockpit';

  @override
  String get settingsAccountInfo => 'Konto & Infos';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => 'Soundeffekte';

  @override
  String get settingsMusic => 'Musik';

  @override
  String get settingsVibration => 'Vibration';

  @override
  String get settingsVibrationBlurb => 'Absturz, Landung und Seilhaken';

  @override
  String get settingsReminders => 'Erinnerungen';

  @override
  String get settingsRemindersBlurb =>
      'Tageseinsatz und nächster Flug, höchstens einmal am Tag';

  @override
  String get settingsRemindersBlocked =>
      'Mitteilungen für Narrow Haul sind aus. Schalte sie in den Einstellungen des Handys ein.';

  @override
  String get settingsLeftHanded => 'Linkshänder-Steuerung';

  @override
  String get settingsLeftHandedBlurb => 'Schub links, Steuern rechts';

  @override
  String get settingsMinimap => 'Minikarte';

  @override
  String get settingsSteerWith => 'Steuern mit';

  @override
  String get settingsSteerTilt => 'Neigen';

  @override
  String get settingsSteerTiltBlurb =>
      'Neig das Handy wie ein Lenkrad, kein Stick auf dem Bildschirm';

  @override
  String get settingsJoystick => 'Joystick';

  @override
  String get settingsSteerJoystickBlurb => 'Der Stick auf dem Bildschirm';

  @override
  String get settingsSteerClassic => 'Klassisch';

  @override
  String get settingsSteerClassicBlurb =>
      'Ein Tempo, voller Stick = Drehrate des Schiffs';

  @override
  String get settingsSteerTwoSpeed => 'Zweistufig';

  @override
  String get settingsSteerTwoSpeedBlurb =>
      'Innen präzise, schnell ab der goldenen Kerbe';

  @override
  String get settingsSteerSmooth => 'Weich';

  @override
  String get settingsSteerSmoothBlurb =>
      'Zweistufig mit Trägheit, sanft rein und raus';

  @override
  String get settingsSteerAgile => 'Agil';

  @override
  String get settingsSteerAgileBlurb =>
      'Überall schnell: halber Stick = Drehrate des Schiffs';

  @override
  String get settingsSteerPoint => 'Zeigen';

  @override
  String get settingsSteerPointBlurb =>
      'Die Nase dreht dorthin, wohin du den Stick zeigst';

  @override
  String get settingsTiltMode => 'Neigemodus';

  @override
  String get settingsTiltAngle => 'Winkel';

  @override
  String get settingsTiltAngleBlurb => 'Die Nase folgt der Neigung des Handys';

  @override
  String get settingsTiltSpeed => 'Tempo';

  @override
  String get settingsTiltSpeedBlurb => 'Neigen zum Drehen, wie beim Stick';

  @override
  String get settingsTiltSensitivity => 'Neige-Empfindlichkeit';

  @override
  String get settingsTiltLow => 'Niedrig';

  @override
  String get settingsTiltLowBlurb => 'Weiter neigen zum Drehen';

  @override
  String get settingsTiltNormal => 'Normal';

  @override
  String get settingsTiltNormalBlurb => 'Ein kleines Neigen dreht die Nase';

  @override
  String get settingsTiltHigh => 'Hoch';

  @override
  String get settingsTiltHighBlurb => 'Schon die kleinste Neigung dreht';

  @override
  String get settingsCamera => 'Kamera';

  @override
  String get settingsCameraDynamic => 'Dynamisch';

  @override
  String get settingsCameraDynamicBlurb =>
      'Zoomt raus bei Tempo, rein beim Loslassen';

  @override
  String get settingsCameraLookAhead => 'Vorausblick';

  @override
  String get settingsCameraLookAheadBlurb =>
      'Schaut voraus, öffnet sich beim Schleppen';

  @override
  String get settingsCameraCentred => 'Zentriert';

  @override
  String get settingsCameraCentredBlurb => 'Fest auf dem Schiff, kein Zoom';

  @override
  String get settingsCameraWide => 'Weit';

  @override
  String get settingsCameraWideBlurb => 'Mehr von der Höhle, kleineres Schiff';

  @override
  String get settingsCameraClassic => 'Klassisch';

  @override
  String get settingsCameraClassicBlurb => 'Ruhiges Bild, scrollt erst am Rand';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsZoomBlurb =>
      'Im Flug mit zwei Fingern ziehen (Mausrad oder + / −)';

  @override
  String get settingsZoomBlurbReset =>
      'Tippen zum Zurücksetzen · im Flug mit zwei Fingern ziehen';

  @override
  String get settingsPrivacyPolicy => 'Datenschutz';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsFeedback => 'Feedback · Ideen senden';

  @override
  String get settingsCredits => 'Credits · Abgenommen von';

  @override
  String get settingsLicenses => 'Open-Source-Lizenzen';

  @override
  String get settingsResetProgress => 'Fortschritt zurücksetzen';

  @override
  String get settingsResetTitle => 'Fortschritt zurücksetzen?';

  @override
  String get settingsResetButton => 'Zurücksetzen';

  @override
  String get settingsResetBody =>
      'Das löscht deine Sterne, Zeiten, deinen Rang, Münzen, Erfolge und Garage-Gegenstände. Käufe (Werbefreiheit, Supporter Livery), die Dispatch-Ace-Lackierung und Einstellungen bleiben. Das lässt sich nicht rückgängig machen.';

  @override
  String settingsGamesAchievements(String platform) {
    return '$platform-Erfolge';
  }

  @override
  String get settingsGamesAchievementsBlurb =>
      'Fortschritt in der Cloud gesichert';

  @override
  String get settingsStarLeaderboard => 'Sterne-Rangliste';

  @override
  String settingsGamesSignIn(String platform) {
    return 'Bei $platform anmelden';
  }

  @override
  String get settingsGamesSignInBlurb => 'Cloud-Speicher, Erfolge, Rangliste';

  @override
  String get pausePaused => 'PAUSE';

  @override
  String get pauseResume => 'Weiter';

  @override
  String get pauseRestart => 'Neustart';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb =>
      'Alle Expeditionen und keine Werbung zwischen den Missionen. Für immer deins.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (das Full Game hast du schon)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      'Jedes Schiff jetzt und jedes kommende. Jedes lässt sich auch erspielen.';

  @override
  String get storeAdsRemoved => 'Werbung entfernt';

  @override
  String get storeThanksSupporting => 'Danke, dass du Narrow Haul unterstützt!';

  @override
  String storeAdFreeUntil(String date) {
    return 'Werbefrei bis $date';
  }

  @override
  String get storeThanksSupport => 'Danke für deine Unterstützung!';

  @override
  String get storeRestore => 'Käufe wiederherstellen';

  @override
  String get storeResetDev => 'Käufe zurücksetzen (Dev)';

  @override
  String get storeResetDevBlurb => 'Testkäufe auf diesem Gerät vergessen';

  @override
  String get storePrivacyOptions => 'Datenschutzoptionen';

  @override
  String get storePrivacyOptionsBlurb => 'Deine Werbe-Einwilligung ändern';

  @override
  String get storePending =>
      'Kauf ausstehend: Er wird freigeschaltet, sobald der Store ihn bestätigt.';

  @override
  String get storeNeedsConnection =>
      'Käufe brauchen eine Internetverbindung. Prüfe sie und versuch es nochmal.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack in deine Waffenkammer geliefert: $items';
  }

  @override
  String get storeAmmoFallback => 'Munition';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass aktiv: Jedes Schiff steht in deinem Hangar. Danke!';

  @override
  String storeSupporterDelivered(int coins) {
    return 'Danke für deine Unterstützung! Alle Expeditionen sind offen, die Werbung ist weg, und die Supporter Livery und $coins 💰 gehören dir.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game freigeschaltet: Alle Expeditionen sind offen und die Werbung ist weg. Danke!';

  @override
  String get storeRestoreFailed =>
      'Store nicht erreichbar. Prüfe deine Verbindung und versuch es nochmal.';

  @override
  String get storeRestoreNone =>
      'Keine Käufe zum Wiederherstellen auf diesem Konto.';

  @override
  String get storeRestored => 'Käufe wiederhergestellt.';

  @override
  String get routeShowRoute => 'Route';

  @override
  String get routeWatchDemo => 'Demoflug';

  @override
  String get routeGuidedCap => 'Ein geführter Flug bringt höchstens 2★';

  @override
  String get routeDemoFlight => 'DEMOFLUG';

  @override
  String get routeFlyItYourself => 'Selbst fliegen';

  @override
  String get routeTakeControls => 'Steuer übernehmen';

  @override
  String get routeGuide => 'Routenführung';

  @override
  String get routeGuideBlurb => 'Geführte Flüge bringen höchstens 2★';

  @override
  String get routeRaceMyBest => 'Gegen meine Bestzeit';

  @override
  String get routeRaceBlurbNone => 'Dein bester Flug als goldener Geist';

  @override
  String routeRaceBlurb(String time) {
    return 'Goldener Geist · $time · zählt nicht für Sterne';
  }

  @override
  String miscNoMailApp(String email) {
    return 'Keine Mail-App gefunden. Schreib an $email';
  }

  @override
  String get miscCopy => 'Kopieren';

  @override
  String get miscReminderTitle => 'Funkrufe';

  @override
  String get miscReminderNotNow => 'Nicht jetzt';

  @override
  String get miscReminderYes => 'Ja, ruf mich';

  @override
  String get miscReminderBody =>
      'Soll OPS dich rufen, wenn der Tageseinsatz steht oder ein Hilfsflug wartet? Höchstens einmal am Tag, nie während du fliegst. Du kannst es in den Einstellungen ausschalten.';

  @override
  String get miscLicensesBack => 'Lizenzen';

  @override
  String get miscLoading => 'LÄDT…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Pakete',
      one: '1 Paket',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. Gebaut mit Open-Source-Software. Danke an alle, die sie geschaffen haben.';

  @override
  String get miscLicensesGame => 'SPIEL';

  @override
  String get miscAchievementUnlocked => 'ERFOLG FREIGESCHALTET';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'ABGENOMMEN VON';

  @override
  String get miscCopiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get menuTagline => 'FRACHTSCHLEPPER IM ALL';

  @override
  String get menuLaunch => 'Start';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'Täglich';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'TÄGLICH ✓';

  @override
  String get menuMissions => 'Missionen';

  @override
  String get menuGarage => 'Garage';

  @override
  String get menuGarageSubtitle => 'Ausrüstung · Waffen';

  @override
  String menuGarageNotFitted(String item) {
    return '$item nicht montiert';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count NEU',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => 'RÜSTEN';

  @override
  String get menuLogbook => 'Logbuch';

  @override
  String get menuAwards => 'Erfolge';

  @override
  String get menuSettingsSubtitle => 'Sound · Steuerung';

  @override
  String get menuReliefRequests => 'Hilfsgesuche';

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
      'Alles erledigt für heute. Neue Aufträge morgen.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Liefere $count Frachten in $world',
      one: 'Liefere 1 Fracht in $world',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lande $count-mal mit ≥ $fuel% Treibstoff',
      one: 'Lande mit ≥ $fuel% Treibstoff',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lieferungen ohne Absturz',
      one: '1 Lieferung ohne Absturz',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => 'Schlag eine persönliche Bestzeit';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hol $count neue Sterne',
      one: 'Hol 1 neuen Stern',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return 'Liefere in unter $seconds s';
  }

  @override
  String get contractDailyChallenge => 'Schaff den heutigen Tageseinsatz';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zerstöre $count Geschütztürme und liefere',
      one: 'Zerstöre 1 Geschützturm und liefere',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Öffne einen Rätselbehälter und liefere, $count-mal',
      one: 'Öffne einen Rätselbehälter und liefere',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery => 'Liefere nach einem Bergegut-Fluch';

  @override
  String contractXpLine(String task) {
    return 'Auftrag: $task';
  }

  @override
  String get contractAllDoneXp => 'Alle Aufträge erledigt';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$stars★ bis $world';
  }

  @override
  String goalStarsLeft(int stars) {
    return 'Noch $stars★ zu holen';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count makellose Flüge',
      one: 'Noch 1 makelloser Flug',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => 'Jede Mission makellos';

  @override
  String get mapTitle => 'Missionen';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight: anderes Schiff';

  @override
  String factsNewShip(String ship) {
    return '$ship · neues Schiff';
  }

  @override
  String get factsZeroG => 'Schwerelos';

  @override
  String factsHeavyGravity(String g) {
    return 'Schwerkraft $g g';
  }

  @override
  String factsLightGravity(String g) {
    return 'Schwerkraft $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return 'Verbrauch ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return 'Treibstoff hält ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return 'Schwere Fracht ×$mul';
  }

  @override
  String get factsIcyWalls => 'Vereiste Wände';

  @override
  String get factsGustingWind => 'Böiger Wind';

  @override
  String get factsWind => 'Wind';

  @override
  String get factsZeroGPocket => 'Schwerelose Zone';

  @override
  String get factsSidewaysGravity => 'Seitliche Schwerkraft';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Schwerkraftbrunnen',
      one: 'Schwerkraftbrunnen',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bewegte Fallen',
      one: 'Bewegte Falle',
    );
    return '$_temp0';
  }

  @override
  String factsTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geschütze',
      one: 'Geschütz',
    );
    return '$_temp0';
  }

  @override
  String get factsReactor => 'Reaktor';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spritkanister',
      one: 'Spritkanister',
    );
    return '$_temp0';
  }

  @override
  String factsStar3Target(int fuel, String time) {
    return '≥ $fuel% Sprit · ≤ $time';
  }

  @override
  String factsStar2Target(int fuel) {
    return '≥ $fuel% Sprit';
  }

  @override
  String get briefingChapterDone => 'Einsatzbesprechung';

  @override
  String briefingDispatchLine(String tier, String next) {
    return 'Jeder $tier-Pilot fliegt heute diese Mission · nächster Einsatz in $next';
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
    return 'Tageseinsatz · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'Mission $number · $world';
  }

  @override
  String get briefingTestFlightNote => 'Heute fliegst du ein anderes Schiff.';

  @override
  String briefingBest(String time) {
    return 'Bestzeit $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'Bestzeit $time · $fuel% Sprit';
  }

  @override
  String get briefingFullGameNote =>
      'Teil des Full Game: ein Kauf, alle Expeditionen, keine Werbung.';

  @override
  String briefingRaceMyBest(String time) {
    return 'Gegen Bestzeit · $time';
  }

  @override
  String get briefingRaceMyBestOff => 'Gegen Bestzeit · aus';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · Serie +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · erster Abschluss heute';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => 'alle Expeditionen · keine Werbung';

  @override
  String get briefingFlyPreviousFirst => 'Erst die vorige fliegen';

  @override
  String get briefingLaunch => 'Start';

  @override
  String get briefingWithRoute => 'Mit Route';

  @override
  String get briefingWithRouteSub => 'max. 2★';

  @override
  String briefingShipPar(String ship) {
    return '$ship · Par';
  }

  @override
  String briefingShipChip(String ship) {
    return '$ship  ▾';
  }

  @override
  String briefingShipChipNew(String ship) {
    return '$ship · neu  ▾';
  }

  @override
  String get briefingShipNotOwned => 'nicht in deinem Hangar';

  @override
  String get briefingGetMoreShips => 'Mehr Schiffe holen…';

  @override
  String briefingOwnGearOne(String item) {
    return 'Du besitzt $item: nicht montiert';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du besitzt $count Ausrüstungsteile, die nicht montiert sind',
      one: 'Du besitzt 1 Ausrüstungsteil, das nicht montiert ist',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return 'Ausrüstung: $rope · $kit';
  }

  @override
  String get briefingFitGear => 'Montieren';

  @override
  String get briefingGarage => 'Garage';

  @override
  String get awardsTitle => 'Erfolge';

  @override
  String get logbookTitle => 'Pilotenlogbuch';

  @override
  String get logbookFlightHours => 'Flugstunden';

  @override
  String logbookHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get logbookFlights => 'Flüge';

  @override
  String get logbookDeliveries => 'Lieferungen';

  @override
  String get logbookCrashes => 'Abstürze';

  @override
  String get logbookFuelBurned => 'Treibstoff verbraucht';

  @override
  String logbookFuelValue(int units) {
    return '$units E';
  }

  @override
  String get logbookStars => 'Sterne';

  @override
  String get logbookTotalXp => 'XP gesamt';

  @override
  String get logbookDailyStreak => 'Tagesserie';

  @override
  String get logbookFlightRecord => 'Flugbilanz';

  @override
  String logbookMissionLog(int read, int total) {
    return 'Einsatzlog  $read/$total';
  }

  @override
  String get logbookTypeRatings => 'Musterberechtigungen';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return 'Reliktkatalog  $found/$total';
  }

  @override
  String get logbookIdeasTitle => 'Ideen oder Probleme?';

  @override
  String get logbookIdeasBody =>
      'Sag dem Entwickler, was er reparieren soll oder was du dir als Nächstes wünschst.';

  @override
  String get logbookWriteToUs => 'Schreib uns';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ Berechtigt';

  @override
  String get logbookNotRated => 'Nicht berechtigt';

  @override
  String get logbookUndiscoveredBoon => 'Ein unentdeckter Segen.';

  @override
  String get logbookUndiscoveredCurse => 'Ein unentdeckter Fluch.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  nächster: $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  nächster: ★$stars';
  }

  @override
  String get garageTitle => 'Garage';

  @override
  String get garageTabShips => 'Schiffe';

  @override
  String get garageTabLiveries => 'Lackierungen';

  @override
  String get garageTabTowGear => 'Schleppen';

  @override
  String get garageTabHandling => 'Handling';

  @override
  String get garageTabPlumes => 'Flammen';

  @override
  String get garageTabArmory => 'Waffen';

  @override
  String get garageCaptionShips =>
      'Jedes Schiff fliegt anders · flieg jedes eigene, wo es passt · Sterne bleiben fair (Treibstoff nach Reichweite skaliert)';

  @override
  String get garageCaptionLooks => 'Nur Optik · kein Einfluss auf den Flug';

  @override
  String get garageCaptionRopes =>
      'Sidegrades: Jede Leine tauscht eine Stärke gegen eine Schwäche · ▲▼ Vergleich mit deiner aktuellen';

  @override
  String get garageCaptionKits =>
      'Sidegrades: leichteres Handling, bezahlt mit Verbrauch oder Tank · ▲▼ Vergleich mit deinem aktuellen';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item gibt es gratis ab $rank – noch $xp XP. Flieg Missionen für XP.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return 'Dir fehlen $coins 💰 für $item. Sterne und Beförderungen bringen Münzen.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · Vorschau';
  }

  @override
  String get garageBuyFit => 'Kaufen & montieren';

  @override
  String get garageBuyWear => 'Kaufen & nutzen';

  @override
  String garageBuyPrice(int cost) {
    return 'Kaufen · $cost 💰';
  }

  @override
  String get garageLookNote =>
      'Ein neuer Look. Am Flugverhalten ändert er nichts.';

  @override
  String garageBalanceGear(int coins, int left) {
    return 'Du hast $coins 💰 · danach bleiben $left 💰. Du kannst jederzeit zu jeder eigenen Ausrüstung zurückwechseln.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return 'Du hast $coins 💰 · danach bleiben $left 💰. Looks jederzeit wechselbar.';
  }

  @override
  String get garageTry => 'Testen';

  @override
  String get garageOnTrial => 'TEST · NÄCHSTES LEVEL';

  @override
  String garageOwnItFor(int cost) {
    return 'für $cost 💰 behalten';
  }

  @override
  String get garageFitted => 'MONTIERT';

  @override
  String get garageEquipped => 'AKTIV';

  @override
  String get garageFit => 'MONTIEREN';

  @override
  String get garageUse => 'NUTZEN';

  @override
  String get garageOwned => 'im Besitz';

  @override
  String garageFreeXpToGo(int xp) {
    return 'gratis · noch $xp XP';
  }

  @override
  String garageNeedMore(int coins) {
    return 'fehlen $coins';
  }

  @override
  String get garageRibbonNew => 'NEU';

  @override
  String get garageRibbonAffordable => 'BEZAHLBAR';

  @override
  String get garageRibbonNotFitted => 'NICHT MONTIERT';

  @override
  String get shipsTraitCannon => 'Kanone';

  @override
  String get shipsTraitHoverAssist => 'Schwebehilfe';

  @override
  String get shipsTraitAutoLevels => 'Richtet sich auf';

  @override
  String get shipsTraitLongWinch => 'Lange Winde';

  @override
  String get shipsTraitCompactHull => 'Kompakter Rumpf';

  @override
  String get shipsTraitAllRounder => 'Allrounder';

  @override
  String get shipsMissionShip => 'Missionsschiff';

  @override
  String get shipsMissionShipBlurb =>
      'Jede Mission fliegt das Schiff, für das sie gebaut ist.';

  @override
  String get shipsDefault => 'STANDARD';

  @override
  String get shipsFly => 'FLIEGEN';

  @override
  String get shipsTypeRated => 'berechtigt';

  @override
  String get shipsStock => 'Serie';

  @override
  String shipsOrEarn(String world) {
    return 'oder verdienen: $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Fliegt $count von $total Missionen',
      one: 'Fliegt $count von 1 Mission',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return 'Hol dir die $ship';
  }

  @override
  String get shipsNotNow => 'Nicht jetzt';

  @override
  String shipsFreeRating(String world) {
    return 'Gratis: Flieg seine Musterberechtigung, die erste Mission von $world. Oder spring jetzt vor und flieg es auf jeder Mission, wo es passt.';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'Dir fehlen $coins 💰';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · alle Schiffe · $price';
  }

  @override
  String get statsLift => 'HUB';

  @override
  String get statsTurn => 'DREHEN';

  @override
  String get statsRange => 'WEITE';

  @override
  String get statsSteady => 'RUHE';

  @override
  String get statsSmall => 'KOMPAKT';

  @override
  String get statsReach => 'RADIUS';

  @override
  String get statsGive => 'DEHNUNG';

  @override
  String get statsFuel => 'SPRIT';

  @override
  String get statsPower => 'KRAFT';

  @override
  String get statsMining => 'ABBAU';

  @override
  String get statsAim => 'ZIELEN';

  @override
  String get armoryIntro =>
      'Auf manchen Levels tauchen Versorgungskisten auf: Ihre Munition ist gratis und 3★ bleiben möglich. Munition, die du von hier mitnimmst, wirkt auf jedem Level (nicht im Tageseinsatz), begrenzt den Flug aber auf 2★.';

  @override
  String get armoryNone => 'keine';

  @override
  String get armoryAmmoPacks => 'MUNITIONSPAKETE';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'MISSION ERFÜLLT';

  @override
  String get resultChallengeComplete => 'EINSATZ ERFÜLLT';

  @override
  String resultDelivered(String mission) {
    return '„$mission“ geliefert.';
  }

  @override
  String resultFuelChip(int percent) {
    return '$percent% SPRIT';
  }

  @override
  String get resultBadgeFlawless => 'MAKELLOS';

  @override
  String resultBadgeNewBest(String seconds) {
    return 'NEUE BESTZEIT −$seconds s';
  }

  @override
  String get resultBadgeBestFuel => 'BESTER VERBRAUCH';

  @override
  String get resultNoteContinued => 'Flug fortgesetzt · max. 2★';

  @override
  String get resultNoteCarriedWeapons =>
      'Mitgebrachte Waffen genutzt · max. 2★ (Kistenfunde sind gratis)';

  @override
  String resultNoteTrial(String item, int cost) {
    return 'Gefällt dir $item? Behalte es in der Garage für $cost 💰';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Neu in der Garage: $item ($cost 💰) und $more weitere',
      zero: 'Neu in der Garage: $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ braucht $need% Treibstoff übrig (du hattest $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ braucht eine Zeit unter $seconds s';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ braucht $need% Treibstoff übrig (du hattest $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return 'Heutige Rangliste · $tier-Piloten';
  }

  @override
  String get resultDoubleCoins => 'Doppelte Münzen';

  @override
  String get resultWatchAd => 'Werbung ansehen';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · Expeditionen, keine Werbung · $price';
  }

  @override
  String get resultShare => 'Teilen';

  @override
  String get resultDone => 'Fertig';

  @override
  String get resultReplay => 'Nochmal';

  @override
  String get resultNextMission => 'Nächste Mission';

  @override
  String get rewardPilotXp => 'Piloten-XP';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return 'Erfolge ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Boni',
      one: '1 weiterer Bonus',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => 'RUMPFBRUCH';

  @override
  String get crashContinue => 'Weiter';

  @override
  String get crashContinueNote => 'Werbung · ab kurz vor dem Absturz · max. 2★';

  @override
  String get crashChargeNote => 'Werbung · spreng dir den Weg frei · max. 2★';

  @override
  String get crashRestart => 'Neustart';

  @override
  String get crashTryAgain => 'Nochmal';

  @override
  String get crashTryAgainNote => 'ab kurz vor dem Absturz';

  @override
  String crashResumePad(int pad) {
    return 'Weiter · Feld $pad';
  }

  @override
  String get crashMaxTwoStars => 'max. 2★';

  @override
  String get crashRetry => 'Nochmal';

  @override
  String get rankUpPromoted => 'BEFÖRDERT';

  @override
  String rankUpPromotionBonus(int coins) {
    return 'Beförderungsbonus +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return 'Nächster: $rank bei $xp XP';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return 'Nächster: $rank bei $xp XP · $items';
  }

  @override
  String get rankUpFreeGear =>
      'Gratis · neue Schleppausrüstung in deiner Garage';

  @override
  String get rankUpFreeLook => 'Gratis · in deiner Garage';

  @override
  String get rankUpFitted => 'MONTIERT';

  @override
  String get rankUpEquipped => 'AKTIV';

  @override
  String get rankUpFitNow => 'Jetzt montieren';

  @override
  String get rankUpUseNow => 'Jetzt nutzen';

  @override
  String get rankUpContinue => 'Weiter';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonOk => 'OK';

  @override
  String get commonHangar => 'Hangar';

  @override
  String get commonPause => 'Pause';

  @override
  String get commonSettings => 'Einstellungen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsLanguageBlurb =>
      'Menüs, Steuerung und Hinweise. Die Story bleibt auf Englisch.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return 'Wie das Handy: $language';
  }

  @override
  String get hudCountdownGo => 'LOS';

  @override
  String hudReactorCritical(String time) {
    return 'REAKTOR KRITISCH – RAUS  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return 'TÜRME OFFLINE  ${seconds}s';
  }

  @override
  String get hudFuel => 'SPRIT';

  @override
  String get hudLowFuel => 'SPRIT KNAPP';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return 'halte ≥$fuel% Sprit · noch ${seconds}s';
  }

  @override
  String hudTargetTwo(int fuel) {
    return 'halte ≥$fuel% Sprit';
  }

  @override
  String get hudTargetOne => 'liefere die Fracht';

  @override
  String get hudThrust => 'SCHUB';

  @override
  String get hudFire => 'FEUER';

  @override
  String get hudTow => 'SEIL';

  @override
  String get hudDrop => 'LÖSEN';

  @override
  String get hudSalvageSpinning => 'BERGEGUT  ? ? ?';

  @override
  String get hudSalvageOpening => 'ÖFFNET…';

  @override
  String get hudSalvageBoon => 'SEGEN';

  @override
  String get hudSalvageCurse => 'FLUCH';

  @override
  String get hudSalvageBoonInstant => 'SEGEN · SOFORT';

  @override
  String hudLeg(int leg, int count) {
    return 'Etappe $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'Tageseinsatz · $modifier';
  }

  @override
  String get markerTurret => 'TURM';

  @override
  String get markerFuel => '+SPRIT';

  @override
  String get markerHook => 'HAKEN';

  @override
  String get markerLower => 'SENKEN ▼';

  @override
  String get markerPod => 'KAPSEL';

  @override
  String get markerPad => 'FELD';

  @override
  String get markerNoseUp => 'NASE HOCH';

  @override
  String get markerLandBoth => 'BEIDE LANDEN';

  @override
  String get coachSteer => 'STEUERN';

  @override
  String get coachThrustDetail => 'Halten, um zu zünden';

  @override
  String get coachSteerDesktop => 'Schiff drehen';

  @override
  String get coachSteerTilt => 'Neig das Handy wie ein Lenkrad zum Drehen';

  @override
  String get coachSteerPoint => 'Zieh dorthin, wohin die Nase zeigen soll';

  @override
  String get coachSteerDrag => 'Nach links oder rechts ziehen zum Drehen';

  @override
  String get coachFireDesktop => 'Türme ausschalten';

  @override
  String get coachFireTouch => 'Tippen, um Türme auszuschalten';

  @override
  String coachFireCost(String percent) {
    return '$percent Sprit / Schuss';
  }

  @override
  String get coachCrateDesktop => 'Geladen. Feuern mit';

  @override
  String coachCrateTouch(String label) {
    return 'Geladen. Tipp $label zum Feuern';
  }

  @override
  String get drillHoldLabel => 'HALTEN';

  @override
  String get drillHoldTower =>
      'Steig in den Ring und halt sie dort. Schub dosieren: kurze Stöße, kein langer Brenner.';

  @override
  String get drillReachLabel => 'HINFLIEGEN';

  @override
  String get drillReachTower =>
      'Neig dich ein wenig zum Ring, nicht viel. Kleine Neigung, kleiner Schub. Gerade richten zum Stoppen.';

  @override
  String get drillLandLabel => 'AUFSETZEN';

  @override
  String get drillLandTower =>
      'Jetzt setz sie im Ring ab. Nase hoch, Schub weg, sanft aufsetzen lassen.';

  @override
  String get tipNoseDown =>
      'Die Nase zeigte nach unten, das Triebwerk schob dich in den Fels. Nase max. eine Vierteldrehung von oben.';

  @override
  String get tipHardLanding =>
      'Zu schnell runtergekommen. Kurze Schubstöße bremsen den Fall vor dem Boden.';

  @override
  String get tipWallHit =>
      'Zu schnell in den Fels. Sanfte Berührungen streifen nur, also nah an Wänden langsam.';

  @override
  String get tipMachinery =>
      'Bewegliche Maschinen brechen den Rumpf bei jeder Berührung. Warte auf die Lücke.';

  @override
  String get tipShot =>
      'Eine Turmgranate hat dich erwischt. Schieß zuerst oder bleib aus seiner Schusslinie.';

  @override
  String get tipMeltdown =>
      'Der Reaktor ist hochgegangen. Nach einem Reaktorabschuss sofort zum Landefeld.';

  @override
  String get commsRouteArmed =>
      'Route ist auf dem Schirm. Halt an jedem roten ⊕, feuer entlang der Striche. Rote Punkte: unter Beschuss.';

  @override
  String get commsStarRules =>
      'Sterne: ★ liefern, ★★ Sprit sparen, ★★★ mehr sparen und schneller sein. Dein Ziel steht unter dem Tank.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return 'Du fliegst die $ship. $blurb';
  }

  @override
  String get commsCanister =>
      'Treibstoffkanister markiert. Flieg durch, um den Tank aufzufüllen.';

  @override
  String commsCameraTipTouch(String mode) {
    return 'Kamera: $mode. Zum Zoomen zwei Finger ziehen; mehr unter Pause → Einstellungen → Kamera.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'Kamera: $mode. Zum Zoomen scrollen; mehr unter Pause → Einstellungen → Kamera.';
  }

  @override
  String get commsDrillsSkipped =>
      'Reicht fürs Erste. Hol dir die Kapsel: tief drüber schweben.';

  @override
  String get commsDrillsDone =>
      'Sauber geflogen. Jetzt die Kapsel: tief drüber schweben, der Haken greift sie.';

  @override
  String get commsNoseDown =>
      'Nase runter! Das Triebwerk schiebt, wohin die Nase zeigt. Erst nach oben drehen, dann Schub.';

  @override
  String get commsTiltFlat =>
      'Halt das Handy hoch wie ein Lenkrad, um per Neigung zu steuern.';

  @override
  String get commsScrapeHint =>
      'Schilde halten sanfte Berührungen aus. Schnell in den Fels, und du bist Schrott.';

  @override
  String get commsTowTipDesktop =>
      'Die Leine gehört dir: E löst die Kapsel, Z und X holen sie ein und lassen sie ab.';

  @override
  String get commsTowTipTouch =>
      'Die Leine gehört dir: Tipp SEIL zum Lösen, zieh daran zum Einholen und Ablassen.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'Kapsel $pod geliefert. Tanks voll, dieses Feld speichert deinen Stand. Etappe $leg/$count: Kapsel markiert.';
  }

  @override
  String get commsLeakPatched => 'Leck geflickt. Gut.';

  @override
  String get commsBeeGone => 'Biene ist weg. Gut geschüttelt.';

  @override
  String get commsCompactorEnding =>
      'Der Kompaktor lässt nach. Du wächst zurück, sobald Platz ist.';

  @override
  String get commsOvershieldUsed =>
      'Der Überschild hat das abgefangen. Jetzt ist er weg.';

  @override
  String get shipsFitTooBig => 'Zu breit für diese Tunnel';

  @override
  String get shipsFitLowLift => 'Zu wenig Hub hier';

  @override
  String get shipsFitLowFuel => 'Tank zu klein für diesen Flug';

  @override
  String get shipsFitNeedsCannon => 'Braucht eine Kanone gegen die Türme';

  @override
  String get shipsFitParOnly => 'Musterberechtigung: nur mit dem Musterschiff';

  @override
  String get xpDailyChallenge => 'Tageseinsatz';

  @override
  String xpStreak(int days) {
    return 'Serie ×$days';
  }

  @override
  String get xpFirstDelivery => 'Erste Lieferung';

  @override
  String xpNewStars(int count) {
    return 'Neue Sterne ×$count';
  }

  @override
  String get xpRepeatDelivery => 'Wiederholte Lieferung';

  @override
  String get xpPersonalBest => 'Persönliche Bestzeit';

  @override
  String get xpCleanFlight => 'Sauberer Flug';

  @override
  String get xpReplayLimit => 'Tageslimit für Wiederholungs-XP erreicht';

  @override
  String get xpReactorEscape => 'Reaktorflucht';

  @override
  String xpGrit(String curse) {
    return 'Biss: $curse';
  }

  @override
  String xpAchievement(String title) {
    return 'Erfolg: $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · gratis ab $rank';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · noch $coins 💰';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return 'Biss ×$mul: $curse';
  }

  @override
  String get toastAceKicker => 'LACKIERUNG VERDIENT · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return 'Platz $rank im heutigen $tier-Board  ·  in der Garage';
  }

  @override
  String get garageEarnedOnly => 'Verdient';

  @override
  String get reminderChannelName => 'Einsatz-Erinnerungen';

  @override
  String get reminderChannelDesc =>
      'Tageseinsatz, Serien und der nächste Hilfsflug';

  @override
  String reminderStreakTitle(int days) {
    return '$days Tage in Serie';
  }

  @override
  String get reminderStreakBodyA =>
      'Der heutige Tageseinsatz hält sie am Leben. Ein Flug.';

  @override
  String reminderStreakBodyB(int next) {
    return 'Ein Tageseinsatz heute, und die Serie steht bei $next.';
  }

  @override
  String get reminderStalledRoute =>
      'Der Flug wartet noch auf dich, Pilot. Die Routenführung steht bereit.';

  @override
  String get reminderStalledRetry =>
      'Der Flug wartet noch auf dich, Pilot. Der Tank ist voll für den nächsten Versuch.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sterne',
      one: '1 Stern',
    );
    return 'Noch $_temp0 bis $place';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'Flieg eine geschaffte Mission mit weniger Treibstoff, und $place öffnet sich.';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'Ein besseres Ergebnis in einer geschafften Mission, und $place ist offen.';
  }

  @override
  String get reminderGearTitle => 'Hangar-Notiz';

  @override
  String reminderGearBodyA(String gear) {
    return 'Deine Münzen reichen für: $gear. Die Garage hält es für dich bereit.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear ist in Reichweite. Die Garage hält es für dich bereit.';
  }

  @override
  String get reminderContractsTitle => 'Hilfsgesuche';

  @override
  String get reminderContractsBodyA =>
      'Drei neue Gesuche am Brett. Bonus-XP für alle drei.';

  @override
  String get reminderContractsBodyB =>
      'Neue Hilfsgesuche sind da. Erledige alle drei für einen Bonus.';

  @override
  String get reminderDailyTitle => 'Tageseinsatz';

  @override
  String get reminderDailyBodyA =>
      'Ein neuer Hilfsflug steht an. Ein Flug, nur heute.';

  @override
  String get reminderDailyBodyB =>
      'Der Tageseinsatz steht: ein Flug, ein Kniff, nur heute.';

  @override
  String reminderExpeditionBody(String brief) {
    return 'Expedition: $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place hält deinen nächsten Flug bereit: $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'Die Narrows brauchen noch Piloten. In $place wartet: $cargo.';
  }

  @override
  String get storySkip => 'Überspringen';

  @override
  String get storyNext => 'Weiter';

  @override
  String get storyContinue => 'Weiter';

  @override
  String storyChapter(int n) {
    return 'Kapitel $n';
  }

  @override
  String storyChapterComplete(int n) {
    return 'Kapitel $n abgeschlossen';
  }

  @override
  String get storyActTwo => 'Akt II';

  @override
  String get storyActTwoComplete => 'Akt II abgeschlossen';

  @override
  String get storyOperationLifeline => 'Operation Lifeline';

  @override
  String get dailyStandardRun => 'Standardflug';

  @override
  String get dailyStandardRunDesc => 'Normale Physik.';

  @override
  String get dailyLowGravity => 'Niedrige Schwerkraft';

  @override
  String get dailyLowGravityDesc => 'Halbe Schwerkraft – schwebenderer Flug.';

  @override
  String get dailyHeavyHaul => 'Schwerlast';

  @override
  String get dailyHeavyHaulDesc => 'Mehr Schwerkraft – trägere Steuerung.';

  @override
  String get dailyFuelCrisis => 'Treibstoffkrise';

  @override
  String get dailyFuelCrisisDesc => 'Doppelter Treibstoffverbrauch.';

  @override
  String get dailyFuelRich => 'Volle Tanks';

  @override
  String get dailyFuelRichDesc => 'Halber Treibstoffverbrauch.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return 'Heute fliegst du: $ship.';
  }

  @override
  String get dailySalvageChaos => 'Bergegut-Chaos';

  @override
  String get dailySalvageChaosDesc =>
      'Drei Rätselbehälter. Segen oder Fluch: 50/50.';

  @override
  String get shipBlurbKestrel => 'Standard-Frachter. Ausgewogen und gutmütig.';

  @override
  String get shipBlurbHopper => 'Leichter Späher. Wendig, kleiner Tank.';

  @override
  String get shipBlurbMule => 'Schwerlaster. Viel Schub und Tank, dreht träge.';

  @override
  String get shipBlurbSkate =>
      'Stabilisiert. Richtet sich auf, wenn du loslässt.';

  @override
  String get shipBlurbVector =>
      'Fly-by-Wire. Hebt beim Schub die Schwerkraft auf.';

  @override
  String get shipBlurbTalon =>
      'Bewaffneter Geleitschutz. Bugkanone, Schüsse kosten Sprit.';

  @override
  String get gearBlurbRopeCable => 'Starr und berechenbar. Der Maßstab.';

  @override
  String get gearBlurbRopeChain =>
      'Schwere Glieder dämpfen das Pendeln, machen die Last aber schwerer.';

  @override
  String get gearBlurbRopeBraided =>
      'Greift etwas weiter und gibt bei harten Stopps nach; pendelt weiter aus.';

  @override
  String get gearBlurbRopeEnergy =>
      'Greift die Kapsel im Schweben. Federnd: prallt bei Stopps nach.';

  @override
  String get gearBlurbRopeNeon =>
      'Sehr elastisch: schluckt Stöße, schleudert die Kapsel. Ungenau.';

  @override
  String get gearBlurbRopeTractor =>
      'Erfasst aus der Ferne, ohne Leine. Kostet Sprit; Fels unterbricht den Strahl.';

  @override
  String get gearBlurbKitNone => 'Das Schiff ab Werk.';

  @override
  String get gearBlurbKitGyro =>
      'Richtet das Schiff auf, wenn du loslässt. 6% mehr Sprit.';

  @override
  String get gearBlurbKitVerniers => 'Dreht 25% schneller. Tank 10% kleiner.';

  @override
  String get gearBlurbKitDampers =>
      'Driften verebbt: leichtes Stoppen und Schweben. Langsamer, 8% mehr Sprit.';

  @override
  String get weaponBlurbCannon =>
      'Die Bugkanone der Talon. Jeder Schuss kostet Sprit; sie schaltet Türme aus und holt ihre Granaten herunter, prallt aber an Fels und Maschinen ab.';

  @override
  String get weaponBlurbDemoCharge =>
      'Eine Druckwelle rund ums Schiff: zerlegt jedes Hindernis und jeden Turm in Reichweite, fegt Beschuss weg und sprengt ein Loch in den Fels. Dein Rumpf ist geschützt; die Kapsel wird weggestoßen.';

  @override
  String get weaponBlurbGravityBomb =>
      'Aus dem Bauch ausgeklinkt, fällt sie frei: Sie folgt der örtlichen Schwerkraft (Wind und Schwerkraftbrunnen lenken sie ab) und platzt bei Kontakt.';

  @override
  String get weaponBlurbMiningLaser =>
      'Halten zum Schneiden. Ein kurzer Strahl aus der Nase, der sich durch Fels frisst, Maschinen zerschneidet und kreuzende Granaten verbrennt. Munition sind Sekunden Strahl.';

  @override
  String get weaponBlurbSeeker =>
      'Erfasst den nächsten sichtbaren Turm, Reaktor oder ein Hindernis und steuert selbst dorthin.';

  @override
  String get weaponBlurbFlak =>
      'Fünf Kugeln im Fächer. Macht kurzen Prozess mit Pendeln und Haftgeschützen, nutzlos gegen Fels.';

  @override
  String get salvageQuipOvershield =>
      'Überschild aktiv. Er steckt einen Treffer für dich ein.';

  @override
  String get salvageBlurbOvershield =>
      'Der nächste Crash oder Treffer in 10 s prallt einfach ab.';

  @override
  String get salvageQuipTopOff => 'Da war Reservesprit drin. Tank aufgefüllt.';

  @override
  String get salvageBlurbTopOff => 'Ein Drittel Tank, sofort.';

  @override
  String get salvageQuipAfterburner =>
      'Nachbrenner-Kit. Mehr Schub, gleicher Verbrauch.';

  @override
  String get salvageBlurbAfterburner =>
      '40% mehr Schub für 8 s, ohne Mehrverbrauch.';

  @override
  String get salvageQuipFuelSaver =>
      'Spritsparer an. Gib Schub, so viel du willst.';

  @override
  String get salvageBlurbFuelSaver =>
      'Das Triebwerk verbraucht 10 s lang nichts.';

  @override
  String get salvageQuipStealth => 'Tarnfeld. Die Geschütze sehen dich nicht.';

  @override
  String get salvageBlurbStealth =>
      'Türme können dich 8 s lang nicht erfassen.';

  @override
  String get salvageQuipCompactor =>
      'Kompaktor! Du bist im Taschenformat. Quetsch dich durch, solange es hält.';

  @override
  String get salvageBlurbCompactor =>
      'Das Schiff schrumpft 15 s lang auf 70%. Es wächst zurück, sobald Platz ist.';

  @override
  String get salvageQuipChrono =>
      'Chronofeld. Alles wird langsamer. Lass dir Zeit.';

  @override
  String get salvageBlurbChrono => 'Die Höhle läuft 6 s lang mit 60% Tempo.';

  @override
  String get salvageQuipAntiGrav => 'Antigrav-Blase. Leicht wie eine Feder.';

  @override
  String get salvageBlurbAntiGrav =>
      'Halbe Schwerkraft auf Schiff und Kapsel für 10 s.';

  @override
  String salvageQuipLucky(int coins) {
    return 'Wertsachen! Bring sie heim: +$coins Münzen bei Lieferung.';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins Münzen, ausgezahlt bei Lieferung.';
  }

  @override
  String get salvageQuipAmmoCache =>
      'Munition da drin. Schau auf deinen FEUER-Knopf.';

  @override
  String get salvageBlurbAmmoCache =>
      'Munition für eine zufällige Waffe, nur für diesen Flug.';

  @override
  String get salvageQuipSwarmSting =>
      'Das war ein Nest. Du schwillst an. Dreh dich, um sie abzuschütteln!';

  @override
  String get salvageBlurbSwarmSting =>
      'Eine Biene sticht den Rumpf: Er schwillt 10 s lang an. Drehen schüttelt sie ab.';

  @override
  String get salvageQuipFuelLeak =>
      'Sprengfalle! Du verlierst Sprit. Setz auf, um das Leck zu flicken.';

  @override
  String get salvageBlurbFuelLeak =>
      'Doppelter Spritverbrauch für 8 s. Ein Aufsetzen flickt das Leck.';

  @override
  String get salvageQuipSporeTrip =>
      'Das waren Sporen. Gleich wird alles… wackelig. Trau deinen Anzeigen.';

  @override
  String get salvageBlurbSporeTrip =>
      'Fremde Sporen: Die Höhle wabert und flimmert 8 s lang.';

  @override
  String get salvageQuipCrossedWires =>
      'Kurzschluss! Links ist rechts und rechts ist links. Ganz ruhig.';

  @override
  String get salvageBlurbCrossedWires =>
      'Die Lenkung ist 5 s lang vertauscht (nie nahe am Landefeld).';

  @override
  String get salvageQuipSputter => 'Dreckiger Sprit. Das Triebwerk hustet.';

  @override
  String get salvageBlurbSputter =>
      'Das Triebwerk setzt 6 s lang jede Sekunde kurz aus.';

  @override
  String get salvageQuipBlackout =>
      'Licht aus! Nur noch der Scheinwerfer. Nutz die Minikarte.';

  @override
  String get salvageBlurbBlackout =>
      '8 s lang leuchtet nur der Scheinwerfer die Höhle aus.';

  @override
  String get salvageQuipHiccups =>
      'Der Kreisel hat Schluckauf. Festhalten… hicks!';

  @override
  String get salvageBlurbHiccups =>
      'Der Kreisel wirft 6 s lang die Nase herum.';

  @override
  String get salvageQuipHeavyHeart =>
      'Da ist was in die Kapsel gekrochen. Sie ist jetzt schwerer.';

  @override
  String get salvageBlurbHeavyHeart =>
      'Die geschleppte Kapsel wiegt 10 s lang 40% mehr.';

  @override
  String get salvageQuipFlareBeacon =>
      'Eine Leuchtfackel klebt am Rumpf. Jedes Geschütz weiß, wo du bist!';

  @override
  String get salvageBlurbFlareBeacon =>
      'Türme laden 6 s lang 50% schneller nach.';

  @override
  String get seasonBlurbMidwinterAirlift =>
      'Mehr Rätselbehälter, mehr Segen, Glücksfunde zahlen doppelt.';

  @override
  String get seasonLineMidwinterAirlift =>
      'Midwinter Airlift läuft. Mehr Rätselbehälter da draußen, und Glücksfunde zahlen doppelt.';

  @override
  String get seasonBlurbRelicStorm =>
      'Relikte spielen verrückt: mehr Behälter, mehr Flüche, doppelter Biss-Lohn.';

  @override
  String get seasonLineRelicStorm =>
      'Die Höhlen brummen heftig. Die Relikte wachen falsch auf. Bring einen Fluch heim: Biss zahlt doppelt.';

  @override
  String get achDescFirstHaul => 'Schließe deine erste Mission ab.';

  @override
  String get achDescFuelMiser =>
      'Schließe eine Mission mit mindestens 85% Sprit im Tank ab.';

  @override
  String get achDescSpeedHauler =>
      'Schließe eine Mission in unter 30 Sekunden ab.';

  @override
  String get achDescNoScratch => 'Schaff 5 Missionen in Folge ohne Neustart.';

  @override
  String get achDescPerfectPilot => 'Hol 3 Sterne in jeder Mission.';

  @override
  String get achDescLevel10 => 'Erreiche Mission 10.';

  @override
  String get achDescLevel20 => 'Schließe jede Mission ab.';

  @override
  String get achDescDailyPilot => 'Schaff einen Tageseinsatz.';

  @override
  String get achDescCargoSwinger =>
      'Häng die Fracht an und schwing sie vor der Landung um 360°.';

  @override
  String get achDescRankCommercial =>
      'Erwirb deine Lizenz als Commercial Pilot.';

  @override
  String get achDescRankCaptain => 'Werde Captain.';

  @override
  String get achDescRankChief => 'Erreiche die Spitze der Pilotenkarriere.';

  @override
  String get achDescFullManifest => 'Erledige alle Hilfsgesuche eines Tages.';

  @override
  String get achDescWeekOnDuty => 'Schaff den Tageseinsatz 7 Tage in Folge.';

  @override
  String get achDescCenturyHauler => 'Liefere 100 Frachten.';

  @override
  String get achDescFleetQualified =>
      'Besitze eine Musterberechtigung für jedes Schiff.';

  @override
  String get achDescOffType =>
      'Hol 3 Sterne in einer Mission mit einem fremden Schiff.';

  @override
  String get achDescStormRider => 'Hol 3 Sterne in einer Mission mit Wind.';

  @override
  String get achDescOrbitalMechanic =>
      'Hol 3 Sterne in einer Mission mit Schwerkraftbrunnen.';

  @override
  String get achDescHeavyLifter => 'Liefere Fracht bei 1,5 g oder mehr.';

  @override
  String get achDescTestPilot => 'Schaff einen Tageseinsatz mit Test Flight.';

  @override
  String get achDescWeaponsHot => 'Zerstöre deinen ersten Verteidigungsturm.';

  @override
  String get achDescMeltdownEscape =>
      'Zerstöre einen Reaktorkern und liefere, bevor er hochgeht.';

  @override
  String get achDescHoldFire =>
      'Liefere in einer verteidigten Mission mit bewaffnetem Schiff, ohne einen Schuss abzugeben.';

  @override
  String get achDescHotRefuel => 'Sammle im Flug 10 Treibstoffkanister.';

  @override
  String get achDescOpenedTheBox => 'Öffne deinen ersten Rätselbehälter.';

  @override
  String get achDescGambler => 'Öffne 50 Rätselbehälter.';

  @override
  String get achDescGhostProtocol =>
      'Flieg unter einem Stealth Field durch das Visier eines Turms.';

  @override
  String get achDescBeeLieveIt =>
      'Liefere, solange du vom Swarm Sting noch geschwollen bist.';

  @override
  String get achDescBadTrip => 'Liefere während eines Spore Trip.';

  @override
  String get achDescShakeItOff =>
      'Schüttel die Biene eines Swarm Sting ab, bevor er nachlässt.';

  @override
  String get achDescClover => 'Öffne drei Segen in Folge.';

  @override
  String get achDescSalvageCollector =>
      'Finde jeden Bergegut-Effekt (siehe Pilotenlogbuch).';

  @override
  String get achDescFlawlessWorld =>
      'Flieg alle Missionen einer Welt makellos: 3 Sterne und kein einziger Kratzer.';

  @override
  String get rankPerkStudent => 'Willkommen an Bord';

  @override
  String get rankPerkPrivate => 'Silberne Schwingen';

  @override
  String get rankPerkCommercial => '+5% Münzen · Hilfsgesuche';

  @override
  String get rankPerkSecondOfficer => 'Schleppausrüstung Long Line';

  @override
  String get rankPerkFirstOfficer => '+10% Münzen · Lackierung Carbon';

  @override
  String get rankPerkSeniorFirstOfficer => 'Flamme Afterburner';

  @override
  String get rankPerkCaptain => '+15% Münzen · Lackierung Captain\'s Gold Trim';

  @override
  String get rankPerkSeniorCaptain => 'Kommandostern';

  @override
  String get rankPerkTrainingCaptain => 'Ausbilder-Lorbeeren';

  @override
  String get rankPerkChiefPilot => '+20% Münzen · Flamme Aurora';

  @override
  String get looksEarnHowDispatchAce =>
      'Werde Top 10 auf einer Tageseinsatz-Bestenliste';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item kann man nicht kaufen. So verdienst du es: $how.';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · $fuel% Sprit übrig';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return 'Heutiger Narrow-Haul-Tageseinsatz ($tier-Piloten): geliefert in $result.$extra Schaffst du das besser? $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Geliefert durch „$mission“ ($world) in Narrow Haul: $result.$extra $url';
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
    return 'Fracht: $cargo, durch „$mission“ ($world) in Narrow Haul: $result.$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return 'Tageseinsatz · $tier-Piloten';
  }

  @override
  String get shareCardTime => 'ZEIT';

  @override
  String get shareCardFuelLeft => 'SPRIT ÜBRIG';

  @override
  String get shareCardTagline => 'Schaffst du das besser?';

  @override
  String get shareCardStart => 'START';
}
