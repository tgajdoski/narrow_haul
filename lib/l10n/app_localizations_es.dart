// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get settingsTitle => 'AJUSTES';

  @override
  String get settingsCockpit => 'Cabina';

  @override
  String get settingsAccountInfo => 'Cuenta e info';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => 'Efectos de sonido';

  @override
  String get settingsMusic => 'Música';

  @override
  String get settingsVibration => 'Vibración';

  @override
  String get settingsVibrationBlurb =>
      'Choque, aterrizaje y enganche del cable';

  @override
  String get settingsReminders => 'Recordatorios';

  @override
  String get settingsRemindersBlurb =>
      'Despacho diario y la próxima misión, como mucho una vez al día';

  @override
  String get settingsRemindersBlocked =>
      'Las notificaciones de Narrow Haul están desactivadas. Actívalas en los ajustes del teléfono.';

  @override
  String get settingsLeftHanded => 'Controles para zurdos';

  @override
  String get settingsLeftHandedBlurb =>
      'Impulso a la izquierda, dirección a la derecha';

  @override
  String get settingsMinimap => 'Minimapa';

  @override
  String get settingsSteerWith => 'Dirigir con';

  @override
  String get settingsSteerTilt => 'Inclinación';

  @override
  String get settingsSteerTiltBlurb =>
      'Inclina el teléfono como un volante, sin stick en pantalla';

  @override
  String get settingsJoystick => 'Joystick';

  @override
  String get settingsSteerJoystickBlurb => 'El stick en pantalla';

  @override
  String get settingsSteerClassic => 'Clásico';

  @override
  String get settingsSteerClassicBlurb =>
      'Una velocidad, stick a tope = giro de la nave';

  @override
  String get settingsSteerTwoSpeed => 'Dos velocidades';

  @override
  String get settingsSteerTwoSpeedBlurb =>
      'Preciso dentro, rápido pasada la marca dorada';

  @override
  String get settingsSteerSmooth => 'Suave';

  @override
  String get settingsSteerSmoothBlurb =>
      'Dos velocidades con inercia, entra y sale suave';

  @override
  String get settingsSteerAgile => 'Ágil';

  @override
  String get settingsSteerAgileBlurb =>
      'Rápido en todo: medio stick = giro de la nave';

  @override
  String get settingsSteerPoint => 'Apuntar';

  @override
  String get settingsSteerPointBlurb =>
      'La nariz gira hacia donde apuntas el stick';

  @override
  String get settingsTiltMode => 'Modo de inclinación';

  @override
  String get settingsTiltAngle => 'Ángulo';

  @override
  String get settingsTiltAngleBlurb =>
      'La nariz sigue la inclinación del teléfono';

  @override
  String get settingsTiltSpeed => 'Velocidad';

  @override
  String get settingsTiltSpeedBlurb => 'Inclina para girar, como el stick';

  @override
  String get settingsTiltSensitivity => 'Sensibilidad de inclinación';

  @override
  String get settingsTiltLow => 'Baja';

  @override
  String get settingsTiltLowBlurb => 'Inclina más para girar';

  @override
  String get settingsTiltNormal => 'Normal';

  @override
  String get settingsTiltNormalBlurb => 'Una inclinación leve gira la nariz';

  @override
  String get settingsTiltHigh => 'Alta';

  @override
  String get settingsTiltHighBlurb => 'La mínima inclinación la gira';

  @override
  String get settingsCamera => 'Cámara';

  @override
  String get settingsCameraDynamic => 'Dinámica';

  @override
  String get settingsCameraDynamicBlurb =>
      'Se aleja a alta velocidad, se acerca al soltar';

  @override
  String get settingsCameraLookAhead => 'Anticipada';

  @override
  String get settingsCameraLookAheadBlurb =>
      'Se adelanta a tu vuelo, se abre al remolcar';

  @override
  String get settingsCameraCentred => 'Centrada';

  @override
  String get settingsCameraCentredBlurb => 'Fija en la nave, sin zoom';

  @override
  String get settingsCameraWide => 'Amplia';

  @override
  String get settingsCameraWideBlurb =>
      'Más cueva a la vista, nave más pequeña';

  @override
  String get settingsCameraClassic => 'Clásica';

  @override
  String get settingsCameraClassicBlurb =>
      'Vista quieta, solo se desplaza en el borde';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsZoomBlurb =>
      'Pellizca con dos dedos en vuelo (rueda del ratón o + / −)';

  @override
  String get settingsZoomBlurbReset =>
      'Toca para restablecer · pellizca con dos dedos en vuelo';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsSupport => 'Soporte';

  @override
  String get settingsFeedback => 'Enviar comentarios · ideas';

  @override
  String get settingsCredits => 'Créditos · Aprobado por';

  @override
  String get settingsLicenses => 'Licencias de código abierto';

  @override
  String get settingsResetProgress => 'Restablecer progreso';

  @override
  String get settingsResetTitle => '¿Restablecer progreso?';

  @override
  String get settingsResetButton => 'Restablecer';

  @override
  String get settingsResetBody =>
      'Esto borra tus estrellas, tiempos, rango, monedas, logros y objetos del Garaje. Las compras (sin anuncios, Supporter Livery), la librea Dispatch Ace y los ajustes se conservan. No se puede deshacer.';

  @override
  String settingsGamesAchievements(String platform) {
    return 'Logros de $platform';
  }

  @override
  String get settingsGamesAchievementsBlurb => 'Progreso guardado en la nube';

  @override
  String get settingsStarLeaderboard => 'Clasificación de estrellas';

  @override
  String settingsGamesSignIn(String platform) {
    return 'Iniciar sesión en $platform';
  }

  @override
  String get settingsGamesSignInBlurb =>
      'Guardado en la nube, logros, clasificación';

  @override
  String get pausePaused => 'PAUSA';

  @override
  String get pauseResume => 'Seguir';

  @override
  String get pauseRestart => 'Reiniciar';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb =>
      'Todas las expediciones y sin anuncios entre misiones. Para siempre.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (ya tienes el Full Game)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      'Todas las naves de ahora y las que vendrán. Cada una también se gana jugando.';

  @override
  String get storeAdsRemoved => 'Anuncios quitados';

  @override
  String get storeThanksSupporting => '¡Gracias por apoyar Narrow Haul!';

  @override
  String storeAdFreeUntil(String date) {
    return 'Sin anuncios hasta el $date';
  }

  @override
  String get storeThanksSupport => '¡Gracias por tu apoyo!';

  @override
  String get storeRestore => 'Restaurar compras';

  @override
  String get storeResetDev => 'Restablecer compras (dev)';

  @override
  String get storeResetDevBlurb =>
      'Olvidar las compras de prueba en este dispositivo';

  @override
  String get storePrivacyOptions => 'Opciones de privacidad';

  @override
  String get storePrivacyOptionsBlurb => 'Cambia tu consentimiento de anuncios';

  @override
  String get storePending =>
      'Compra pendiente: se desbloquea en cuanto la tienda la apruebe.';

  @override
  String get storeNeedsConnection =>
      'Las compras necesitan conexión a internet. Revísala y vuelve a intentarlo.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack entregado en tu arsenal: $items';
  }

  @override
  String get storeAmmoFallback => 'Munición';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass activo: todas las naves están en tu hangar. ¡Gracias!';

  @override
  String storeSupporterDelivered(int coins) {
    return '¡Gracias por tu apoyo! Todas las expediciones están abiertas, los anuncios se fueron, y la Supporter Livery y $coins 💰 son tuyos.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game desbloqueado: todas las expediciones abiertas y sin anuncios. ¡Gracias!';

  @override
  String get storeRestoreFailed =>
      'No se pudo conectar con la tienda. Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get storeRestoreNone => 'No hay compras que restaurar en esta cuenta.';

  @override
  String get storeRestored => 'Compras restauradas.';

  @override
  String get routeShowRoute => 'Ver ruta';

  @override
  String get routeWatchDemo => 'Ver una demo';

  @override
  String get routeGuidedCap => 'Un vuelo guiado consigue como máximo 2★';

  @override
  String get routeDemoFlight => 'VUELO DEMO';

  @override
  String get routeFlyItYourself => 'Vuélalo tú';

  @override
  String get routeTakeControls => 'Toma el control';

  @override
  String get routeGuide => 'Guía de ruta';

  @override
  String get routeGuideBlurb => 'Los vuelos guiados consiguen como máximo 2★';

  @override
  String get routeRaceMyBest => 'Contra mi récord';

  @override
  String get routeRaceBlurbNone => 'Tu mejor vuelo como fantasma dorado';

  @override
  String routeRaceBlurb(String time) {
    return 'Fantasma dorado · $time · no afecta a las estrellas';
  }

  @override
  String miscNoMailApp(String email) {
    return 'No hay app de correo. Escribe a $email';
  }

  @override
  String get miscCopy => 'Copiar';

  @override
  String get miscReminderTitle => 'Llamadas por radio';

  @override
  String get miscReminderNotNow => 'Ahora no';

  @override
  String get miscReminderYes => 'Sí, llámame';

  @override
  String get miscReminderBody =>
      '¿Quieres que OPS te llame cuando salga el despacho diario o te espere un envío de socorro? Como mucho una vez al día, nunca mientras vuelas. Puedes desactivarlo en Ajustes.';

  @override
  String get miscLicensesBack => 'Licencias';

  @override
  String get miscLoading => 'CARGANDO…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paquetes',
      one: '1 paquete',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. Hecho con software de código abierto. Gracias a todos los que lo crearon.';

  @override
  String get miscLicensesGame => 'JUEGO';

  @override
  String get miscAchievementUnlocked => 'LOGRO DESBLOQUEADO';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APROBADO POR';

  @override
  String get miscCopiedToClipboard => 'Copiado al portapapeles';

  @override
  String get menuTagline => 'REMOLQUE DE CARGA ESPACIAL';

  @override
  String get menuLaunch => 'Despegar';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'Diaria';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'DIARIA ✓';

  @override
  String get menuMissions => 'Misiones';

  @override
  String get menuGarage => 'Garaje';

  @override
  String get menuGarageSubtitle => 'Equipo · Arsenal';

  @override
  String menuGarageNotFitted(String item) {
    return '$item sin equipar';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count NUEVOS',
      one: '1 NUEVO',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => 'EQUIPAR';

  @override
  String get menuLogbook => 'Bitácora';

  @override
  String get menuAwards => 'Logros';

  @override
  String get menuSettingsSubtitle => 'Sonido · Controles';

  @override
  String get menuReliefRequests => 'Peticiones de socorro';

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
      'Todo hecho por hoy. Nuevos contratos mañana.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Entrega $count cargas en $world',
      one: 'Entrega 1 carga en $world',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aterriza $count veces con ≥ $fuel% de combustible',
      one: 'Aterriza con ≥ $fuel% de combustible',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entregas sin estrellarte',
      one: '1 entrega sin estrellarte',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => 'Supera uno de tus mejores tiempos';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gana $count estrellas nuevas',
      one: 'Gana 1 estrella nueva',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return 'Entrega en menos de ${seconds}s';
  }

  @override
  String get contractDailyChallenge => 'Completa el desafío diario de hoy';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Destruye $count torretas y entrega',
      one: 'Destruye 1 torreta y entrega',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abre un contenedor misterioso y entrega, $count veces',
      one: 'Abre un contenedor misterioso y entrega',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery => 'Entrega tras una maldición de reliquia';

  @override
  String contractXpLine(String task) {
    return 'Contrato: $task';
  }

  @override
  String get contractAllDoneXp => 'Todos los contratos hechos';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$stars★ para $world';
  }

  @override
  String goalStarsLeft(int stars) {
    return 'Quedan $stars★ por ganar';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $count vuelos impecables',
      one: 'Falta 1 vuelo impecable',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => 'Todas las misiones impecables';

  @override
  String get mapTitle => 'Misiones';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight: otra nave';

  @override
  String factsNewShip(String ship) {
    return '$ship · nave nueva';
  }

  @override
  String get factsZeroG => 'Gravedad cero';

  @override
  String factsHeavyGravity(String g) {
    return 'Gravedad $g g';
  }

  @override
  String factsLightGravity(String g) {
    return 'Gravedad $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return 'Consumo ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return 'Combustible dura ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return 'Carga pesada ×$mul';
  }

  @override
  String get factsIcyWalls => 'Paredes heladas';

  @override
  String get factsGustingWind => 'Ráfagas';

  @override
  String get factsWind => 'Viento';

  @override
  String get factsZeroGPocket => 'Bolsa de gravedad cero';

  @override
  String get factsSidewaysGravity => 'Gravedad lateral';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pozos de gravedad',
      one: 'Pozo de gravedad',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count peligros móviles',
      one: 'Peligro móvil',
    );
    return '$_temp0';
  }

  @override
  String factsTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count torretas',
      one: 'Torreta',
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
      other: '$count bidones',
      one: 'Bidón',
    );
    return '$_temp0';
  }

  @override
  String factsStar3Target(int fuel, String time) {
    return '≥ $fuel% comb. · ≤ $time';
  }

  @override
  String factsStar2Target(int fuel) {
    return '≥ $fuel% comb.';
  }

  @override
  String get briefingChapterDone => 'Informe';

  @override
  String briefingDispatchLine(String tier, String next) {
    return 'Todos los pilotos $tier vuelan esta hoy · próximo despacho en $next';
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
    return 'Diaria · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'Misión $number · $world';
  }

  @override
  String get briefingTestFlightNote => 'Hoy vuelas otra nave.';

  @override
  String briefingBest(String time) {
    return 'Récord $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'Récord $time · $fuel% combustible';
  }

  @override
  String get briefingFullGameNote =>
      'Parte del Full Game: una compra, todas las expediciones, sin anuncios.';

  @override
  String briefingRaceMyBest(String time) {
    return 'Contra mi récord · $time';
  }

  @override
  String get briefingRaceMyBestOff => 'Contra mi récord · no';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · racha +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · primera de hoy';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => 'todas las expediciones · sin anuncios';

  @override
  String get briefingFlyPreviousFirst => 'Vuela antes la anterior';

  @override
  String get briefingLaunch => 'Despegar';

  @override
  String get briefingWithRoute => 'Con ruta';

  @override
  String get briefingWithRouteSub => 'máx. 2★';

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
    return '$ship · nueva  ▾';
  }

  @override
  String get briefingShipNotOwned => 'no está en tu hangar';

  @override
  String get briefingGetMoreShips => 'Más naves…';

  @override
  String briefingOwnGearOne(String item) {
    return 'Tienes $item: sin equipar';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tienes $count equipos sin equipar',
      one: 'Tienes 1 equipo sin equipar',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return 'Equipo: $rope · $kit';
  }

  @override
  String get briefingFitGear => 'Equipar';

  @override
  String get briefingGarage => 'Garaje';

  @override
  String get awardsTitle => 'Logros';

  @override
  String get logbookTitle => 'Bitácora de piloto';

  @override
  String get logbookFlightHours => 'Horas de vuelo';

  @override
  String logbookHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get logbookFlights => 'Vuelos';

  @override
  String get logbookDeliveries => 'Entregas';

  @override
  String get logbookCrashes => 'Choques';

  @override
  String get logbookFuelBurned => 'Combustible gastado';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => 'Estrellas';

  @override
  String get logbookTotalXp => 'XP total';

  @override
  String get logbookDailyStreak => 'Racha diaria';

  @override
  String get logbookFlightRecord => 'Historial de vuelo';

  @override
  String logbookMissionLog(int read, int total) {
    return 'Registro de misiones  $read/$total';
  }

  @override
  String get logbookTypeRatings => 'Habilitaciones de tipo';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return 'Catálogo de reliquias  $found/$total';
  }

  @override
  String get logbookIdeasTitle => '¿Ideas o problemas?';

  @override
  String get logbookIdeasBody =>
      'Dile al desarrollador qué arreglar o qué te gustaría ver.';

  @override
  String get logbookWriteToUs => 'Escríbenos';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ Habilitado';

  @override
  String get logbookNotRated => 'Sin habilitar';

  @override
  String get logbookUndiscoveredBoon => 'Una bendición por descubrir.';

  @override
  String get logbookUndiscoveredCurse => 'Una maldición por descubrir.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  siguiente: $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  siguiente: ★$stars';
  }

  @override
  String get garageTitle => 'Garaje';

  @override
  String get garageTabShips => 'Naves';

  @override
  String get garageTabLiveries => 'Pinturas';

  @override
  String get garageTabTowGear => 'Remolque';

  @override
  String get garageTabHandling => 'Manejo';

  @override
  String get garageTabPlumes => 'Estelas';

  @override
  String get garageTabArmory => 'Arsenal';

  @override
  String get garageCaptionShips =>
      'Cada nave vuela distinto · vuela cualquiera tuya donde quepa · estrellas justas (combustible según autonomía)';

  @override
  String get garageCaptionLooks => 'Solo estética · no afecta al vuelo';

  @override
  String get garageCaptionRopes =>
      'Ventajas y desventajas: cada cable cambia un punto fuerte por uno débil · ▲▼ comparado con el que usas';

  @override
  String get garageCaptionKits =>
      'Ventajas y desventajas: manejo más fácil a cambio de combustible o tanque · ▲▼ comparado con el que usas';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item es gratis en $rank: faltan $xp XP. Vuela misiones para ganar XP.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return 'Te faltan $coins 💰 para $item. Las estrellas y los ascensos dan monedas.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · vista previa';
  }

  @override
  String get garageBuyFit => 'Comprar y equipar';

  @override
  String get garageBuyWear => 'Comprar y usar';

  @override
  String garageBuyPrice(int cost) {
    return 'Comprar · $cost 💰';
  }

  @override
  String get garageLookNote =>
      'Un nuevo aspecto. No cambia cómo vuela la nave.';

  @override
  String garageBalanceGear(int coins, int left) {
    return 'Tienes $coins 💰 · te quedan $left 💰 después. Puedes volver a cualquier equipo tuyo cuando quieras.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return 'Tienes $coins 💰 · te quedan $left 💰 después. Cambia de aspecto cuando quieras.';
  }

  @override
  String get garageTry => 'Probar';

  @override
  String get garageOnTrial => 'A PRUEBA · PRÓX. NIVEL';

  @override
  String garageOwnItFor(int cost) {
    return 'tenlo por $cost 💰';
  }

  @override
  String get garageFitted => 'EQUIPADO';

  @override
  String get garageEquipped => 'EN USO';

  @override
  String get garageFit => 'EQUIPAR';

  @override
  String get garageUse => 'USAR';

  @override
  String get garageOwned => 'tuyo';

  @override
  String garageFreeXpToGo(int xp) {
    return 'gratis · faltan $xp XP';
  }

  @override
  String garageNeedMore(int coins) {
    return 'faltan $coins';
  }

  @override
  String get garageRibbonNew => 'NUEVO';

  @override
  String get garageRibbonAffordable => 'AL ALCANCE';

  @override
  String get garageRibbonNotFitted => 'SIN EQUIPAR';

  @override
  String get shipsTraitCannon => 'Cañón';

  @override
  String get shipsTraitHoverAssist => 'Asistencia';

  @override
  String get shipsTraitAutoLevels => 'Autonivelado';

  @override
  String get shipsTraitLongWinch => 'Cable largo';

  @override
  String get shipsTraitCompactHull => 'Casco compacto';

  @override
  String get shipsTraitAllRounder => 'Polivalente';

  @override
  String get shipsMissionShip => 'Nave de la misión';

  @override
  String get shipsMissionShipBlurb =>
      'Cada misión vuela con la nave para la que se diseñó.';

  @override
  String get shipsDefault => 'PREDET.';

  @override
  String get shipsFly => 'VOLAR';

  @override
  String get shipsTypeRated => 'habilitada';

  @override
  String get shipsStock => 'de serie';

  @override
  String shipsOrEarn(String world) {
    return 'o gánala: $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Vuela $count de $total misiones',
      one: 'Vuela $count de 1 misión',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return 'Consigue la $ship';
  }

  @override
  String get shipsNotNow => 'Ahora no';

  @override
  String shipsFreeRating(String world) {
    return 'Gratis: vuela su habilitación de tipo, la primera misión de $world. O adelántate ya y vuélala en cada misión en la que quepa.';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'Faltan $coins 💰';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · todas las naves · $price';
  }

  @override
  String get statsLift => 'EMPUJE';

  @override
  String get statsTurn => 'GIRO';

  @override
  String get statsRange => 'ALCANCE';

  @override
  String get statsSteady => 'ESTABLE';

  @override
  String get statsSmall => 'TAMAÑO';

  @override
  String get statsReach => 'ALCANCE';

  @override
  String get statsGive => 'ELÁST.';

  @override
  String get statsFuel => 'COMBUST.';

  @override
  String get statsPower => 'POTENCIA';

  @override
  String get statsMining => 'MINADO';

  @override
  String get statsAim => 'PUNTERÍA';

  @override
  String get armoryIntro =>
      'En algunos niveles aparecen cajas de suministros: su munición es gratis y permite 3★. La munición que llevas desde aquí sirve en cualquier nivel (no en la diaria), pero limita ese vuelo a 2★.';

  @override
  String get armoryNone => 'nada';

  @override
  String get armoryAmmoPacks => 'PAQUETES DE MUNICIÓN';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'MISIÓN CUMPLIDA';

  @override
  String get resultChallengeComplete => 'DESAFÍO CUMPLIDO';

  @override
  String resultDelivered(String mission) {
    return '\"$mission\" entregada.';
  }

  @override
  String resultFuelChip(int percent) {
    return '$percent% COMB.';
  }

  @override
  String get resultBadgeFlawless => 'IMPECABLE';

  @override
  String resultBadgeNewBest(String seconds) {
    return 'NUEVO RÉCORD −$seconds s';
  }

  @override
  String get resultBadgeBestFuel => 'MEJOR CONSUMO';

  @override
  String get resultNoteContinued => 'Vuelo continuado · máx. 2★';

  @override
  String get resultNoteCarriedWeapons =>
      'Armas propias usadas · máx. 2★ (las de las cajas son gratis)';

  @override
  String resultNoteTrial(String item, int cost) {
    return '¿Te gusta $item? Tenlo en el Garaje por $cost 💰';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Nuevo en el Garaje: $item ($cost 💰) y $more más',
      zero: 'Nuevo en el Garaje: $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ pide $need% de combustible (tenías $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ pide un tiempo de menos de ${seconds}s';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ pide $need% de combustible (tenías $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return 'Clasificación de hoy · pilotos $tier';
  }

  @override
  String get resultDoubleCoins => 'Monedas dobles';

  @override
  String get resultWatchAd => 'Ver un anuncio';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · expediciones, sin anuncios · $price';
  }

  @override
  String get resultShare => 'Compartir';

  @override
  String get resultDone => 'Listo';

  @override
  String get resultReplay => 'Repetir';

  @override
  String get resultNextMission => 'Siguiente misión';

  @override
  String get rewardPilotXp => 'XP de piloto';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return 'Logros ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bonificaciones más',
      one: '1 bonificación más',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => 'CASCO ROTO';

  @override
  String get crashContinue => 'Continuar';

  @override
  String get crashContinueNote => 'Anuncio · desde antes del choque · máx. 2★';

  @override
  String get crashChargeNote => 'Anuncio · abre paso volando la roca · máx. 2★';

  @override
  String get crashRestart => 'Reiniciar';

  @override
  String get crashTryAgain => 'Reintentar';

  @override
  String get crashTryAgainNote => 'desde justo antes del choque';

  @override
  String crashResumePad(int pad) {
    return 'Seguir · plataforma $pad';
  }

  @override
  String get crashMaxTwoStars => 'máx. 2★';

  @override
  String get crashRetry => 'Reintentar';

  @override
  String get rankUpPromoted => 'ASCENDIDO';

  @override
  String rankUpPromotionBonus(int coins) {
    return 'Bono de ascenso +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return 'Siguiente: $rank con $xp XP';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return 'Siguiente: $rank con $xp XP · $items';
  }

  @override
  String get rankUpFreeGear => 'Gratis · nuevo equipo de remolque en tu Garaje';

  @override
  String get rankUpFreeLook => 'Gratis · en tu Garaje';

  @override
  String get rankUpFitted => 'EQUIPADO';

  @override
  String get rankUpEquipped => 'EN USO';

  @override
  String get rankUpFitNow => 'Equipar ya';

  @override
  String get rankUpUseNow => 'Usar ya';

  @override
  String get rankUpContinue => 'Continuar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonOk => 'OK';

  @override
  String get commonHangar => 'Hangar';

  @override
  String get commonPause => 'Pausa';

  @override
  String get commonSettings => 'Ajustes';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsLanguageBlurb =>
      'Menús, controles y guía. La historia sigue en inglés.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return 'Sigue al teléfono: $language';
  }

  @override
  String get hudCountdownGo => '¡YA!';

  @override
  String hudReactorCritical(String time) {
    return 'REACTOR CRÍTICO: ¡HUYE!  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return 'TORRETAS INACTIVAS  ${seconds}s';
  }

  @override
  String get hudFuel => 'COMBUSTIBLE';

  @override
  String get hudLowFuel => 'POCO COMBUSTIBLE';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return 'mantén ≥$fuel% de combustible · quedan ${seconds}s';
  }

  @override
  String hudTargetTwo(int fuel) {
    return 'mantén ≥$fuel% de combustible';
  }

  @override
  String get hudTargetOne => 'entrega la carga';

  @override
  String get hudThrust => 'IMPULSO';

  @override
  String get hudFire => 'FUEGO';

  @override
  String get hudTow => 'CABLE';

  @override
  String get hudDrop => 'SOLTAR';

  @override
  String get hudSalvageSpinning => 'RELIQUIA  ? ? ?';

  @override
  String get hudSalvageOpening => 'ABRIENDO…';

  @override
  String get hudSalvageBoon => 'BENDICIÓN';

  @override
  String get hudSalvageCurse => 'MALDICIÓN';

  @override
  String get hudSalvageBoonInstant => 'BENDICIÓN · AL INSTANTE';

  @override
  String hudLeg(int leg, int count) {
    return 'Tramo $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'Despacho diario · $modifier';
  }

  @override
  String get markerTurret => 'TORRETA';

  @override
  String get markerFuel => '+COMBUST.';

  @override
  String get markerHook => 'ENGANCHA';

  @override
  String get markerLower => 'BAJA ▼';

  @override
  String get markerPod => 'CÁPSULA';

  @override
  String get markerPad => 'PLATAFORMA';

  @override
  String get markerNoseUp => 'NARIZ ARRIBA';

  @override
  String get markerLandBoth => 'POSA AMBAS';

  @override
  String get coachSteer => 'DIRIGIR';

  @override
  String get coachThrustDetail => 'Mantén para encender el motor';

  @override
  String get coachSteerDesktop => 'Gira la nave';

  @override
  String get coachSteerTilt => 'Inclina el teléfono como un volante para girar';

  @override
  String get coachSteerPoint => 'Arrastra hacia donde debe apuntar la nariz';

  @override
  String get coachSteerDrag => 'Arrastra a izquierda o derecha para girar';

  @override
  String get coachFireDesktop => 'Destruye las torretas';

  @override
  String get coachFireTouch => 'Toca para destruir las torretas';

  @override
  String coachFireCost(String percent) {
    return '$percent combustible / disparo';
  }

  @override
  String get coachCrateDesktop => 'Cargada. Dispara con';

  @override
  String coachCrateTouch(String label) {
    return 'Cargada. Toca $label para disparar';
  }

  @override
  String get drillHoldLabel => 'QUIETA AQUÍ';

  @override
  String get drillHoldTower =>
      'Sube al anillo y mantenla ahí. Dosifica el impulso: toques cortos, no una sola ráfaga larga.';

  @override
  String get drillReachLabel => 'VUELA AQUÍ';

  @override
  String get drillReachTower =>
      'Inclínate un poco hacia el anillo, no mucho. Poca inclinación, poco empuje. Nivela para parar.';

  @override
  String get drillLandLabel => 'POSA AQUÍ';

  @override
  String get drillLandTower =>
      'Ahora pósala en el anillo. Nariz arriba, suelta suave y deja que se asiente.';

  @override
  String get tipNoseDown =>
      'Con la nariz abajo, el motor te empujó contra la roca. Mantenla a menos de un cuarto de vuelta de arriba.';

  @override
  String get tipHardLanding =>
      'Bajaste demasiado rápido. Toques cortos de impulso frenan la caída antes del suelo.';

  @override
  String get tipWallHit =>
      'Golpeaste la roca muy rápido. Los toques lentos solo rozan: acércate suave a las paredes.';

  @override
  String get tipMachinery =>
      'La maquinaria en movimiento rompe el casco al mínimo toque. Espera el hueco.';

  @override
  String get tipShot =>
      'Te alcanzó un disparo de torreta. Dispara primero o no te pongas a su vista.';

  @override
  String get tipMeltdown =>
      'El reactor estalló. Tras destruir un reactor, ve directo a la plataforma.';

  @override
  String get commsRouteArmed =>
      'Ruta en pantalla. Detente en cada ⊕ rojo y dispara siguiendo sus trazos. Puntos rojos: bajo fuego.';

  @override
  String get commsStarRules =>
      'Estrellas: ★ entrega, ★★ ahorra combustible, ★★★ ahorra más y gana al reloj. Tu meta, bajo la barra.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return 'Vuelas la $ship. $blurb';
  }

  @override
  String get commsCanister =>
      'Bidón de combustible marcado. Vuela a través de él para llenar el tanque.';

  @override
  String commsCameraTipTouch(String mode) {
    return 'Cámara: $mode. Pellizca para hacer zoom; más en Pausa → Ajustes → Cámara.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'Cámara: $mode. Usa la rueda para el zoom; más en Pausa → Ajustes → Cámara.';
  }

  @override
  String get commsDrillsSkipped =>
      'Suficiente por ahora. Ve a enganchar la cápsula: flota bajo sobre ella.';

  @override
  String get commsDrillsDone =>
      'Bien volado. Ahora la cápsula: flota bajo sobre ella y el gancho la atrapa.';

  @override
  String get commsNoseDown =>
      '¡Nariz abajo! El motor empuja hacia donde apunta la nariz. Gira hacia arriba antes de dar impulso.';

  @override
  String get commsTiltFlat =>
      'Sujeta el teléfono en vertical como un volante para dirigir inclinando.';

  @override
  String get commsScrapeHint =>
      'El escudo aguanta toques lentos. Si golpeas la roca rápido, te estrellas.';

  @override
  String get commsTowTipDesktop =>
      'El cable es tuyo: E suelta la cápsula, Z y X lo recogen y lo sueltan.';

  @override
  String get commsTowTipTouch =>
      'El cable es tuyo: toca CABLE para soltar la cápsula, arrástralo para recoger o soltar cable.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'Cápsula $pod entregada. Tanque lleno, aquí se guarda tu avance. Tramo $leg de $count: cápsula marcada.';
  }

  @override
  String get commsLeakPatched => 'Fuga tapada. Bien.';

  @override
  String get commsBeeGone => 'Adiós, abeja. Buena sacudida.';

  @override
  String get commsCompactorEnding =>
      'El compactador se pasa. Volverás a crecer cuando haya sitio.';

  @override
  String get commsOvershieldUsed =>
      'El superescudo aguantó ese golpe. Ya no está.';

  @override
  String get shipsFitTooBig => 'Demasiado ancha para estos túneles';

  @override
  String get shipsFitLowLift => 'Le falta empuje aquí';

  @override
  String get shipsFitLowFuel => 'Tanque escaso para esta misión';

  @override
  String get shipsFitNeedsCannon => 'Necesita cañón para las torretas';

  @override
  String get shipsFitParOnly => 'Habilitación: vuela la nave habilitada';

  @override
  String get xpDailyChallenge => 'Desafío diario';

  @override
  String xpStreak(int days) {
    return 'Racha ×$days';
  }

  @override
  String get xpFirstDelivery => 'Primera entrega';

  @override
  String xpNewStars(int count) {
    return 'Estrellas nuevas ×$count';
  }

  @override
  String get xpRepeatDelivery => 'Entrega repetida';

  @override
  String get xpPersonalBest => 'Récord personal';

  @override
  String get xpCleanFlight => 'Vuelo limpio';

  @override
  String get xpReplayLimit => 'Límite diario de XP por repetir alcanzado';

  @override
  String get xpReactorEscape => 'Huida del reactor';

  @override
  String xpGrit(String curse) {
    return 'Coraje: $curse';
  }

  @override
  String xpAchievement(String title) {
    return 'Logro: $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · gratis en $rank';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · faltan $coins 💰';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return 'Coraje ×$mul: $curse';
  }

  @override
  String get toastAceKicker => 'LIBREA GANADA · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return 'N.º $rank en el ranking $tier de hoy  ·  en el Garaje';
  }

  @override
  String get garageEarnedOnly => 'Se gana';

  @override
  String get reminderChannelName => 'Recordatorios de misión';

  @override
  String get reminderChannelDesc =>
      'Despacho diario, rachas y el próximo envío de socorro';

  @override
  String reminderStreakTitle(int days) {
    return 'Racha de $days días';
  }

  @override
  String get reminderStreakBodyA =>
      'El despacho de hoy la mantiene viva. Un vuelo.';

  @override
  String reminderStreakBodyB(int next) {
    return 'Un despacho hoy y la racha llega a $next.';
  }

  @override
  String get reminderStalledRoute =>
      'Ese envío sigue esperando, piloto. La guía de ruta está lista cuando tú lo estés.';

  @override
  String get reminderStalledRetry =>
      'Ese envío sigue esperando, piloto. Depósito lleno para otro intento.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrellas',
      one: '1 estrella',
    );
    return '$_temp0 para $place';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'Repite una misión superada con menos combustible y se abre $place.';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'Mejora tu resultado en una misión superada y se abre $place.';
  }

  @override
  String get reminderGearTitle => 'Nota del hangar';

  @override
  String reminderGearBodyA(String gear) {
    return 'Tienes monedas para: $gear. El Garaje te lo guarda.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear está a tu alcance. El Garaje te lo guarda.';
  }

  @override
  String get reminderContractsTitle => 'Peticiones de socorro';

  @override
  String get reminderContractsBodyA =>
      'Tres peticiones nuevas en el tablón. XP extra por las tres.';

  @override
  String get reminderContractsBodyB =>
      'Hay nuevas peticiones de socorro. Completa las tres para un extra.';

  @override
  String get reminderDailyTitle => 'Despacho diario';

  @override
  String get reminderDailyBodyA =>
      'Hay un nuevo envío de socorro. Un vuelo, solo hoy.';

  @override
  String get reminderDailyBodyB =>
      'Ya está el despacho de hoy: un vuelo, un giro, solo hoy.';

  @override
  String reminderExpeditionBody(String brief) {
    return 'Expedición: $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place te guarda tu próximo envío: $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'Los Narrows aún necesitan pilotos. En $place espera: $cargo.';
  }

  @override
  String get storySkip => 'Saltar';

  @override
  String get storyNext => 'Siguiente';

  @override
  String get storyContinue => 'Continuar';

  @override
  String storyChapter(int n) {
    return 'Capítulo $n';
  }

  @override
  String storyChapterComplete(int n) {
    return 'Capítulo $n completado';
  }

  @override
  String get storyActTwo => 'Acto II';

  @override
  String get storyActTwoComplete => 'Acto II completado';

  @override
  String get storyOperationLifeline => 'Operación Lifeline';

  @override
  String get dailyStandardRun => 'Vuelo estándar';

  @override
  String get dailyStandardRunDesc => 'Física normal.';

  @override
  String get dailyLowGravity => 'Gravedad baja';

  @override
  String get dailyLowGravityDesc => 'Media gravedad: vuelo más flotante.';

  @override
  String get dailyHeavyHaul => 'Carga pesada';

  @override
  String get dailyHeavyHaulDesc => 'Más gravedad: control más pesado.';

  @override
  String get dailyFuelCrisis => 'Crisis de combustible';

  @override
  String get dailyFuelCrisisDesc => 'El doble de consumo de combustible.';

  @override
  String get dailyFuelRich => 'Combustible de sobra';

  @override
  String get dailyFuelRichDesc => 'La mitad de consumo de combustible.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return 'Hoy vuelas: $ship.';
  }

  @override
  String get dailySalvageChaos => 'Caos de reliquias';

  @override
  String get dailySalvageChaosDesc =>
      'Tres contenedores misteriosos. Bendición o maldición: 50/50.';

  @override
  String get shipBlurbKestrel => 'Carguero estándar. Equilibrado y tolerante.';

  @override
  String get shipBlurbHopper =>
      'Explorador ligero. Gira rápido, tanque pequeño.';

  @override
  String get shipBlurbMule =>
      'Carguero pesado. Gran motor y tanque, gira despacio.';

  @override
  String get shipBlurbSkate => 'Estabilizada. Se endereza sola cuando sueltas.';

  @override
  String get shipBlurbVector =>
      'Fly-by-wire. Anula la gravedad mientras impulsas.';

  @override
  String get shipBlurbTalon =>
      'Escolta armada. Cañón de proa, cada disparo gasta combustible.';

  @override
  String get gearBlurbRopeCable => 'Rígido y predecible. La referencia.';

  @override
  String get gearBlurbRopeChain =>
      'Eslabones pesados calman el balanceo, pero añaden peso a la carga.';

  @override
  String get gearBlurbRopeBraided =>
      'Engancha un poco más lejos y cede en frenadas bruscas; oscila más.';

  @override
  String get gearBlurbRopeEnergy =>
      'Atrapa la cápsula desde el aire. Elástico: rebota al frenar.';

  @override
  String get gearBlurbRopeNeon =>
      'Muy elástico: absorbe golpes, lanza la cápsula como una honda. Impreciso.';

  @override
  String get gearBlurbRopeTractor =>
      'Fija a distancia, sin cable. Gasta combustible; la roca corta el haz.';

  @override
  String get gearBlurbKitNone => 'La nave tal como sale de fábrica.';

  @override
  String get gearBlurbKitGyro =>
      'Endereza la nave al soltar. Gasta un 6% más de combustible.';

  @override
  String get gearBlurbKitVerniers =>
      'Gira un 25% más rápido. Tanque un 10% menor.';

  @override
  String get gearBlurbKitDampers =>
      'La deriva se apaga: frenar y flotar es fácil. Más lenta, 8% más combustible.';

  @override
  String get weaponBlurbCannon =>
      'El cañón de proa de la Talon. Cada disparo gasta combustible; derriba torretas y sus proyectiles, pero rebota en la roca y la maquinaria.';

  @override
  String get weaponBlurbDemoCharge =>
      'Una onda expansiva alrededor de la nave: destroza obstáculos y torretas a su alcance, aparta el fuego enemigo y abre un hueco en la roca. Tu casco está protegido; la cápsula sale empujada.';

  @override
  String get weaponBlurbGravityBomb =>
      'Se suelta desde el vientre y cae: sigue la atracción local (el viento y los pozos la desvían) y estalla al contacto.';

  @override
  String get weaponBlurbMiningLaser =>
      'Mantén para cortar. Un haz corto desde la proa que perfora la roca, corta maquinaria y quema los proyectiles que lo cruzan. La munición son segundos de haz.';

  @override
  String get weaponBlurbSeeker =>
      'Fija la torreta, el reactor o el obstáculo a la vista más cercano y se dirige solo hacia él.';

  @override
  String get weaponBlurbFlak =>
      'Cinco perdigones en abanico. Acaba rápido con péndulos y cañones lapa, inútil contra la roca.';

  @override
  String get salvageQuipOvershield =>
      'Superescudo activo. Aguanta un golpe por ti.';

  @override
  String get salvageBlurbOvershield =>
      'El próximo choque o proyectil en 10 s simplemente rebota.';

  @override
  String get salvageQuipTopOff =>
      'Había combustible de sobra. Tanque rellenado.';

  @override
  String get salvageBlurbTopOff => 'Un tercio de tanque, al instante.';

  @override
  String get salvageQuipAfterburner =>
      'Kit de posquemador. Más empuje, mismo combustible.';

  @override
  String get salvageBlurbAfterburner =>
      '40% más de empuje durante 8 s, sin gastar más.';

  @override
  String get salvageQuipFuelSaver =>
      'Ahorrador activo. Quema todo lo que quieras.';

  @override
  String get salvageBlurbFuelSaver => 'El motor no gasta nada durante 10 s.';

  @override
  String get salvageQuipStealth => 'Campo de sigilo. Las armas no te ven.';

  @override
  String get salvageBlurbStealth =>
      'Las torretas no pueden fijarte durante 8 s.';

  @override
  String get salvageQuipCompactor =>
      '¡Compactador! Eres de bolsillo. Cuélate mientras dure.';

  @override
  String get salvageBlurbCompactor =>
      'La nave se encoge al 70% durante 15 s. Vuelve a crecer cuando hay sitio.';

  @override
  String get salvageQuipChrono =>
      'Campo crono. Todo se ralentiza. Tómatelo con calma.';

  @override
  String get salvageBlurbChrono =>
      'La cueva va al 60% de velocidad durante 6 s.';

  @override
  String get salvageQuipAntiGrav =>
      'Burbuja antigravedad. Ligero como una pluma.';

  @override
  String get salvageBlurbAntiGrav =>
      'La mitad de atracción sobre nave y cápsula durante 10 s.';

  @override
  String salvageQuipLucky(int coins) {
    return '¡Objetos de valor! Llévalos a casa: +$coins monedas al entregar.';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins monedas, si entregas.';
  }

  @override
  String get salvageQuipAmmoCache =>
      'Hay munición dentro. Mira tu botón FUEGO.';

  @override
  String get salvageBlurbAmmoCache =>
      'Munición de un arma al azar para este vuelo.';

  @override
  String get salvageQuipSwarmSting =>
      'Era una colmena. Te estás hinchando. ¡Gira para quitártela!';

  @override
  String get salvageBlurbSwarmSting =>
      'Una abeja pica el casco: se hincha durante 10 s. Girar la espanta.';

  @override
  String get salvageQuipFuelLeak =>
      '¡Trampa! Pierdes combustible. Aterriza para taparlo.';

  @override
  String get salvageBlurbFuelLeak =>
      'Doble consumo durante 8 s. Aterrizar lo tapa.';

  @override
  String get salvageQuipSporeTrip =>
      'Eran esporas. Todo puede verse… raro. Confía en tus indicadores.';

  @override
  String get salvageBlurbSporeTrip =>
      'Esporas alienígenas: la cueva ondula y brilla durante 8 s.';

  @override
  String get salvageQuipCrossedWires =>
      '¡Cortocircuito! La izquierda es la derecha y al revés. Con calma.';

  @override
  String get salvageBlurbCrossedWires =>
      'La dirección se invierte durante 5 s (nunca cerca de la plataforma).';

  @override
  String get salvageQuipSputter => 'Combustible sucio. El motor tose.';

  @override
  String get salvageBlurbSputter =>
      'El motor se corta un instante cada segundo, durante 6 s.';

  @override
  String get salvageQuipBlackout => '¡Apagón! Solo el faro. Usa el minimapa.';

  @override
  String get salvageBlurbBlackout =>
      'Solo el faro ilumina la cueva durante 8 s.';

  @override
  String get salvageQuipHiccups => 'El giroscopio tiene hipo. Agárrate… ¡hip!';

  @override
  String get salvageBlurbHiccups => 'El giroscopio sacude la proa durante 6 s.';

  @override
  String get salvageQuipHeavyHeart =>
      'Algo se metió en la cápsula. Ahora pesa más.';

  @override
  String get salvageBlurbHeavyHeart =>
      'La cápsula remolcada pesa un 40% más durante 10 s.';

  @override
  String get salvageQuipFlareBeacon =>
      'Tienes una bengala pegada al casco. ¡Todas las armas te ven!';

  @override
  String get salvageBlurbFlareBeacon =>
      'Las torretas recargan un 50% más rápido durante 6 s.';

  @override
  String get seasonBlurbMidwinterAirlift =>
      'Más contenedores, más bendiciones, los hallazgos de valor pagan el doble.';

  @override
  String get seasonLineMidwinterAirlift =>
      'Arranca el Midwinter Airlift. Más contenedores ahí fuera, y los hallazgos de valor pagan el doble.';

  @override
  String get seasonBlurbRelicStorm =>
      'Las reliquias se descontrolan: más contenedores, más maldiciones, Coraje doble.';

  @override
  String get seasonLineRelicStorm =>
      'Las cuevas zumban fuerte. Las reliquias despiertan torcidas. Trae una maldición: el coraje paga doble.';

  @override
  String get achDescFirstHaul => 'Completa tu primera misión.';

  @override
  String get achDescFuelMiser =>
      'Completa una misión con un 85% de combustible o más.';

  @override
  String get achDescSpeedHauler =>
      'Completa una misión en menos de 30 segundos.';

  @override
  String get achDescNoScratch => 'Completa 5 misiones seguidas sin reintentar.';

  @override
  String get achDescPerfectPilot =>
      'Consigue 3 estrellas en todas las misiones.';

  @override
  String get achDescLevel10 => 'Llega a la misión 10.';

  @override
  String get achDescLevel20 => 'Completa todas las misiones.';

  @override
  String get achDescDailyPilot => 'Completa un desafío diario.';

  @override
  String get achDescCargoSwinger =>
      'Engancha la carga y hazla girar 360° antes de aterrizar.';

  @override
  String get achDescRankCommercial => 'Obtén tu licencia de Commercial Pilot.';

  @override
  String get achDescRankCaptain => 'Asciende a Captain.';

  @override
  String get achDescRankChief => 'Llega a lo más alto de la carrera de piloto.';

  @override
  String get achDescFullManifest =>
      'Completa todas las peticiones de socorro de un día.';

  @override
  String get achDescWeekOnDuty => 'Completa el desafío diario 7 días seguidos.';

  @override
  String get achDescCenturyHauler => 'Entrega 100 cargas.';

  @override
  String get achDescFleetQualified =>
      'Ten la habilitación de tipo de todas las naves.';

  @override
  String get achDescOffType =>
      'Consigue 3 estrellas en una misión con una nave que no sea la suya.';

  @override
  String get achDescStormRider =>
      'Consigue 3 estrellas en una misión con viento.';

  @override
  String get achDescOrbitalMechanic =>
      'Consigue 3 estrellas en una misión con un pozo de gravedad.';

  @override
  String get achDescHeavyLifter => 'Entrega carga con 1,5 g o más.';

  @override
  String get achDescTestPilot => 'Completa un desafío diario de Test Flight.';

  @override
  String get achDescWeaponsHot => 'Destruye tu primera torreta defensiva.';

  @override
  String get achDescMeltdownEscape =>
      'Destruye un núcleo de reactor y entrega antes de que estalle.';

  @override
  String get achDescHoldFire =>
      'Entrega en una misión defendida con una nave armada sin disparar ni una vez.';

  @override
  String get achDescHotRefuel => 'Recoge 10 bidones de combustible en vuelo.';

  @override
  String get achDescOpenedTheBox => 'Abre tu primer contenedor misterioso.';

  @override
  String get achDescGambler => 'Abre 50 contenedores misteriosos.';

  @override
  String get achDescGhostProtocol =>
      'Cruza la mira de una torreta bajo un Stealth Field.';

  @override
  String get achDescBeeLieveIt => 'Entrega aún hinchado por un Swarm Sting.';

  @override
  String get achDescBadTrip => 'Entrega durante un Spore Trip.';

  @override
  String get achDescShakeItOff =>
      'Gira para quitarte la abeja de un Swarm Sting antes de que se pase.';

  @override
  String get achDescClover => 'Abre tres bendiciones seguidas.';

  @override
  String get achDescSalvageCollector =>
      'Encuentra todos los efectos de reliquia (mira la Bitácora de piloto).';

  @override
  String get achDescFlawlessWorld =>
      'Vuela todas las misiones de un mundo sin fallos: 3 estrellas y ni un roce.';

  @override
  String get rankPerkStudent => 'Bienvenido a bordo';

  @override
  String get rankPerkPrivate => 'Alas de plata';

  @override
  String get rankPerkCommercial => '+5% de monedas · Peticiones de socorro';

  @override
  String get rankPerkSecondOfficer => 'Equipo de remolque Long Line';

  @override
  String get rankPerkFirstOfficer => '+10% de monedas · Pintura Carbon';

  @override
  String get rankPerkSeniorFirstOfficer => 'Estela Afterburner';

  @override
  String get rankPerkCaptain =>
      '+15% de monedas · Pintura Captain\'s Gold Trim';

  @override
  String get rankPerkSeniorCaptain => 'Estrella de mando';

  @override
  String get rankPerkTrainingCaptain => 'Laureles de instructor';

  @override
  String get rankPerkChiefPilot => '+20% de monedas · Estela Aurora';

  @override
  String get looksEarnHowDispatchAce =>
      'Acaba entre los 10 primeros de una tabla del Despacho diario';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item no se compra. Para ganarlo: $how.';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · $fuel% de combustible restante';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return 'Despacho diario de Narrow Haul (pilotos $tier): entregado en $result.$extra ¿Puedes superarlo? $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Entregado a través de «$mission» ($world) en Narrow Haul: $result.$extra $url';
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
    return 'Transporté $cargo a través de «$mission» ($world) en Narrow Haul: $result.$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return 'Despacho diario · pilotos $tier';
  }

  @override
  String get shareCardTime => 'TIEMPO';

  @override
  String get shareCardFuelLeft => 'COMB. RESTANTE';

  @override
  String get shareCardTagline => '¿Puedes superarlo?';

  @override
  String get shareCardStart => 'SALIDA';
}
