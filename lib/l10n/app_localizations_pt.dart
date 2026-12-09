// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get settingsTitle => 'AJUSTES';

  @override
  String get settingsCockpit => 'Cabine';

  @override
  String get settingsAccountInfo => 'Conta e info';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => 'Efeitos sonoros';

  @override
  String get settingsMusic => 'Música';

  @override
  String get settingsVibration => 'Vibração';

  @override
  String get settingsVibrationBlurb => 'Batida, pouso e engate do cabo';

  @override
  String get settingsReminders => 'Lembretes';

  @override
  String get settingsRemindersBlurb =>
      'Despacho diário e a próxima missão, no máximo uma vez por dia';

  @override
  String get settingsRemindersBlocked =>
      'As notificações do Narrow Haul estão desligadas. Ative nos Ajustes do celular.';

  @override
  String get settingsLeftHanded => 'Controles para canhotos';

  @override
  String get settingsLeftHandedBlurb => 'Empuxo à esquerda, rumo à direita';

  @override
  String get settingsMinimap => 'Minimapa';

  @override
  String get settingsSteerWith => 'Pilotar com';

  @override
  String get settingsSteerTilt => 'Inclinação';

  @override
  String get settingsSteerTiltBlurb =>
      'Incline o celular como um volante, sem stick na tela';

  @override
  String get settingsJoystick => 'Joystick';

  @override
  String get settingsSteerJoystickBlurb => 'O stick na tela';

  @override
  String get settingsSteerClassic => 'Clássico';

  @override
  String get settingsSteerClassicBlurb =>
      'Uma velocidade, stick no fim = giro da nave';

  @override
  String get settingsSteerTwoSpeed => 'Duas marchas';

  @override
  String get settingsSteerTwoSpeedBlurb =>
      'Preciso por dentro, rápido depois da marca dourada';

  @override
  String get settingsSteerSmooth => 'Suave';

  @override
  String get settingsSteerSmoothBlurb =>
      'Duas marchas com inércia, entra e sai suave';

  @override
  String get settingsSteerAgile => 'Ágil';

  @override
  String get settingsSteerAgileBlurb =>
      'Rápido em tudo: meio stick = giro da nave';

  @override
  String get settingsSteerPoint => 'Apontar';

  @override
  String get settingsSteerPointBlurb =>
      'O bico vira para onde você aponta o stick';

  @override
  String get settingsTiltMode => 'Modo de inclinação';

  @override
  String get settingsTiltAngle => 'Ângulo';

  @override
  String get settingsTiltAngleBlurb =>
      'O bico acompanha a inclinação do celular';

  @override
  String get settingsTiltSpeed => 'Velocidade';

  @override
  String get settingsTiltSpeedBlurb => 'Incline para girar, como o stick';

  @override
  String get settingsTiltSensitivity => 'Sensibilidade';

  @override
  String get settingsTiltLow => 'Baixa';

  @override
  String get settingsTiltLowBlurb => 'Incline mais para girar';

  @override
  String get settingsTiltNormal => 'Normal';

  @override
  String get settingsTiltNormalBlurb => 'Uma leve inclinação vira o bico';

  @override
  String get settingsTiltHigh => 'Alta';

  @override
  String get settingsTiltHighBlurb => 'A menor inclinação já vira';

  @override
  String get settingsCamera => 'Câmera';

  @override
  String get settingsCameraDynamic => 'Dinâmica';

  @override
  String get settingsCameraDynamicBlurb =>
      'Afasta quando rápido, aproxima quando você solta';

  @override
  String get settingsCameraLookAhead => 'Antecipada';

  @override
  String get settingsCameraLookAheadBlurb =>
      'Vai à frente de onde você voa, abre ao rebocar';

  @override
  String get settingsCameraCentred => 'Centrada';

  @override
  String get settingsCameraCentredBlurb => 'Travada na nave, sem zoom';

  @override
  String get settingsCameraWide => 'Ampla';

  @override
  String get settingsCameraWideBlurb => 'Mais caverna na tela, nave menor';

  @override
  String get settingsCameraClassic => 'Clássica';

  @override
  String get settingsCameraClassicBlurb => 'Visão parada, só rola na borda';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsZoomBlurb =>
      'Pinça com dois dedos em voo (roda do mouse ou + / −)';

  @override
  String get settingsZoomBlurbReset =>
      'Toque para redefinir · pinça com dois dedos em voo';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsSupport => 'Suporte';

  @override
  String get settingsFeedback => 'Enviar feedback · ideias';

  @override
  String get settingsCredits => 'Créditos · Aprovado por';

  @override
  String get settingsLicenses => 'Licenças de código aberto';

  @override
  String get settingsResetProgress => 'Zerar progresso';

  @override
  String get settingsResetTitle => 'Zerar progresso?';

  @override
  String get settingsResetButton => 'Zerar';

  @override
  String get settingsResetBody =>
      'Isso apaga suas estrelas, tempos, patente, moedas, conquistas e itens da Garage. Compras (remoção de anúncios, Supporter Livery), a pintura Dispatch Ace e ajustes são mantidos. Não dá para desfazer.';

  @override
  String settingsGamesAchievements(String platform) {
    return 'Conquistas do $platform';
  }

  @override
  String get settingsGamesAchievementsBlurb => 'Progresso salvo na nuvem';

  @override
  String get settingsStarLeaderboard => 'Ranking de estrelas';

  @override
  String settingsGamesSignIn(String platform) {
    return 'Entrar no $platform';
  }

  @override
  String get settingsGamesSignInBlurb => 'Save na nuvem, conquistas, ranking';

  @override
  String get pausePaused => 'PAUSADO';

  @override
  String get pauseResume => 'Continuar';

  @override
  String get pauseRestart => 'Reiniciar';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb =>
      'Todas as Expedições e nenhum anúncio entre missões. Seu para sempre.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (você já tem o Full Game)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      'Todas as naves de agora e todas as que vierem. Cada uma também se ganha jogando.';

  @override
  String get storeAdsRemoved => 'Anúncios removidos';

  @override
  String get storeThanksSupporting => 'Obrigado por apoiar o Narrow Haul!';

  @override
  String storeAdFreeUntil(String date) {
    return 'Sem anúncios até $date';
  }

  @override
  String get storeThanksSupport => 'Obrigado pelo apoio!';

  @override
  String get storeRestore => 'Restaurar compras';

  @override
  String get storeResetDev => 'Zerar compras (dev)';

  @override
  String get storeResetDevBlurb => 'Esquecer compras de teste neste aparelho';

  @override
  String get storePrivacyOptions => 'Opções de privacidade';

  @override
  String get storePrivacyOptionsBlurb =>
      'Mude suas escolhas de consentimento de anúncios';

  @override
  String get storePending =>
      'Compra pendente: libera assim que a loja aprovar.';

  @override
  String get storeNeedsConnection =>
      'Compras precisam de internet. Verifique a conexão e tente de novo.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack entregue no seu Arsenal: $items';
  }

  @override
  String get storeAmmoFallback => 'Munição';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass ativo: todas as naves estão no seu hangar. Valeu!';

  @override
  String storeSupporterDelivered(int coins) {
    return 'Obrigado pelo apoio! Todas as Expedições estão abertas, os anúncios sumiram, e a Supporter Livery e $coins 💰 são seus.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game liberado: todas as Expedições estão abertas e os anúncios sumiram. Valeu!';

  @override
  String get storeRestoreFailed =>
      'Não deu para falar com a loja. Verifique a conexão e tente de novo.';

  @override
  String get storeRestoreNone => 'Nenhuma compra para restaurar nesta conta.';

  @override
  String get storeRestored => 'Compras restauradas.';

  @override
  String get routeShowRoute => 'Mostrar rota';

  @override
  String get routeWatchDemo => 'Ver demo';

  @override
  String get routeGuidedCap => 'Um voo guiado vale no máximo 2★';

  @override
  String get routeDemoFlight => 'VOO DE DEMONSTRAÇÃO';

  @override
  String get routeFlyItYourself => 'Voe você mesmo';

  @override
  String get routeTakeControls => 'Assumir os controles';

  @override
  String get routeGuide => 'Guia de rota';

  @override
  String get routeGuideBlurb => 'Voos guiados valem no máximo 2★';

  @override
  String get routeRaceMyBest => 'Correr contra meu recorde';

  @override
  String get routeRaceBlurbNone => 'Seu melhor voo como fantasma dourado';

  @override
  String routeRaceBlurb(String time) {
    return 'Fantasma dourado · $time · estrelas não mudam';
  }

  @override
  String miscNoMailApp(String email) {
    return 'Nenhum app de e-mail encontrado. Escreva para $email';
  }

  @override
  String get miscCopy => 'Copiar';

  @override
  String get miscReminderTitle => 'Chamadas de rádio';

  @override
  String get miscReminderNotNow => 'Agora não';

  @override
  String get miscReminderYes => 'Sim, pode chamar';

  @override
  String get miscReminderBody =>
      'Quer que OPS chame quando sair o despacho diário ou houver uma missão de socorro esperando? No máximo uma vez por dia, nunca durante o voo. Dá para desligar em Ajustes.';

  @override
  String get miscLicensesBack => 'Licenças';

  @override
  String get miscLoading => 'CARREGANDO…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacotes',
      one: '1 pacote',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. Feito com software de código aberto. Obrigado a todos que criaram estes projetos.';

  @override
  String get miscLicensesGame => 'JOGO';

  @override
  String get miscAchievementUnlocked => 'CONQUISTA DESBLOQUEADA';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APROVADO POR';

  @override
  String get miscCopiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get menuTagline => 'REBOQUE DE CARGA NO ESPAÇO PROFUNDO';

  @override
  String get menuLaunch => 'Decolar';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'Diário';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'DIÁRIO ✓';

  @override
  String get menuMissions => 'Missões';

  @override
  String get menuGarage => 'Garage';

  @override
  String get menuGarageSubtitle => 'Equipamento · Arsenal';

  @override
  String menuGarageNotFitted(String item) {
    return '$item não instalado';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count NOVOS',
      one: '1 NOVO',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => 'INSTALAR';

  @override
  String get menuLogbook => 'Diário de bordo';

  @override
  String get menuAwards => 'Conquistas';

  @override
  String get menuSettingsSubtitle => 'Som · Controles';

  @override
  String get menuReliefRequests => 'Pedidos de socorro';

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
      'Tudo feito por hoje. Novos contratos amanhã.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Entregue $count cargas em $world',
      one: 'Entregue 1 carga em $world',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pouse $count vezes com ≥ $fuel% de combustível',
      one: 'Pouse com ≥ $fuel% de combustível',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entregas sem bater',
      one: '1 entrega sem bater',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => 'Bata um recorde pessoal de tempo';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ganhe $count estrelas novas',
      one: 'Ganhe 1 estrela nova',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return 'Entregue em menos de ${seconds}s';
  }

  @override
  String get contractDailyChallenge => 'Complete o desafio diário de hoje';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Destrua $count torretas e entregue',
      one: 'Destrua 1 torreta e entregue',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abra um contêiner misterioso e entregue, $count vezes',
      one: 'Abra um contêiner misterioso e entregue',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery =>
      'Entregue depois de uma maldição dos destroços';

  @override
  String contractXpLine(String task) {
    return 'Contrato: $task';
  }

  @override
  String get contractAllDoneXp => 'Todos os contratos feitos';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$stars★ para $world';
  }

  @override
  String goalStarsLeft(int stars) {
    return '$stars★ para ganhar';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count voos impecáveis',
      one: 'Falta 1 voo impecável',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => 'Todas as missões impecáveis';

  @override
  String get mapTitle => 'Missões';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight: outra nave';

  @override
  String factsNewShip(String ship) {
    return '$ship · nave nova';
  }

  @override
  String get factsZeroG => 'Gravidade zero';

  @override
  String factsHeavyGravity(String g) {
    return 'Gravidade $g g';
  }

  @override
  String factsLightGravity(String g) {
    return 'Gravidade $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return 'Consumo ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return 'Combustível rende ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return 'Carga pesada ×$mul';
  }

  @override
  String get factsIcyWalls => 'Paredes de gelo';

  @override
  String get factsGustingWind => 'Rajadas';

  @override
  String get factsWind => 'Vento';

  @override
  String get factsZeroGPocket => 'Bolsão sem gravidade';

  @override
  String get factsSidewaysGravity => 'Gravidade lateral';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poços de gravidade',
      one: 'Poço de gravidade',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perigos móveis',
      one: 'Perigo móvel',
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
  String get factsReactor => 'Reator';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galões',
      one: 'Galão',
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
  String get briefingChapterDone => 'Briefing';

  @override
  String briefingDispatchLine(String tier, String next) {
    return 'Todo piloto $tier voa esta hoje · próximo despacho em $next';
  }

  @override
  String briefingHoursMinutes(int h, int m) {
    return '${h}h ${m}min';
  }

  @override
  String briefingMinutes(int m) {
    return '${m}min';
  }

  @override
  String briefingDailyTitle(String modifier) {
    return 'Diário · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'Missão $number · $world';
  }

  @override
  String get briefingTestFlightNote => 'Hoje você voa outra nave.';

  @override
  String briefingBest(String time) {
    return 'Recorde $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'Recorde $time · $fuel% comb.';
  }

  @override
  String get briefingFullGameNote =>
      'Parte do Full Game: uma compra, todas as Expedições, sem anúncios.';

  @override
  String briefingRaceMyBest(String time) {
    return 'Contra meu recorde · $time';
  }

  @override
  String get briefingRaceMyBestOff => 'Contra meu recorde · off';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · sequência +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · primeira vitória hoje';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => 'todas as Expedições · sem anúncios';

  @override
  String get briefingFlyPreviousFirst => 'Voe a anterior primeiro';

  @override
  String get briefingLaunch => 'Decolar';

  @override
  String get briefingWithRoute => 'Com rota';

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
    return '$ship · nova  ▾';
  }

  @override
  String get briefingShipNotOwned => 'não está no seu hangar';

  @override
  String get briefingGetMoreShips => 'Mais naves…';

  @override
  String briefingOwnGearOne(String item) {
    return 'Você tem $item: não instalado';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você tem $count equipamentos que não instalou',
      one: 'Você tem 1 equipamento que não instalou',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return 'Equipamento: $rope · $kit';
  }

  @override
  String get briefingFitGear => 'Instalar';

  @override
  String get briefingGarage => 'Garage';

  @override
  String get awardsTitle => 'Conquistas';

  @override
  String get logbookTitle => 'Diário de bordo';

  @override
  String get logbookFlightHours => 'Horas de voo';

  @override
  String logbookHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get logbookFlights => 'Voos';

  @override
  String get logbookDeliveries => 'Entregas';

  @override
  String get logbookCrashes => 'Batidas';

  @override
  String get logbookFuelBurned => 'Combustível gasto';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => 'Estrelas';

  @override
  String get logbookTotalXp => 'XP total';

  @override
  String get logbookDailyStreak => 'Sequência diária';

  @override
  String get logbookFlightRecord => 'Registro de voo';

  @override
  String logbookMissionLog(int read, int total) {
    return 'Registro de missões  $read/$total';
  }

  @override
  String get logbookTypeRatings => 'Habilitações de tipo';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return 'Catálogo de relíquias  $found/$total';
  }

  @override
  String get logbookIdeasTitle => 'Ideias ou problemas?';

  @override
  String get logbookIdeasBody =>
      'Conte ao desenvolvedor o que consertar ou o que você quer ver depois.';

  @override
  String get logbookWriteToUs => 'Fale com a gente';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ Habilitado';

  @override
  String get logbookNotRated => 'Não habilitado';

  @override
  String get logbookUndiscoveredBoon => 'Uma bênção não descoberta.';

  @override
  String get logbookUndiscoveredCurse => 'Uma maldição não descoberta.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  próxima: $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  próxima: ★$stars';
  }

  @override
  String get garageTitle => 'Garage';

  @override
  String get garageTabShips => 'Naves';

  @override
  String get garageTabLiveries => 'Pinturas';

  @override
  String get garageTabTowGear => 'Reboque';

  @override
  String get garageTabHandling => 'Manobra';

  @override
  String get garageTabPlumes => 'Chamas';

  @override
  String get garageTabArmory => 'Arsenal';

  @override
  String get garageCaptionShips =>
      'Cada nave voa de um jeito · voe qualquer uma sua onde ela couber · estrelas justas (combustível ajustado à autonomia)';

  @override
  String get garageCaptionLooks => 'Só visual · não muda o voo';

  @override
  String get garageCaptionRopes =>
      'Prós e contras: cada cabo troca um ponto forte por um fraco · ▲▼ compara com o que você usa agora';

  @override
  String get garageCaptionKits =>
      'Prós e contras: manobra mais fácil, paga em consumo ou tanque · ▲▼ compara com o que você usa agora';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item sai grátis em $rank: faltam $xp XP. Voe missões para ganhar XP.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return 'Faltam $coins 💰 para $item. Estrelas e promoções pagam moedas.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · prévia';
  }

  @override
  String get garageBuyFit => 'Comprar e instalar';

  @override
  String get garageBuyWear => 'Comprar e usar';

  @override
  String garageBuyPrice(int cost) {
    return 'Comprar · $cost 💰';
  }

  @override
  String get garageLookNote => 'Um visual novo. Não muda como a nave voa.';

  @override
  String garageBalanceGear(int coins, int left) {
    return 'Você tem $coins 💰 · sobram $left 💰. Dá para voltar a qualquer equipamento seu quando quiser.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return 'Você tem $coins 💰 · sobram $left 💰. Troque de visual quando quiser.';
  }

  @override
  String get garageTry => 'Testar';

  @override
  String get garageOnTrial => 'EM TESTE · PRÓX. FASE';

  @override
  String garageOwnItFor(int cost) {
    return 'fique com ele por $cost 💰';
  }

  @override
  String get garageFitted => 'INSTALADO';

  @override
  String get garageEquipped => 'EM USO';

  @override
  String get garageFit => 'INSTALAR';

  @override
  String get garageUse => 'USAR';

  @override
  String get garageOwned => 'seu';

  @override
  String garageFreeXpToGo(int xp) {
    return 'grátis · faltam $xp XP';
  }

  @override
  String garageNeedMore(int coins) {
    return 'faltam $coins';
  }

  @override
  String get garageRibbonNew => 'NOVO';

  @override
  String get garageRibbonAffordable => 'DÁ PRA COMPRAR';

  @override
  String get garageRibbonNotFitted => 'NÃO INSTALADO';

  @override
  String get shipsTraitCannon => 'Canhão';

  @override
  String get shipsTraitHoverAssist => 'Pairar assistido';

  @override
  String get shipsTraitAutoLevels => 'Autonivela';

  @override
  String get shipsTraitLongWinch => 'Cabo longo';

  @override
  String get shipsTraitCompactHull => 'Casco compacto';

  @override
  String get shipsTraitAllRounder => 'Equilibrada';

  @override
  String get shipsMissionShip => 'Nave da missão';

  @override
  String get shipsMissionShipBlurb =>
      'Cada missão voa a nave para a qual foi feita.';

  @override
  String get shipsDefault => 'PADRÃO';

  @override
  String get shipsFly => 'VOAR';

  @override
  String get shipsTypeRated => 'habilitada';

  @override
  String get shipsStock => 'de série';

  @override
  String shipsOrEarn(String world) {
    return 'ou ganhe: $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Voa $count de $total missões',
      one: 'Voa $count de 1 missão',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return 'Pegue a $ship';
  }

  @override
  String get shipsNotNow => 'Agora não';

  @override
  String shipsFreeRating(String world) {
    return 'Grátis: voe a habilitação de tipo dela, a primeira missão de $world. Ou adiante-se agora e voe com ela em toda missão em que ela couber.';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'Faltam $coins 💰';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · todas as naves · $price';
  }

  @override
  String get statsLift => 'CARGA';

  @override
  String get statsTurn => 'GIRO';

  @override
  String get statsRange => 'FÔLEGO';

  @override
  String get statsSteady => 'FIRMEZA';

  @override
  String get statsSmall => 'COMPACTA';

  @override
  String get statsReach => 'ALCANCE';

  @override
  String get statsGive => 'FOLGA';

  @override
  String get statsFuel => 'ECONOMIA';

  @override
  String get statsPower => 'PODER';

  @override
  String get statsMining => 'ESCAVAR';

  @override
  String get statsAim => 'MIRA';

  @override
  String get armoryIntro =>
      'Caixas de suprimentos aparecem em algumas fases: a munição delas é grátis e ainda permite 3★. A munição que você leva daqui funciona em qualquer fase (menos no diário), mas limita o voo a 2★.';

  @override
  String get armoryNone => 'nenhuma';

  @override
  String get armoryAmmoPacks => 'PACOTES DE MUNIÇÃO';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'MISSÃO CUMPRIDA';

  @override
  String get resultChallengeComplete => 'DESAFIO CUMPRIDO';

  @override
  String resultDelivered(String mission) {
    return '\"$mission\" entregue.';
  }

  @override
  String resultFuelChip(int percent) {
    return '$percent% COMB.';
  }

  @override
  String get resultBadgeFlawless => 'IMPECÁVEL';

  @override
  String resultBadgeNewBest(String seconds) {
    return 'RECORDE −$seconds s';
  }

  @override
  String get resultBadgeBestFuel => 'MELHOR CONSUMO';

  @override
  String get resultNoteContinued => 'Voo continuado · máx. 2★';

  @override
  String get resultNoteCarriedWeapons =>
      'Armas trazidas usadas · máx. 2★ (as das caixas são grátis)';

  @override
  String resultNoteTrial(String item, int cost) {
    return 'Curtiu $item? Fique com ele na Garage por $cost 💰';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Novo na Garage: $item ($cost 💰) e mais $more',
      one: 'Novo na Garage: $item ($cost 💰) e mais $more',
      zero: 'Novo na Garage: $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ exige $need% de combustível (você tinha $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ exige tempo abaixo de ${seconds}s';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ exige $need% de combustível (você tinha $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return 'Ranking de hoje · pilotos $tier';
  }

  @override
  String get resultDoubleCoins => 'Moedas em dobro';

  @override
  String get resultWatchAd => 'Assista a um anúncio';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · Expedições, sem anúncios · $price';
  }

  @override
  String get resultShare => 'Compartilhar';

  @override
  String get resultDone => 'Pronto';

  @override
  String get resultReplay => 'Jogar de novo';

  @override
  String get resultNextMission => 'Próxima missão';

  @override
  String get rewardPilotXp => 'XP de piloto';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return 'Conquistas ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count bônus',
      one: 'Mais 1 bônus',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => 'CASCO ROMPIDO';

  @override
  String get crashContinue => 'Continuar';

  @override
  String get crashContinueNote => 'Anúncio · de antes da batida · máx. 2★';

  @override
  String get crashChargeNote => 'Anúncio · abra caminho na marra · máx. 2★';

  @override
  String get crashRestart => 'Reiniciar';

  @override
  String get crashTryAgain => 'Tentar de novo';

  @override
  String get crashTryAgainNote => 'de logo antes da batida';

  @override
  String crashResumePad(int pad) {
    return 'Continuar · plataforma $pad';
  }

  @override
  String get crashMaxTwoStars => 'máx. 2★';

  @override
  String get crashRetry => 'De novo';

  @override
  String get rankUpPromoted => 'PROMOVIDO';

  @override
  String rankUpPromotionBonus(int coins) {
    return 'Bônus de promoção +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return 'Próxima: $rank com $xp XP';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return 'Próxima: $rank com $xp XP · $items';
  }

  @override
  String get rankUpFreeGear => 'Grátis · novo equipamento de reboque na Garage';

  @override
  String get rankUpFreeLook => 'Grátis · na sua Garage';

  @override
  String get rankUpFitted => 'INSTALADO';

  @override
  String get rankUpEquipped => 'EM USO';

  @override
  String get rankUpFitNow => 'Instalar já';

  @override
  String get rankUpUseNow => 'Usar já';

  @override
  String get rankUpContinue => 'Continuar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonClose => 'Fechar';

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
      'Menus, controles e orientações. A história fica em inglês.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return 'Segue o celular: $language';
  }

  @override
  String get hudCountdownGo => 'JÁ';

  @override
  String hudReactorCritical(String time) {
    return 'REATOR CRÍTICO: FUJA  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return 'TORRETAS DESLIGADAS  ${seconds}s';
  }

  @override
  String get hudFuel => 'COMB.';

  @override
  String get hudLowFuel => 'COMB. BAIXO';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return 'mantenha ≥$fuel% comb. · faltam ${seconds}s';
  }

  @override
  String hudTargetTwo(int fuel) {
    return 'mantenha ≥$fuel% comb.';
  }

  @override
  String get hudTargetOne => 'entregue a carga';

  @override
  String get hudThrust => 'EMPUXO';

  @override
  String get hudFire => 'FOGO';

  @override
  String get hudTow => 'CABO';

  @override
  String get hudDrop => 'SOLTAR';

  @override
  String get hudSalvageSpinning => 'DESTROÇOS  ? ? ?';

  @override
  String get hudSalvageOpening => 'ABRINDO…';

  @override
  String get hudSalvageBoon => 'BÊNÇÃO';

  @override
  String get hudSalvageCurse => 'MALDIÇÃO';

  @override
  String get hudSalvageBoonInstant => 'BÊNÇÃO · NA HORA';

  @override
  String hudLeg(int leg, int count) {
    return 'Trecho $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'Despacho diário · $modifier';
  }

  @override
  String get markerTurret => 'TORRETA';

  @override
  String get markerFuel => '+COMB.';

  @override
  String get markerHook => 'ENGATE';

  @override
  String get markerLower => 'DESÇA ▼';

  @override
  String get markerPod => 'CÁPSULA';

  @override
  String get markerPad => 'PLATAF.';

  @override
  String get markerNoseUp => 'BICO P/ CIMA';

  @override
  String get markerLandBoth => 'POUSE OS DOIS';

  @override
  String get coachSteer => 'RUMO';

  @override
  String get coachThrustDetail => 'Segure para ligar o motor';

  @override
  String get coachSteerDesktop => 'Gire a nave';

  @override
  String get coachSteerTilt => 'Incline o celular como um volante para girar';

  @override
  String get coachSteerPoint => 'Arraste para onde o bico deve apontar';

  @override
  String get coachSteerDrag => 'Arraste para a esquerda ou direita para girar';

  @override
  String get coachFireDesktop => 'Derrube as torretas';

  @override
  String get coachFireTouch => 'Toque para derrubar as torretas';

  @override
  String coachFireCost(String percent) {
    return '$percent comb. / tiro';
  }

  @override
  String get coachCrateDesktop => 'Carregado. Atire com';

  @override
  String coachCrateTouch(String label) {
    return 'Carregado. Toque $label para atirar';
  }

  @override
  String get drillHoldLabel => 'PAIRE AQUI';

  @override
  String get drillHoldTower =>
      'Suba até o anel e segure ela ali. Dose o empuxo: toques curtos, não uma queima longa.';

  @override
  String get drillReachLabel => 'VOE AQUI';

  @override
  String get drillReachTower =>
      'Incline um pouco para o anel, não muito. Pouca inclinação, pouco empurrão. Nivele para parar.';

  @override
  String get drillLandLabel => 'POUSE AQUI';

  @override
  String get drillLandTower =>
      'Agora pouse ela no anel. Bico para cima, alivie, deixe assentar.';

  @override
  String get tipNoseDown =>
      'O bico apontava para baixo, então o motor te jogou na rocha. Mantenha o bico a menos de 1/4 de volta do alto.';

  @override
  String get tipHardLanding =>
      'Desceu rápido demais. Toques curtos de empuxo freiam a queda antes do chão.';

  @override
  String get tipWallHit =>
      'Bateu na rocha rápido demais. Toques lentos só raspam, então chegue com calma perto das paredes.';

  @override
  String get tipMachinery =>
      'Máquinas em movimento rompem o casco com qualquer toque. Espere a brecha.';

  @override
  String get tipShot =>
      'Um disparo de torreta te pegou. Atire primeiro ou fique fora da linha de visão dela.';

  @override
  String get tipMeltdown =>
      'O reator explodiu. Depois de destruir um reator, vá direto para a plataforma.';

  @override
  String get commsRouteArmed =>
      'Rota na sua tela. Pare em cada ⊕ vermelho e atire ao longo dos tracejados. Pontos vermelhos estão sob fogo.';

  @override
  String get commsStarRules =>
      'Estrelas: ★ entregue, ★★ poupe combustível, ★★★ poupe mais e vença o relógio. A meta fica sob a barra.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return 'Você está voando a $ship. $blurb';
  }

  @override
  String get commsCanister =>
      'Galão de combustível marcado. Passe por ele para encher o tanque.';

  @override
  String commsCameraTipTouch(String mode) {
    return 'Câmera: $mode. Pinça para zoom; mais em Pausa → Ajustes → Câmera.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'Câmera: $mode. Role para zoom; mais em Pausa → Ajustes → Câmera.';
  }

  @override
  String get commsDrillsSkipped =>
      'Já está bom. Vá engatar a cápsula: paire baixo sobre ela.';

  @override
  String get commsDrillsDone =>
      'Belo voo. Agora a cápsula: paire baixo sobre ela e o gancho pega.';

  @override
  String get commsNoseDown =>
      'Bico para baixo! O motor empurra para onde o bico aponta. Vire para cima antes de acelerar.';

  @override
  String get commsTiltFlat =>
      'Segure o celular em pé como um volante para pilotar inclinando.';

  @override
  String get commsScrapeHint =>
      'Os escudos aguentam toques lentos. Bata rápido na rocha e você cai.';

  @override
  String get commsTowTipDesktop =>
      'O cabo é seu: E solta a cápsula, Z e X recolhem e soltam o cabo.';

  @override
  String get commsTowTipTouch =>
      'O cabo é seu: toque em CABO para soltar a cápsula, arraste para mexer o cabo.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'Cápsula $pod entregue. Tanque cheio, progresso salvo aqui. Trecho $leg de $count: cápsula marcada.';
  }

  @override
  String get commsLeakPatched => 'Vazamento tapado. Boa.';

  @override
  String get commsBeeGone => 'A abelha foi embora. Bela sacudida.';

  @override
  String get commsCompactorEnding =>
      'O Compactor está passando. Você volta ao tamanho quando houver espaço.';

  @override
  String get commsOvershieldUsed => 'O Overshield segurou essa. Agora acabou.';

  @override
  String get shipsFitTooBig => 'Larga demais para estes túneis';

  @override
  String get shipsFitLowLift => 'Sem força para subir aqui';

  @override
  String get shipsFitLowFuel => 'Tanque pequeno para esta missão';

  @override
  String get shipsFitNeedsCannon => 'Precisa de canhão para as torretas';

  @override
  String get shipsFitParOnly => 'Habilitação: voe a nave habilitada';

  @override
  String get xpDailyChallenge => 'Desafio diário';

  @override
  String xpStreak(int days) {
    return 'Sequência ×$days';
  }

  @override
  String get xpFirstDelivery => 'Primeira entrega';

  @override
  String xpNewStars(int count) {
    return 'Estrelas novas ×$count';
  }

  @override
  String get xpRepeatDelivery => 'Entrega repetida';

  @override
  String get xpPersonalBest => 'Recorde pessoal';

  @override
  String get xpCleanFlight => 'Voo limpo';

  @override
  String get xpReplayLimit => 'Limite diário de XP em replays atingido';

  @override
  String get xpReactorEscape => 'Fuga do reator';

  @override
  String xpGrit(String curse) {
    return 'Garra: $curse';
  }

  @override
  String xpAchievement(String title) {
    return 'Conquista: $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · grátis em $rank';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · faltam $coins 💰';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return 'Garra ×$mul: $curse';
  }

  @override
  String get toastAceKicker => 'PINTURA CONQUISTADA · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return '#$rank no ranking $tier de hoje  ·  na Garage';
  }

  @override
  String get garageEarnedOnly => 'Conquistável';

  @override
  String get reminderChannelName => 'Lembretes de missão';

  @override
  String get reminderChannelDesc =>
      'Despacho diário, sequências e a próxima missão de socorro';

  @override
  String reminderStreakTitle(int days) {
    return 'Sequência de $days dias';
  }

  @override
  String get reminderStreakBodyA =>
      'O despacho de hoje mantém a sequência viva. Um voo.';

  @override
  String reminderStreakBodyB(int next) {
    return 'Um despacho hoje e a sequência chega a $next.';
  }

  @override
  String get reminderStalledRoute =>
      'Essa missão ainda está esperando, piloto. O guia de rota está pronto quando você estiver.';

  @override
  String get reminderStalledRetry =>
      'Essa missão ainda está esperando, piloto. Tanque cheio para mais uma tentativa.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrelas',
      one: '1 estrela',
    );
    return '$_temp0 para $place';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'Refaça uma missão concluída com menos combustível e $place se abre.';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'Um resultado melhor numa missão concluída e $place se abre.';
  }

  @override
  String get reminderGearTitle => 'Aviso do hangar';

  @override
  String reminderGearBodyA(String gear) {
    return 'Você tem moedas para: $gear. A Garage está guardando para você.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear está ao seu alcance. A Garage está guardando para você.';
  }

  @override
  String get reminderContractsTitle => 'Pedidos de socorro';

  @override
  String get reminderContractsBodyA =>
      'Três novos pedidos no quadro. XP bônus pelos três.';

  @override
  String get reminderContractsBodyB =>
      'Novos pedidos de socorro. Cumpra os três para ganhar um bônus.';

  @override
  String get reminderDailyTitle => 'Despacho diário';

  @override
  String get reminderDailyBodyA =>
      'Uma nova missão de socorro saiu. Um voo, só hoje.';

  @override
  String get reminderDailyBodyB =>
      'O despacho de hoje saiu: um voo, uma surpresa, só hoje.';

  @override
  String reminderExpeditionBody(String brief) {
    return 'Expedição: $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place está guardando sua próxima missão: $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'Os Narrows ainda precisam de pilotos. Em $place espera: $cargo.';
  }

  @override
  String get storySkip => 'Pular';

  @override
  String get storyNext => 'Próximo';

  @override
  String get storyContinue => 'Continuar';

  @override
  String storyChapter(int n) {
    return 'Capítulo $n';
  }

  @override
  String storyChapterComplete(int n) {
    return 'Capítulo $n concluído';
  }

  @override
  String get storyActTwo => 'Ato II';

  @override
  String get storyActTwoComplete => 'Ato II concluído';

  @override
  String get storyOperationLifeline => 'Operação Lifeline';

  @override
  String get dailyStandardRun => 'Voo padrão';

  @override
  String get dailyStandardRunDesc => 'Física normal.';

  @override
  String get dailyLowGravity => 'Gravidade baixa';

  @override
  String get dailyLowGravityDesc => 'Metade da gravidade: voo mais flutuante.';

  @override
  String get dailyHeavyHaul => 'Carga pesada';

  @override
  String get dailyHeavyHaulDesc => 'Mais gravidade: controle mais pesado.';

  @override
  String get dailyFuelCrisis => 'Crise de combustível';

  @override
  String get dailyFuelCrisisDesc => 'Consumo de combustível em dobro.';

  @override
  String get dailyFuelRich => 'Tanque farto';

  @override
  String get dailyFuelRichDesc => 'Metade do consumo de combustível.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return 'Hoje você voa: $ship.';
  }

  @override
  String get dailySalvageChaos => 'Caos dos destroços';

  @override
  String get dailySalvageChaosDesc =>
      'Três contêineres misteriosos. Bênção ou maldição: 50/50.';

  @override
  String get shipBlurbKestrel => 'Cargueiro padrão. Equilibrado e tolerante.';

  @override
  String get shipBlurbHopper => 'Batedor leve. Curvas rápidas, tanque pequeno.';

  @override
  String get shipBlurbMule =>
      'Carga pesada. Motor e tanque grandes, curva devagar.';

  @override
  String get shipBlurbSkate =>
      'Estabilizada. Se endireita sozinha quando você solta.';

  @override
  String get shipBlurbVector =>
      'Fly-by-wire. Anula a gravidade enquanto acelera.';

  @override
  String get shipBlurbTalon =>
      'Escolta armada. Canhão no bico, tiros gastam combustível.';

  @override
  String get gearBlurbRopeCable => 'Rígido e previsível. A referência.';

  @override
  String get gearBlurbRopeChain =>
      'Elos pesados acalmam o balanço, mas pesam na carga.';

  @override
  String get gearBlurbRopeBraided =>
      'Pega um pouco mais longe e cede em paradas bruscas; balança mais.';

  @override
  String get gearBlurbRopeEnergy =>
      'Pega a cápsula pairando. Elástico: quica nas paradas.';

  @override
  String get gearBlurbRopeNeon =>
      'Muito elástico: absorve trancos, estilinga a cápsula. Impreciso.';

  @override
  String get gearBlurbRopeTractor =>
      'Trava de longe, sem cabo. Gasta combustível; a rocha corta o feixe.';

  @override
  String get gearBlurbKitNone => 'A nave de fábrica.';

  @override
  String get gearBlurbKitGyro =>
      'Endireita a nave quando você solta. Gasta 6% mais combustível.';

  @override
  String get gearBlurbKitVerniers => 'Curva 25% mais rápido. Tanque 10% menor.';

  @override
  String get gearBlurbKitDampers =>
      'A deriva some: fácil parar e pairar. Mais lenta, 8% mais combustível.';

  @override
  String get weaponBlurbCannon =>
      'O canhão de bico da Talon. Cada tiro gasta combustível; derruba torretas e abate os projéteis delas, mas ricocheteia em rocha e máquinas.';

  @override
  String get weaponBlurbDemoCharge =>
      'Uma onda de choque ao redor da nave: destrói obstáculos e torretas ao alcance, desvia tiros e abre um buraco na rocha. Seu casco fica protegido; a cápsula é empurrada.';

  @override
  String get weaponBlurbGravityBomb =>
      'Solta pela barriga e deixada cair: segue a atração local (vento e poços a desviam) e explode no contato.';

  @override
  String get weaponBlurbMiningLaser =>
      'Segure para cortar. Um feixe curto do bico que abre túneis na rocha, corta máquinas e queima projéteis que o cruzam. A munição são segundos de feixe.';

  @override
  String get weaponBlurbSeeker =>
      'Trava na torreta, reator ou obstáculo à vista mais próximo e se guia sozinho até lá.';

  @override
  String get weaponBlurbFlak =>
      'Cinco projéteis em leque. Dá conta rápido de pêndulos e canhões-lapa, inútil contra rocha.';

  @override
  String get salvageQuipOvershield =>
      'Overshield ativo. Ele segura um golpe por você.';

  @override
  String get salvageBlurbOvershield =>
      'A próxima batida ou tiro em 10 s simplesmente ricocheteia.';

  @override
  String get salvageQuipTopOff =>
      'Tinha combustível extra aí. Tanque completado.';

  @override
  String get salvageBlurbTopOff => 'Um terço de tanque, na hora.';

  @override
  String get salvageQuipAfterburner =>
      'Kit de pós-combustor. Mais empuxo, mesmo combustível.';

  @override
  String get salvageBlurbAfterburner =>
      '40% mais empuxo por 8 s, sem gastar mais.';

  @override
  String get salvageQuipFuelSaver => 'Economizador ligado. Queime à vontade.';

  @override
  String get salvageBlurbFuelSaver => 'O motor não gasta nada por 10 s.';

  @override
  String get salvageQuipStealth => 'Campo furtivo. As armas não te veem.';

  @override
  String get salvageBlurbStealth =>
      'As torretas não conseguem te travar por 8 s.';

  @override
  String get salvageQuipCompactor =>
      'Compactor! Tamanho de bolso. Passe pelas frestas enquanto dura.';

  @override
  String get salvageBlurbCompactor =>
      'A nave encolhe para 70% por 15 s. Volta ao tamanho quando houver espaço.';

  @override
  String get salvageQuipChrono =>
      'Campo crono. Tudo fica mais lento. Sem pressa.';

  @override
  String get salvageBlurbChrono =>
      'A caverna roda a 60% da velocidade por 6 s.';

  @override
  String get salvageQuipAntiGrav => 'Bolha antigravidade. Leve como uma pena.';

  @override
  String get salvageBlurbAntiGrav =>
      'Metade da atração na nave e na cápsula por 10 s.';

  @override
  String salvageQuipLucky(int coins) {
    return 'Objetos de valor! Leve para casa: +$coins moedas na entrega.';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins moedas, pagas se você entregar.';
  }

  @override
  String get salvageQuipAmmoCache => 'Tem munição aí. Olhe seu botão FOGO.';

  @override
  String get salvageBlurbAmmoCache =>
      'Munição de uma arma aleatória para este voo.';

  @override
  String get salvageQuipSwarmSting =>
      'Era uma colmeia. Você está inchando. Gire para se livrar dela!';

  @override
  String get salvageBlurbSwarmSting =>
      'Uma abelha pica o casco: ele incha por 10 s. Girar espanta a abelha.';

  @override
  String get salvageQuipFuelLeak =>
      'Armadilha! Você está vazando combustível. Pouse para tapar.';

  @override
  String get salvageBlurbFuelLeak =>
      'Consumo em dobro por 8 s. Um pouso tapa o vazamento.';

  @override
  String get salvageQuipSporeTrip =>
      'Eram esporos. Tudo pode parecer… torto. Confie nos instrumentos.';

  @override
  String get salvageBlurbSporeTrip =>
      'Esporos alienígenas: a caverna ondula e cintila por 8 s.';

  @override
  String get salvageQuipCrossedWires =>
      'Curto-circuito! Esquerda é direita e direita é esquerda. Calma.';

  @override
  String get salvageBlurbCrossedWires =>
      'A direção se inverte por 5 s (nunca perto da plataforma).';

  @override
  String get salvageQuipSputter => 'Combustível sujo. O motor está tossindo.';

  @override
  String get salvageBlurbSputter =>
      'O motor falha por um instante a cada segundo, por 6 s.';

  @override
  String get salvageQuipBlackout => 'Apagão! Só o farol. Use o minimapa.';

  @override
  String get salvageBlurbBlackout => 'Só o farol ilumina a caverna por 8 s.';

  @override
  String get salvageQuipHiccups => 'O giroscópio está com soluço. Segura… hic!';

  @override
  String get salvageBlurbHiccups => 'O giroscópio sacode o bico por 6 s.';

  @override
  String get salvageQuipHeavyHeart =>
      'Algo entrou na cápsula. Agora ela pesa mais.';

  @override
  String get salvageBlurbHeavyHeart =>
      'A cápsula rebocada pesa 40% mais por 10 s.';

  @override
  String get salvageQuipFlareBeacon =>
      'Um sinalizador grudou no casco. Toda arma sabe onde você está!';

  @override
  String get salvageBlurbFlareBeacon =>
      'As torretas recarregam 50% mais rápido por 6 s.';

  @override
  String get seasonBlurbMidwinterAirlift =>
      'Mais contêineres, mais bênçãos, achados valiosos pagam em dobro.';

  @override
  String get seasonLineMidwinterAirlift =>
      'O Midwinter Airlift começou. Mais contêineres por aí, e achados valiosos pagam em dobro.';

  @override
  String get seasonBlurbRelicStorm =>
      'As relíquias aprontam: mais contêineres, mais maldições, Garra em dobro.';

  @override
  String get seasonLineRelicStorm =>
      'As cavernas zumbem forte. As relíquias acordam erradas. Traga uma maldição: a garra paga em dobro.';

  @override
  String get achDescFirstHaul => 'Conclua sua primeira missão.';

  @override
  String get achDescFuelMiser =>
      'Conclua uma missão com 85% ou mais de combustível.';

  @override
  String get achDescSpeedHauler =>
      'Conclua uma missão em menos de 30 segundos.';

  @override
  String get achDescNoScratch =>
      'Conclua 5 missões seguidas sem tentar de novo.';

  @override
  String get achDescPerfectPilot => 'Ganhe 3 estrelas em todas as missões.';

  @override
  String get achDescLevel10 => 'Chegue à missão 10.';

  @override
  String get achDescLevel20 => 'Conclua todas as missões.';

  @override
  String get achDescDailyPilot => 'Conclua um desafio diário.';

  @override
  String get achDescCargoSwinger =>
      'Engate a carga e gire-a 360° antes de pousar.';

  @override
  String get achDescRankCommercial => 'Tire sua licença de Commercial Pilot.';

  @override
  String get achDescRankCaptain => 'Chegue a Captain.';

  @override
  String get achDescRankChief => 'Chegue ao topo da carreira de piloto.';

  @override
  String get achDescFullManifest =>
      'Conclua todos os pedidos de socorro de um dia.';

  @override
  String get achDescWeekOnDuty => 'Conclua o desafio diário 7 dias seguidos.';

  @override
  String get achDescCenturyHauler => 'Entregue 100 cargas.';

  @override
  String get achDescFleetQualified =>
      'Tenha a habilitação de tipo de todas as naves.';

  @override
  String get achDescOffType =>
      'Ganhe 3 estrelas numa missão com outra nave que não a indicada.';

  @override
  String get achDescStormRider => 'Ganhe 3 estrelas numa missão com vento.';

  @override
  String get achDescOrbitalMechanic =>
      'Ganhe 3 estrelas numa missão com um poço de gravidade.';

  @override
  String get achDescHeavyLifter => 'Entregue carga com 1,5 g ou mais.';

  @override
  String get achDescTestPilot => 'Conclua um desafio diário de Test Flight.';

  @override
  String get achDescWeaponsHot => 'Destrua sua primeira torreta de defesa.';

  @override
  String get achDescMeltdownEscape =>
      'Destrua um núcleo de reator e entregue antes que ele exploda.';

  @override
  String get achDescHoldFire =>
      'Entregue numa missão defendida com uma nave armada sem dar um tiro.';

  @override
  String get achDescHotRefuel => 'Pegue 10 galões de combustível em voo.';

  @override
  String get achDescOpenedTheBox => 'Abra seu primeiro contêiner misterioso.';

  @override
  String get achDescGambler => 'Abra 50 contêineres misteriosos.';

  @override
  String get achDescGhostProtocol =>
      'Cruze a mira de uma torreta sob um Stealth Field.';

  @override
  String get achDescBeeLieveIt => 'Entregue ainda inchado por um Swarm Sting.';

  @override
  String get achDescBadTrip => 'Entregue durante um Spore Trip.';

  @override
  String get achDescShakeItOff =>
      'Gire para tirar a abelha de um Swarm Sting antes que passe.';

  @override
  String get achDescClover => 'Abra três bênçãos seguidas.';

  @override
  String get achDescSalvageCollector =>
      'Encontre todos os efeitos dos destroços (veja o Diário de bordo).';

  @override
  String get achDescFlawlessWorld =>
      'Voe todas as missões de um mundo sem falhas: 3 estrelas e nenhum arranhão.';

  @override
  String get rankPerkStudent => 'Boas-vindas a bordo';

  @override
  String get rankPerkPrivate => 'Asas de prata';

  @override
  String get rankPerkCommercial => '+5% de moedas · Pedidos de socorro';

  @override
  String get rankPerkSecondOfficer => 'Equipamento de reboque Long Line';

  @override
  String get rankPerkFirstOfficer => '+10% de moedas · Pintura Carbon';

  @override
  String get rankPerkSeniorFirstOfficer => 'Chama Afterburner';

  @override
  String get rankPerkCaptain => '+15% de moedas · Pintura Captain\'s Gold Trim';

  @override
  String get rankPerkSeniorCaptain => 'Estrela de comando';

  @override
  String get rankPerkTrainingCaptain => 'Louros de instrutor';

  @override
  String get rankPerkChiefPilot => '+20% de moedas · Chama Aurora';

  @override
  String get looksEarnHowDispatchAce =>
      'Termine no top 10 de um placar do Despacho diário';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item não está à venda. Para ganhar: $how.';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · $fuel% de combustível restante';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return 'Despacho diário de Narrow Haul (pilotos $tier): entregue em $result.$extra Consegue superar? $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Entregue em \"$mission\" ($world) no Narrow Haul: $result.$extra $url';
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
    return 'Levei $cargo por \"$mission\" ($world) no Narrow Haul: $result.$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return 'Despacho diário · pilotos $tier';
  }

  @override
  String get shareCardTime => 'TEMPO';

  @override
  String get shareCardFuelLeft => 'COMB. RESTANTE';

  @override
  String get shareCardTagline => 'Consegue superar?';

  @override
  String get shareCardStart => 'PARTIDA';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get settingsTitle => 'AJUSTES';

  @override
  String get settingsCockpit => 'Cabine';

  @override
  String get settingsAccountInfo => 'Conta e info';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => 'Efeitos sonoros';

  @override
  String get settingsMusic => 'Música';

  @override
  String get settingsVibration => 'Vibração';

  @override
  String get settingsVibrationBlurb => 'Batida, pouso e engate do cabo';

  @override
  String get settingsReminders => 'Lembretes';

  @override
  String get settingsRemindersBlurb =>
      'Despacho diário e a próxima missão, no máximo uma vez por dia';

  @override
  String get settingsRemindersBlocked =>
      'As notificações do Narrow Haul estão desligadas. Ative nos Ajustes do celular.';

  @override
  String get settingsLeftHanded => 'Controles para canhotos';

  @override
  String get settingsLeftHandedBlurb => 'Empuxo à esquerda, rumo à direita';

  @override
  String get settingsMinimap => 'Minimapa';

  @override
  String get settingsSteerWith => 'Pilotar com';

  @override
  String get settingsSteerTilt => 'Inclinação';

  @override
  String get settingsSteerTiltBlurb =>
      'Incline o celular como um volante, sem stick na tela';

  @override
  String get settingsJoystick => 'Joystick';

  @override
  String get settingsSteerJoystickBlurb => 'O stick na tela';

  @override
  String get settingsSteerClassic => 'Clássico';

  @override
  String get settingsSteerClassicBlurb =>
      'Uma velocidade, stick no fim = giro da nave';

  @override
  String get settingsSteerTwoSpeed => 'Duas marchas';

  @override
  String get settingsSteerTwoSpeedBlurb =>
      'Preciso por dentro, rápido depois da marca dourada';

  @override
  String get settingsSteerSmooth => 'Suave';

  @override
  String get settingsSteerSmoothBlurb =>
      'Duas marchas com inércia, entra e sai suave';

  @override
  String get settingsSteerAgile => 'Ágil';

  @override
  String get settingsSteerAgileBlurb =>
      'Rápido em tudo: meio stick = giro da nave';

  @override
  String get settingsSteerPoint => 'Apontar';

  @override
  String get settingsSteerPointBlurb =>
      'O bico vira para onde você aponta o stick';

  @override
  String get settingsTiltMode => 'Modo de inclinação';

  @override
  String get settingsTiltAngle => 'Ângulo';

  @override
  String get settingsTiltAngleBlurb =>
      'O bico acompanha a inclinação do celular';

  @override
  String get settingsTiltSpeed => 'Velocidade';

  @override
  String get settingsTiltSpeedBlurb => 'Incline para girar, como o stick';

  @override
  String get settingsTiltSensitivity => 'Sensibilidade';

  @override
  String get settingsTiltLow => 'Baixa';

  @override
  String get settingsTiltLowBlurb => 'Incline mais para girar';

  @override
  String get settingsTiltNormal => 'Normal';

  @override
  String get settingsTiltNormalBlurb => 'Uma leve inclinação vira o bico';

  @override
  String get settingsTiltHigh => 'Alta';

  @override
  String get settingsTiltHighBlurb => 'A menor inclinação já vira';

  @override
  String get settingsCamera => 'Câmera';

  @override
  String get settingsCameraDynamic => 'Dinâmica';

  @override
  String get settingsCameraDynamicBlurb =>
      'Afasta quando rápido, aproxima quando você solta';

  @override
  String get settingsCameraLookAhead => 'Antecipada';

  @override
  String get settingsCameraLookAheadBlurb =>
      'Vai à frente de onde você voa, abre ao rebocar';

  @override
  String get settingsCameraCentred => 'Centrada';

  @override
  String get settingsCameraCentredBlurb => 'Travada na nave, sem zoom';

  @override
  String get settingsCameraWide => 'Ampla';

  @override
  String get settingsCameraWideBlurb => 'Mais caverna na tela, nave menor';

  @override
  String get settingsCameraClassic => 'Clássica';

  @override
  String get settingsCameraClassicBlurb => 'Visão parada, só rola na borda';

  @override
  String get settingsZoom => 'Zoom';

  @override
  String get settingsZoomBlurb =>
      'Pinça com dois dedos em voo (roda do mouse ou + / −)';

  @override
  String get settingsZoomBlurbReset =>
      'Toque para redefinir · pinça com dois dedos em voo';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsSupport => 'Suporte';

  @override
  String get settingsFeedback => 'Enviar feedback · ideias';

  @override
  String get settingsCredits => 'Créditos · Aprovado por';

  @override
  String get settingsLicenses => 'Licenças de código aberto';

  @override
  String get settingsResetProgress => 'Zerar progresso';

  @override
  String get settingsResetTitle => 'Zerar progresso?';

  @override
  String get settingsResetButton => 'Zerar';

  @override
  String get settingsResetBody =>
      'Isso apaga suas estrelas, tempos, patente, moedas, conquistas e itens da Garage. Compras (remoção de anúncios, Supporter Livery), a pintura Dispatch Ace e ajustes são mantidos. Não dá para desfazer.';

  @override
  String settingsGamesAchievements(String platform) {
    return 'Conquistas do $platform';
  }

  @override
  String get settingsGamesAchievementsBlurb => 'Progresso salvo na nuvem';

  @override
  String get settingsStarLeaderboard => 'Ranking de estrelas';

  @override
  String settingsGamesSignIn(String platform) {
    return 'Entrar no $platform';
  }

  @override
  String get settingsGamesSignInBlurb => 'Save na nuvem, conquistas, ranking';

  @override
  String get pausePaused => 'PAUSADO';

  @override
  String get pauseResume => 'Continuar';

  @override
  String get pauseRestart => 'Reiniciar';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb =>
      'Todas as Expedições e nenhum anúncio entre missões. Seu para sempre.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (você já tem o Full Game)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      'Todas as naves de agora e todas as que vierem. Cada uma também se ganha jogando.';

  @override
  String get storeAdsRemoved => 'Anúncios removidos';

  @override
  String get storeThanksSupporting => 'Obrigado por apoiar o Narrow Haul!';

  @override
  String storeAdFreeUntil(String date) {
    return 'Sem anúncios até $date';
  }

  @override
  String get storeThanksSupport => 'Obrigado pelo apoio!';

  @override
  String get storeRestore => 'Restaurar compras';

  @override
  String get storeResetDev => 'Zerar compras (dev)';

  @override
  String get storeResetDevBlurb => 'Esquecer compras de teste neste aparelho';

  @override
  String get storePrivacyOptions => 'Opções de privacidade';

  @override
  String get storePrivacyOptionsBlurb =>
      'Mude suas escolhas de consentimento de anúncios';

  @override
  String get storePending =>
      'Compra pendente: libera assim que a loja aprovar.';

  @override
  String get storeNeedsConnection =>
      'Compras precisam de internet. Verifique a conexão e tente de novo.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack entregue no seu Arsenal: $items';
  }

  @override
  String get storeAmmoFallback => 'Munição';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass ativo: todas as naves estão no seu hangar. Valeu!';

  @override
  String storeSupporterDelivered(int coins) {
    return 'Obrigado pelo apoio! Todas as Expedições estão abertas, os anúncios sumiram, e a Supporter Livery e $coins 💰 são seus.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game liberado: todas as Expedições estão abertas e os anúncios sumiram. Valeu!';

  @override
  String get storeRestoreFailed =>
      'Não deu para falar com a loja. Verifique a conexão e tente de novo.';

  @override
  String get storeRestoreNone => 'Nenhuma compra para restaurar nesta conta.';

  @override
  String get storeRestored => 'Compras restauradas.';

  @override
  String get routeShowRoute => 'Mostrar rota';

  @override
  String get routeWatchDemo => 'Ver demo';

  @override
  String get routeGuidedCap => 'Um voo guiado vale no máximo 2★';

  @override
  String get routeDemoFlight => 'VOO DE DEMONSTRAÇÃO';

  @override
  String get routeFlyItYourself => 'Voe você mesmo';

  @override
  String get routeTakeControls => 'Assumir os controles';

  @override
  String get routeGuide => 'Guia de rota';

  @override
  String get routeGuideBlurb => 'Voos guiados valem no máximo 2★';

  @override
  String get routeRaceMyBest => 'Correr contra meu recorde';

  @override
  String get routeRaceBlurbNone => 'Seu melhor voo como fantasma dourado';

  @override
  String routeRaceBlurb(String time) {
    return 'Fantasma dourado · $time · estrelas não mudam';
  }

  @override
  String miscNoMailApp(String email) {
    return 'Nenhum app de e-mail encontrado. Escreva para $email';
  }

  @override
  String get miscCopy => 'Copiar';

  @override
  String get miscReminderTitle => 'Chamadas de rádio';

  @override
  String get miscReminderNotNow => 'Agora não';

  @override
  String get miscReminderYes => 'Sim, pode chamar';

  @override
  String get miscReminderBody =>
      'Quer que OPS chame quando sair o despacho diário ou houver uma missão de socorro esperando? No máximo uma vez por dia, nunca durante o voo. Dá para desligar em Ajustes.';

  @override
  String get miscLicensesBack => 'Licenças';

  @override
  String get miscLoading => 'CARREGANDO…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pacotes',
      one: '1 pacote',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. Feito com software de código aberto. Obrigado a todos que criaram estes projetos.';

  @override
  String get miscLicensesGame => 'JOGO';

  @override
  String get miscAchievementUnlocked => 'CONQUISTA DESBLOQUEADA';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APROVADO POR';

  @override
  String get miscCopiedToClipboard => 'Copiado para a área de transferência';

  @override
  String get menuTagline => 'REBOQUE DE CARGA NO ESPAÇO PROFUNDO';

  @override
  String get menuLaunch => 'Decolar';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'Diário';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'DIÁRIO ✓';

  @override
  String get menuMissions => 'Missões';

  @override
  String get menuGarage => 'Garage';

  @override
  String get menuGarageSubtitle => 'Equipamento · Arsenal';

  @override
  String menuGarageNotFitted(String item) {
    return '$item não instalado';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count NOVOS',
      one: '1 NOVO',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => 'INSTALAR';

  @override
  String get menuLogbook => 'Diário de bordo';

  @override
  String get menuAwards => 'Conquistas';

  @override
  String get menuSettingsSubtitle => 'Som · Controles';

  @override
  String get menuReliefRequests => 'Pedidos de socorro';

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
      'Tudo feito por hoje. Novos contratos amanhã.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Entregue $count cargas em $world',
      one: 'Entregue 1 carga em $world',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pouse $count vezes com ≥ $fuel% de combustível',
      one: 'Pouse com ≥ $fuel% de combustível',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entregas sem bater',
      one: '1 entrega sem bater',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => 'Bata um recorde pessoal de tempo';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ganhe $count estrelas novas',
      one: 'Ganhe 1 estrela nova',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return 'Entregue em menos de ${seconds}s';
  }

  @override
  String get contractDailyChallenge => 'Complete o desafio diário de hoje';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Destrua $count torretas e entregue',
      one: 'Destrua 1 torreta e entregue',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abra um contêiner misterioso e entregue, $count vezes',
      one: 'Abra um contêiner misterioso e entregue',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery =>
      'Entregue depois de uma maldição dos destroços';

  @override
  String contractXpLine(String task) {
    return 'Contrato: $task';
  }

  @override
  String get contractAllDoneXp => 'Todos os contratos feitos';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$stars★ para $world';
  }

  @override
  String goalStarsLeft(int stars) {
    return '$stars★ para ganhar';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count voos impecáveis',
      one: 'Falta 1 voo impecável',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => 'Todas as missões impecáveis';

  @override
  String get mapTitle => 'Missões';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight: outra nave';

  @override
  String factsNewShip(String ship) {
    return '$ship · nave nova';
  }

  @override
  String get factsZeroG => 'Gravidade zero';

  @override
  String factsHeavyGravity(String g) {
    return 'Gravidade $g g';
  }

  @override
  String factsLightGravity(String g) {
    return 'Gravidade $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return 'Consumo ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return 'Combustível rende ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return 'Carga pesada ×$mul';
  }

  @override
  String get factsIcyWalls => 'Paredes de gelo';

  @override
  String get factsGustingWind => 'Rajadas';

  @override
  String get factsWind => 'Vento';

  @override
  String get factsZeroGPocket => 'Bolsão sem gravidade';

  @override
  String get factsSidewaysGravity => 'Gravidade lateral';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count poços de gravidade',
      one: 'Poço de gravidade',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perigos móveis',
      one: 'Perigo móvel',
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
  String get factsReactor => 'Reator';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galões',
      one: 'Galão',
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
  String get briefingChapterDone => 'Briefing';

  @override
  String briefingDispatchLine(String tier, String next) {
    return 'Todo piloto $tier voa esta hoje · próximo despacho em $next';
  }

  @override
  String briefingHoursMinutes(int h, int m) {
    return '${h}h ${m}min';
  }

  @override
  String briefingMinutes(int m) {
    return '${m}min';
  }

  @override
  String briefingDailyTitle(String modifier) {
    return 'Diário · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'Missão $number · $world';
  }

  @override
  String get briefingTestFlightNote => 'Hoje você voa outra nave.';

  @override
  String briefingBest(String time) {
    return 'Recorde $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'Recorde $time · $fuel% comb.';
  }

  @override
  String get briefingFullGameNote =>
      'Parte do Full Game: uma compra, todas as Expedições, sem anúncios.';

  @override
  String briefingRaceMyBest(String time) {
    return 'Contra meu recorde · $time';
  }

  @override
  String get briefingRaceMyBestOff => 'Contra meu recorde · off';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · sequência +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · primeira vitória hoje';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => 'todas as Expedições · sem anúncios';

  @override
  String get briefingFlyPreviousFirst => 'Voe a anterior primeiro';

  @override
  String get briefingLaunch => 'Decolar';

  @override
  String get briefingWithRoute => 'Com rota';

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
    return '$ship · nova  ▾';
  }

  @override
  String get briefingShipNotOwned => 'não está no seu hangar';

  @override
  String get briefingGetMoreShips => 'Mais naves…';

  @override
  String briefingOwnGearOne(String item) {
    return 'Você tem $item: não instalado';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você tem $count equipamentos que não instalou',
      one: 'Você tem 1 equipamento que não instalou',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return 'Equipamento: $rope · $kit';
  }

  @override
  String get briefingFitGear => 'Instalar';

  @override
  String get briefingGarage => 'Garage';

  @override
  String get awardsTitle => 'Conquistas';

  @override
  String get logbookTitle => 'Diário de bordo';

  @override
  String get logbookFlightHours => 'Horas de voo';

  @override
  String logbookHoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get logbookFlights => 'Voos';

  @override
  String get logbookDeliveries => 'Entregas';

  @override
  String get logbookCrashes => 'Batidas';

  @override
  String get logbookFuelBurned => 'Combustível gasto';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => 'Estrelas';

  @override
  String get logbookTotalXp => 'XP total';

  @override
  String get logbookDailyStreak => 'Sequência diária';

  @override
  String get logbookFlightRecord => 'Registro de voo';

  @override
  String logbookMissionLog(int read, int total) {
    return 'Registro de missões  $read/$total';
  }

  @override
  String get logbookTypeRatings => 'Habilitações de tipo';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return 'Catálogo de relíquias  $found/$total';
  }

  @override
  String get logbookIdeasTitle => 'Ideias ou problemas?';

  @override
  String get logbookIdeasBody =>
      'Conte ao desenvolvedor o que consertar ou o que você quer ver depois.';

  @override
  String get logbookWriteToUs => 'Fale com a gente';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ Habilitado';

  @override
  String get logbookNotRated => 'Não habilitado';

  @override
  String get logbookUndiscoveredBoon => 'Uma bênção não descoberta.';

  @override
  String get logbookUndiscoveredCurse => 'Uma maldição não descoberta.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  próxima: $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  próxima: ★$stars';
  }

  @override
  String get garageTitle => 'Garage';

  @override
  String get garageTabShips => 'Naves';

  @override
  String get garageTabLiveries => 'Pinturas';

  @override
  String get garageTabTowGear => 'Reboque';

  @override
  String get garageTabHandling => 'Manobra';

  @override
  String get garageTabPlumes => 'Chamas';

  @override
  String get garageTabArmory => 'Arsenal';

  @override
  String get garageCaptionShips =>
      'Cada nave voa de um jeito · voe qualquer uma sua onde ela couber · estrelas justas (combustível ajustado à autonomia)';

  @override
  String get garageCaptionLooks => 'Só visual · não muda o voo';

  @override
  String get garageCaptionRopes =>
      'Prós e contras: cada cabo troca um ponto forte por um fraco · ▲▼ compara com o que você usa agora';

  @override
  String get garageCaptionKits =>
      'Prós e contras: manobra mais fácil, paga em consumo ou tanque · ▲▼ compara com o que você usa agora';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item sai grátis em $rank: faltam $xp XP. Voe missões para ganhar XP.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return 'Faltam $coins 💰 para $item. Estrelas e promoções pagam moedas.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · prévia';
  }

  @override
  String get garageBuyFit => 'Comprar e instalar';

  @override
  String get garageBuyWear => 'Comprar e usar';

  @override
  String garageBuyPrice(int cost) {
    return 'Comprar · $cost 💰';
  }

  @override
  String get garageLookNote => 'Um visual novo. Não muda como a nave voa.';

  @override
  String garageBalanceGear(int coins, int left) {
    return 'Você tem $coins 💰 · sobram $left 💰. Dá para voltar a qualquer equipamento seu quando quiser.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return 'Você tem $coins 💰 · sobram $left 💰. Troque de visual quando quiser.';
  }

  @override
  String get garageTry => 'Testar';

  @override
  String get garageOnTrial => 'EM TESTE · PRÓX. FASE';

  @override
  String garageOwnItFor(int cost) {
    return 'fique com ele por $cost 💰';
  }

  @override
  String get garageFitted => 'INSTALADO';

  @override
  String get garageEquipped => 'EM USO';

  @override
  String get garageFit => 'INSTALAR';

  @override
  String get garageUse => 'USAR';

  @override
  String get garageOwned => 'seu';

  @override
  String garageFreeXpToGo(int xp) {
    return 'grátis · faltam $xp XP';
  }

  @override
  String garageNeedMore(int coins) {
    return 'faltam $coins';
  }

  @override
  String get garageRibbonNew => 'NOVO';

  @override
  String get garageRibbonAffordable => 'DÁ PRA COMPRAR';

  @override
  String get garageRibbonNotFitted => 'NÃO INSTALADO';

  @override
  String get shipsTraitCannon => 'Canhão';

  @override
  String get shipsTraitHoverAssist => 'Pairar assistido';

  @override
  String get shipsTraitAutoLevels => 'Autonivela';

  @override
  String get shipsTraitLongWinch => 'Cabo longo';

  @override
  String get shipsTraitCompactHull => 'Casco compacto';

  @override
  String get shipsTraitAllRounder => 'Equilibrada';

  @override
  String get shipsMissionShip => 'Nave da missão';

  @override
  String get shipsMissionShipBlurb =>
      'Cada missão voa a nave para a qual foi feita.';

  @override
  String get shipsDefault => 'PADRÃO';

  @override
  String get shipsFly => 'VOAR';

  @override
  String get shipsTypeRated => 'habilitada';

  @override
  String get shipsStock => 'de série';

  @override
  String shipsOrEarn(String world) {
    return 'ou ganhe: $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Voa $count de $total missões',
      one: 'Voa $count de 1 missão',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return 'Pegue a $ship';
  }

  @override
  String get shipsNotNow => 'Agora não';

  @override
  String shipsFreeRating(String world) {
    return 'Grátis: voe a habilitação de tipo dela, a primeira missão de $world. Ou adiante-se agora e voe com ela em toda missão em que ela couber.';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'Faltam $coins 💰';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · todas as naves · $price';
  }

  @override
  String get statsLift => 'CARGA';

  @override
  String get statsTurn => 'GIRO';

  @override
  String get statsRange => 'FÔLEGO';

  @override
  String get statsSteady => 'FIRMEZA';

  @override
  String get statsSmall => 'COMPACTA';

  @override
  String get statsReach => 'ALCANCE';

  @override
  String get statsGive => 'FOLGA';

  @override
  String get statsFuel => 'ECONOMIA';

  @override
  String get statsPower => 'PODER';

  @override
  String get statsMining => 'ESCAVAR';

  @override
  String get statsAim => 'MIRA';

  @override
  String get armoryIntro =>
      'Caixas de suprimentos aparecem em algumas fases: a munição delas é grátis e ainda permite 3★. A munição que você leva daqui funciona em qualquer fase (menos no diário), mas limita o voo a 2★.';

  @override
  String get armoryNone => 'nenhuma';

  @override
  String get armoryAmmoPacks => 'PACOTES DE MUNIÇÃO';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'MISSÃO CUMPRIDA';

  @override
  String get resultChallengeComplete => 'DESAFIO CUMPRIDO';

  @override
  String resultDelivered(String mission) {
    return '\"$mission\" entregue.';
  }

  @override
  String resultFuelChip(int percent) {
    return '$percent% COMB.';
  }

  @override
  String get resultBadgeFlawless => 'IMPECÁVEL';

  @override
  String resultBadgeNewBest(String seconds) {
    return 'RECORDE −$seconds s';
  }

  @override
  String get resultBadgeBestFuel => 'MELHOR CONSUMO';

  @override
  String get resultNoteContinued => 'Voo continuado · máx. 2★';

  @override
  String get resultNoteCarriedWeapons =>
      'Armas trazidas usadas · máx. 2★ (as das caixas são grátis)';

  @override
  String resultNoteTrial(String item, int cost) {
    return 'Curtiu $item? Fique com ele na Garage por $cost 💰';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'Novo na Garage: $item ($cost 💰) e mais $more',
      one: 'Novo na Garage: $item ($cost 💰) e mais $more',
      zero: 'Novo na Garage: $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ exige $need% de combustível (você tinha $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ exige tempo abaixo de ${seconds}s';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ exige $need% de combustível (você tinha $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return 'Ranking de hoje · pilotos $tier';
  }

  @override
  String get resultDoubleCoins => 'Moedas em dobro';

  @override
  String get resultWatchAd => 'Assista a um anúncio';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · Expedições, sem anúncios · $price';
  }

  @override
  String get resultShare => 'Compartilhar';

  @override
  String get resultDone => 'Pronto';

  @override
  String get resultReplay => 'Jogar de novo';

  @override
  String get resultNextMission => 'Próxima missão';

  @override
  String get rewardPilotXp => 'XP de piloto';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return 'Conquistas ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count bônus',
      one: 'Mais 1 bônus',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => 'CASCO ROMPIDO';

  @override
  String get crashContinue => 'Continuar';

  @override
  String get crashContinueNote => 'Anúncio · de antes da batida · máx. 2★';

  @override
  String get crashChargeNote => 'Anúncio · abra caminho na marra · máx. 2★';

  @override
  String get crashRestart => 'Reiniciar';

  @override
  String get crashTryAgain => 'Tentar de novo';

  @override
  String get crashTryAgainNote => 'de logo antes da batida';

  @override
  String crashResumePad(int pad) {
    return 'Continuar · plataforma $pad';
  }

  @override
  String get crashMaxTwoStars => 'máx. 2★';

  @override
  String get crashRetry => 'De novo';

  @override
  String get rankUpPromoted => 'PROMOVIDO';

  @override
  String rankUpPromotionBonus(int coins) {
    return 'Bônus de promoção +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return 'Próxima: $rank com $xp XP';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return 'Próxima: $rank com $xp XP · $items';
  }

  @override
  String get rankUpFreeGear => 'Grátis · novo equipamento de reboque na Garage';

  @override
  String get rankUpFreeLook => 'Grátis · na sua Garage';

  @override
  String get rankUpFitted => 'INSTALADO';

  @override
  String get rankUpEquipped => 'EM USO';

  @override
  String get rankUpFitNow => 'Instalar já';

  @override
  String get rankUpUseNow => 'Usar já';

  @override
  String get rankUpContinue => 'Continuar';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonClose => 'Fechar';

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
      'Menus, controles e orientações. A história fica em inglês.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return 'Segue o celular: $language';
  }

  @override
  String get hudCountdownGo => 'JÁ';

  @override
  String hudReactorCritical(String time) {
    return 'REATOR CRÍTICO: FUJA  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return 'TORRETAS DESLIGADAS  ${seconds}s';
  }

  @override
  String get hudFuel => 'COMB.';

  @override
  String get hudLowFuel => 'COMB. BAIXO';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return 'mantenha ≥$fuel% comb. · faltam ${seconds}s';
  }

  @override
  String hudTargetTwo(int fuel) {
    return 'mantenha ≥$fuel% comb.';
  }

  @override
  String get hudTargetOne => 'entregue a carga';

  @override
  String get hudThrust => 'EMPUXO';

  @override
  String get hudFire => 'FOGO';

  @override
  String get hudTow => 'CABO';

  @override
  String get hudDrop => 'SOLTAR';

  @override
  String get hudSalvageSpinning => 'DESTROÇOS  ? ? ?';

  @override
  String get hudSalvageOpening => 'ABRINDO…';

  @override
  String get hudSalvageBoon => 'BÊNÇÃO';

  @override
  String get hudSalvageCurse => 'MALDIÇÃO';

  @override
  String get hudSalvageBoonInstant => 'BÊNÇÃO · NA HORA';

  @override
  String hudLeg(int leg, int count) {
    return 'Trecho $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'Despacho diário · $modifier';
  }

  @override
  String get markerTurret => 'TORRETA';

  @override
  String get markerFuel => '+COMB.';

  @override
  String get markerHook => 'ENGATE';

  @override
  String get markerLower => 'DESÇA ▼';

  @override
  String get markerPod => 'CÁPSULA';

  @override
  String get markerPad => 'PLATAF.';

  @override
  String get markerNoseUp => 'BICO P/ CIMA';

  @override
  String get markerLandBoth => 'POUSE OS DOIS';

  @override
  String get coachSteer => 'RUMO';

  @override
  String get coachThrustDetail => 'Segure para ligar o motor';

  @override
  String get coachSteerDesktop => 'Gire a nave';

  @override
  String get coachSteerTilt => 'Incline o celular como um volante para girar';

  @override
  String get coachSteerPoint => 'Arraste para onde o bico deve apontar';

  @override
  String get coachSteerDrag => 'Arraste para a esquerda ou direita para girar';

  @override
  String get coachFireDesktop => 'Derrube as torretas';

  @override
  String get coachFireTouch => 'Toque para derrubar as torretas';

  @override
  String coachFireCost(String percent) {
    return '$percent comb. / tiro';
  }

  @override
  String get coachCrateDesktop => 'Carregado. Atire com';

  @override
  String coachCrateTouch(String label) {
    return 'Carregado. Toque $label para atirar';
  }

  @override
  String get drillHoldLabel => 'PAIRE AQUI';

  @override
  String get drillHoldTower =>
      'Suba até o anel e segure ela ali. Dose o empuxo: toques curtos, não uma queima longa.';

  @override
  String get drillReachLabel => 'VOE AQUI';

  @override
  String get drillReachTower =>
      'Incline um pouco para o anel, não muito. Pouca inclinação, pouco empurrão. Nivele para parar.';

  @override
  String get drillLandLabel => 'POUSE AQUI';

  @override
  String get drillLandTower =>
      'Agora pouse ela no anel. Bico para cima, alivie, deixe assentar.';

  @override
  String get tipNoseDown =>
      'O bico apontava para baixo, então o motor te jogou na rocha. Mantenha o bico a menos de 1/4 de volta do alto.';

  @override
  String get tipHardLanding =>
      'Desceu rápido demais. Toques curtos de empuxo freiam a queda antes do chão.';

  @override
  String get tipWallHit =>
      'Bateu na rocha rápido demais. Toques lentos só raspam, então chegue com calma perto das paredes.';

  @override
  String get tipMachinery =>
      'Máquinas em movimento rompem o casco com qualquer toque. Espere a brecha.';

  @override
  String get tipShot =>
      'Um disparo de torreta te pegou. Atire primeiro ou fique fora da linha de visão dela.';

  @override
  String get tipMeltdown =>
      'O reator explodiu. Depois de destruir um reator, vá direto para a plataforma.';

  @override
  String get commsRouteArmed =>
      'Rota na sua tela. Pare em cada ⊕ vermelho e atire ao longo dos tracejados. Pontos vermelhos estão sob fogo.';

  @override
  String get commsStarRules =>
      'Estrelas: ★ entregue, ★★ poupe combustível, ★★★ poupe mais e vença o relógio. A meta fica sob a barra.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return 'Você está voando a $ship. $blurb';
  }

  @override
  String get commsCanister =>
      'Galão de combustível marcado. Passe por ele para encher o tanque.';

  @override
  String commsCameraTipTouch(String mode) {
    return 'Câmera: $mode. Pinça para zoom; mais em Pausa → Ajustes → Câmera.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'Câmera: $mode. Role para zoom; mais em Pausa → Ajustes → Câmera.';
  }

  @override
  String get commsDrillsSkipped =>
      'Já está bom. Vá engatar a cápsula: paire baixo sobre ela.';

  @override
  String get commsDrillsDone =>
      'Belo voo. Agora a cápsula: paire baixo sobre ela e o gancho pega.';

  @override
  String get commsNoseDown =>
      'Bico para baixo! O motor empurra para onde o bico aponta. Vire para cima antes de acelerar.';

  @override
  String get commsTiltFlat =>
      'Segure o celular em pé como um volante para pilotar inclinando.';

  @override
  String get commsScrapeHint =>
      'Os escudos aguentam toques lentos. Bata rápido na rocha e você cai.';

  @override
  String get commsTowTipDesktop =>
      'O cabo é seu: E solta a cápsula, Z e X recolhem e soltam o cabo.';

  @override
  String get commsTowTipTouch =>
      'O cabo é seu: toque em CABO para soltar a cápsula, arraste para mexer o cabo.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'Cápsula $pod entregue. Tanque cheio, progresso salvo aqui. Trecho $leg de $count: cápsula marcada.';
  }

  @override
  String get commsLeakPatched => 'Vazamento tapado. Boa.';

  @override
  String get commsBeeGone => 'A abelha foi embora. Bela sacudida.';

  @override
  String get commsCompactorEnding =>
      'O Compactor está passando. Você volta ao tamanho quando houver espaço.';

  @override
  String get commsOvershieldUsed => 'O Overshield segurou essa. Agora acabou.';

  @override
  String get shipsFitTooBig => 'Larga demais para estes túneis';

  @override
  String get shipsFitLowLift => 'Sem força para subir aqui';

  @override
  String get shipsFitLowFuel => 'Tanque pequeno para esta missão';

  @override
  String get shipsFitNeedsCannon => 'Precisa de canhão para as torretas';

  @override
  String get shipsFitParOnly => 'Habilitação: voe a nave habilitada';

  @override
  String get xpDailyChallenge => 'Desafio diário';

  @override
  String xpStreak(int days) {
    return 'Sequência ×$days';
  }

  @override
  String get xpFirstDelivery => 'Primeira entrega';

  @override
  String xpNewStars(int count) {
    return 'Estrelas novas ×$count';
  }

  @override
  String get xpRepeatDelivery => 'Entrega repetida';

  @override
  String get xpPersonalBest => 'Recorde pessoal';

  @override
  String get xpCleanFlight => 'Voo limpo';

  @override
  String get xpReplayLimit => 'Limite diário de XP em replays atingido';

  @override
  String get xpReactorEscape => 'Fuga do reator';

  @override
  String xpGrit(String curse) {
    return 'Garra: $curse';
  }

  @override
  String xpAchievement(String title) {
    return 'Conquista: $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · grátis em $rank';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · faltam $coins 💰';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return 'Garra ×$mul: $curse';
  }

  @override
  String get toastAceKicker => 'PINTURA CONQUISTADA · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return '#$rank no ranking $tier de hoje  ·  na Garage';
  }

  @override
  String get garageEarnedOnly => 'Conquistável';

  @override
  String get reminderChannelName => 'Lembretes de missão';

  @override
  String get reminderChannelDesc =>
      'Despacho diário, sequências e a próxima missão de socorro';

  @override
  String reminderStreakTitle(int days) {
    return 'Sequência de $days dias';
  }

  @override
  String get reminderStreakBodyA =>
      'O despacho de hoje mantém a sequência viva. Um voo.';

  @override
  String reminderStreakBodyB(int next) {
    return 'Um despacho hoje e a sequência chega a $next.';
  }

  @override
  String get reminderStalledRoute =>
      'Essa missão ainda está esperando, piloto. O guia de rota está pronto quando você estiver.';

  @override
  String get reminderStalledRetry =>
      'Essa missão ainda está esperando, piloto. Tanque cheio para mais uma tentativa.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrelas',
      one: '1 estrela',
    );
    return '$_temp0 para $place';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'Refaça uma missão concluída com menos combustível e $place se abre.';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'Um resultado melhor numa missão concluída e $place se abre.';
  }

  @override
  String get reminderGearTitle => 'Aviso do hangar';

  @override
  String reminderGearBodyA(String gear) {
    return 'Você tem moedas para: $gear. A Garage está guardando para você.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear está ao seu alcance. A Garage está guardando para você.';
  }

  @override
  String get reminderContractsTitle => 'Pedidos de socorro';

  @override
  String get reminderContractsBodyA =>
      'Três novos pedidos no quadro. XP bônus pelos três.';

  @override
  String get reminderContractsBodyB =>
      'Novos pedidos de socorro. Cumpra os três para ganhar um bônus.';

  @override
  String get reminderDailyTitle => 'Despacho diário';

  @override
  String get reminderDailyBodyA =>
      'Uma nova missão de socorro saiu. Um voo, só hoje.';

  @override
  String get reminderDailyBodyB =>
      'O despacho de hoje saiu: um voo, uma surpresa, só hoje.';

  @override
  String reminderExpeditionBody(String brief) {
    return 'Expedição: $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place está guardando sua próxima missão: $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'Os Narrows ainda precisam de pilotos. Em $place espera: $cargo.';
  }

  @override
  String get storySkip => 'Pular';

  @override
  String get storyNext => 'Próximo';

  @override
  String get storyContinue => 'Continuar';

  @override
  String storyChapter(int n) {
    return 'Capítulo $n';
  }

  @override
  String storyChapterComplete(int n) {
    return 'Capítulo $n concluído';
  }

  @override
  String get storyActTwo => 'Ato II';

  @override
  String get storyActTwoComplete => 'Ato II concluído';

  @override
  String get storyOperationLifeline => 'Operação Lifeline';

  @override
  String get dailyStandardRun => 'Voo padrão';

  @override
  String get dailyStandardRunDesc => 'Física normal.';

  @override
  String get dailyLowGravity => 'Gravidade baixa';

  @override
  String get dailyLowGravityDesc => 'Metade da gravidade: voo mais flutuante.';

  @override
  String get dailyHeavyHaul => 'Carga pesada';

  @override
  String get dailyHeavyHaulDesc => 'Mais gravidade: controle mais pesado.';

  @override
  String get dailyFuelCrisis => 'Crise de combustível';

  @override
  String get dailyFuelCrisisDesc => 'Consumo de combustível em dobro.';

  @override
  String get dailyFuelRich => 'Tanque farto';

  @override
  String get dailyFuelRichDesc => 'Metade do consumo de combustível.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return 'Hoje você voa: $ship.';
  }

  @override
  String get dailySalvageChaos => 'Caos dos destroços';

  @override
  String get dailySalvageChaosDesc =>
      'Três contêineres misteriosos. Bênção ou maldição: 50/50.';

  @override
  String get shipBlurbKestrel => 'Cargueiro padrão. Equilibrado e tolerante.';

  @override
  String get shipBlurbHopper => 'Batedor leve. Curvas rápidas, tanque pequeno.';

  @override
  String get shipBlurbMule =>
      'Carga pesada. Motor e tanque grandes, curva devagar.';

  @override
  String get shipBlurbSkate =>
      'Estabilizada. Se endireita sozinha quando você solta.';

  @override
  String get shipBlurbVector =>
      'Fly-by-wire. Anula a gravidade enquanto acelera.';

  @override
  String get shipBlurbTalon =>
      'Escolta armada. Canhão no bico, tiros gastam combustível.';

  @override
  String get gearBlurbRopeCable => 'Rígido e previsível. A referência.';

  @override
  String get gearBlurbRopeChain =>
      'Elos pesados acalmam o balanço, mas pesam na carga.';

  @override
  String get gearBlurbRopeBraided =>
      'Pega um pouco mais longe e cede em paradas bruscas; balança mais.';

  @override
  String get gearBlurbRopeEnergy =>
      'Pega a cápsula pairando. Elástico: quica nas paradas.';

  @override
  String get gearBlurbRopeNeon =>
      'Muito elástico: absorve trancos, estilinga a cápsula. Impreciso.';

  @override
  String get gearBlurbRopeTractor =>
      'Trava de longe, sem cabo. Gasta combustível; a rocha corta o feixe.';

  @override
  String get gearBlurbKitNone => 'A nave de fábrica.';

  @override
  String get gearBlurbKitGyro =>
      'Endireita a nave quando você solta. Gasta 6% mais combustível.';

  @override
  String get gearBlurbKitVerniers => 'Curva 25% mais rápido. Tanque 10% menor.';

  @override
  String get gearBlurbKitDampers =>
      'A deriva some: fácil parar e pairar. Mais lenta, 8% mais combustível.';

  @override
  String get weaponBlurbCannon =>
      'O canhão de bico da Talon. Cada tiro gasta combustível; derruba torretas e abate os projéteis delas, mas ricocheteia em rocha e máquinas.';

  @override
  String get weaponBlurbDemoCharge =>
      'Uma onda de choque ao redor da nave: destrói obstáculos e torretas ao alcance, desvia tiros e abre um buraco na rocha. Seu casco fica protegido; a cápsula é empurrada.';

  @override
  String get weaponBlurbGravityBomb =>
      'Solta pela barriga e deixada cair: segue a atração local (vento e poços a desviam) e explode no contato.';

  @override
  String get weaponBlurbMiningLaser =>
      'Segure para cortar. Um feixe curto do bico que abre túneis na rocha, corta máquinas e queima projéteis que o cruzam. A munição são segundos de feixe.';

  @override
  String get weaponBlurbSeeker =>
      'Trava na torreta, reator ou obstáculo à vista mais próximo e se guia sozinho até lá.';

  @override
  String get weaponBlurbFlak =>
      'Cinco projéteis em leque. Dá conta rápido de pêndulos e canhões-lapa, inútil contra rocha.';

  @override
  String get salvageQuipOvershield =>
      'Overshield ativo. Ele segura um golpe por você.';

  @override
  String get salvageBlurbOvershield =>
      'A próxima batida ou tiro em 10 s simplesmente ricocheteia.';

  @override
  String get salvageQuipTopOff =>
      'Tinha combustível extra aí. Tanque completado.';

  @override
  String get salvageBlurbTopOff => 'Um terço de tanque, na hora.';

  @override
  String get salvageQuipAfterburner =>
      'Kit de pós-combustor. Mais empuxo, mesmo combustível.';

  @override
  String get salvageBlurbAfterburner =>
      '40% mais empuxo por 8 s, sem gastar mais.';

  @override
  String get salvageQuipFuelSaver => 'Economizador ligado. Queime à vontade.';

  @override
  String get salvageBlurbFuelSaver => 'O motor não gasta nada por 10 s.';

  @override
  String get salvageQuipStealth => 'Campo furtivo. As armas não te veem.';

  @override
  String get salvageBlurbStealth =>
      'As torretas não conseguem te travar por 8 s.';

  @override
  String get salvageQuipCompactor =>
      'Compactor! Tamanho de bolso. Passe pelas frestas enquanto dura.';

  @override
  String get salvageBlurbCompactor =>
      'A nave encolhe para 70% por 15 s. Volta ao tamanho quando houver espaço.';

  @override
  String get salvageQuipChrono =>
      'Campo crono. Tudo fica mais lento. Sem pressa.';

  @override
  String get salvageBlurbChrono =>
      'A caverna roda a 60% da velocidade por 6 s.';

  @override
  String get salvageQuipAntiGrav => 'Bolha antigravidade. Leve como uma pena.';

  @override
  String get salvageBlurbAntiGrav =>
      'Metade da atração na nave e na cápsula por 10 s.';

  @override
  String salvageQuipLucky(int coins) {
    return 'Objetos de valor! Leve para casa: +$coins moedas na entrega.';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins moedas, pagas se você entregar.';
  }

  @override
  String get salvageQuipAmmoCache => 'Tem munição aí. Olhe seu botão FOGO.';

  @override
  String get salvageBlurbAmmoCache =>
      'Munição de uma arma aleatória para este voo.';

  @override
  String get salvageQuipSwarmSting =>
      'Era uma colmeia. Você está inchando. Gire para se livrar dela!';

  @override
  String get salvageBlurbSwarmSting =>
      'Uma abelha pica o casco: ele incha por 10 s. Girar espanta a abelha.';

  @override
  String get salvageQuipFuelLeak =>
      'Armadilha! Você está vazando combustível. Pouse para tapar.';

  @override
  String get salvageBlurbFuelLeak =>
      'Consumo em dobro por 8 s. Um pouso tapa o vazamento.';

  @override
  String get salvageQuipSporeTrip =>
      'Eram esporos. Tudo pode parecer… torto. Confie nos instrumentos.';

  @override
  String get salvageBlurbSporeTrip =>
      'Esporos alienígenas: a caverna ondula e cintila por 8 s.';

  @override
  String get salvageQuipCrossedWires =>
      'Curto-circuito! Esquerda é direita e direita é esquerda. Calma.';

  @override
  String get salvageBlurbCrossedWires =>
      'A direção se inverte por 5 s (nunca perto da plataforma).';

  @override
  String get salvageQuipSputter => 'Combustível sujo. O motor está tossindo.';

  @override
  String get salvageBlurbSputter =>
      'O motor falha por um instante a cada segundo, por 6 s.';

  @override
  String get salvageQuipBlackout => 'Apagão! Só o farol. Use o minimapa.';

  @override
  String get salvageBlurbBlackout => 'Só o farol ilumina a caverna por 8 s.';

  @override
  String get salvageQuipHiccups => 'O giroscópio está com soluço. Segura… hic!';

  @override
  String get salvageBlurbHiccups => 'O giroscópio sacode o bico por 6 s.';

  @override
  String get salvageQuipHeavyHeart =>
      'Algo entrou na cápsula. Agora ela pesa mais.';

  @override
  String get salvageBlurbHeavyHeart =>
      'A cápsula rebocada pesa 40% mais por 10 s.';

  @override
  String get salvageQuipFlareBeacon =>
      'Um sinalizador grudou no casco. Toda arma sabe onde você está!';

  @override
  String get salvageBlurbFlareBeacon =>
      'As torretas recarregam 50% mais rápido por 6 s.';

  @override
  String get seasonBlurbMidwinterAirlift =>
      'Mais contêineres, mais bênçãos, achados valiosos pagam em dobro.';

  @override
  String get seasonLineMidwinterAirlift =>
      'O Midwinter Airlift começou. Mais contêineres por aí, e achados valiosos pagam em dobro.';

  @override
  String get seasonBlurbRelicStorm =>
      'As relíquias aprontam: mais contêineres, mais maldições, Garra em dobro.';

  @override
  String get seasonLineRelicStorm =>
      'As cavernas zumbem forte. As relíquias acordam erradas. Traga uma maldição: a garra paga em dobro.';

  @override
  String get achDescFirstHaul => 'Conclua sua primeira missão.';

  @override
  String get achDescFuelMiser =>
      'Conclua uma missão com 85% ou mais de combustível.';

  @override
  String get achDescSpeedHauler =>
      'Conclua uma missão em menos de 30 segundos.';

  @override
  String get achDescNoScratch =>
      'Conclua 5 missões seguidas sem tentar de novo.';

  @override
  String get achDescPerfectPilot => 'Ganhe 3 estrelas em todas as missões.';

  @override
  String get achDescLevel10 => 'Chegue à missão 10.';

  @override
  String get achDescLevel20 => 'Conclua todas as missões.';

  @override
  String get achDescDailyPilot => 'Conclua um desafio diário.';

  @override
  String get achDescCargoSwinger =>
      'Engate a carga e gire-a 360° antes de pousar.';

  @override
  String get achDescRankCommercial => 'Tire sua licença de Commercial Pilot.';

  @override
  String get achDescRankCaptain => 'Chegue a Captain.';

  @override
  String get achDescRankChief => 'Chegue ao topo da carreira de piloto.';

  @override
  String get achDescFullManifest =>
      'Conclua todos os pedidos de socorro de um dia.';

  @override
  String get achDescWeekOnDuty => 'Conclua o desafio diário 7 dias seguidos.';

  @override
  String get achDescCenturyHauler => 'Entregue 100 cargas.';

  @override
  String get achDescFleetQualified =>
      'Tenha a habilitação de tipo de todas as naves.';

  @override
  String get achDescOffType =>
      'Ganhe 3 estrelas numa missão com outra nave que não a indicada.';

  @override
  String get achDescStormRider => 'Ganhe 3 estrelas numa missão com vento.';

  @override
  String get achDescOrbitalMechanic =>
      'Ganhe 3 estrelas numa missão com um poço de gravidade.';

  @override
  String get achDescHeavyLifter => 'Entregue carga com 1,5 g ou mais.';

  @override
  String get achDescTestPilot => 'Conclua um desafio diário de Test Flight.';

  @override
  String get achDescWeaponsHot => 'Destrua sua primeira torreta de defesa.';

  @override
  String get achDescMeltdownEscape =>
      'Destrua um núcleo de reator e entregue antes que ele exploda.';

  @override
  String get achDescHoldFire =>
      'Entregue numa missão defendida com uma nave armada sem dar um tiro.';

  @override
  String get achDescHotRefuel => 'Pegue 10 galões de combustível em voo.';

  @override
  String get achDescOpenedTheBox => 'Abra seu primeiro contêiner misterioso.';

  @override
  String get achDescGambler => 'Abra 50 contêineres misteriosos.';

  @override
  String get achDescGhostProtocol =>
      'Cruze a mira de uma torreta sob um Stealth Field.';

  @override
  String get achDescBeeLieveIt => 'Entregue ainda inchado por um Swarm Sting.';

  @override
  String get achDescBadTrip => 'Entregue durante um Spore Trip.';

  @override
  String get achDescShakeItOff =>
      'Gire para tirar a abelha de um Swarm Sting antes que passe.';

  @override
  String get achDescClover => 'Abra três bênçãos seguidas.';

  @override
  String get achDescSalvageCollector =>
      'Encontre todos os efeitos dos destroços (veja o Diário de bordo).';

  @override
  String get achDescFlawlessWorld =>
      'Voe todas as missões de um mundo sem falhas: 3 estrelas e nenhum arranhão.';

  @override
  String get rankPerkStudent => 'Boas-vindas a bordo';

  @override
  String get rankPerkPrivate => 'Asas de prata';

  @override
  String get rankPerkCommercial => '+5% de moedas · Pedidos de socorro';

  @override
  String get rankPerkSecondOfficer => 'Equipamento de reboque Long Line';

  @override
  String get rankPerkFirstOfficer => '+10% de moedas · Pintura Carbon';

  @override
  String get rankPerkSeniorFirstOfficer => 'Chama Afterburner';

  @override
  String get rankPerkCaptain => '+15% de moedas · Pintura Captain\'s Gold Trim';

  @override
  String get rankPerkSeniorCaptain => 'Estrela de comando';

  @override
  String get rankPerkTrainingCaptain => 'Louros de instrutor';

  @override
  String get rankPerkChiefPilot => '+20% de moedas · Chama Aurora';

  @override
  String get looksEarnHowDispatchAce =>
      'Termine no top 10 de um placar do Despacho diário';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item não está à venda. Para ganhar: $how.';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · $fuel% de combustível restante';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return 'Despacho diário de Narrow Haul (pilotos $tier): entregue em $result.$extra Consegue superar? $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Entregue em \"$mission\" ($world) no Narrow Haul: $result.$extra $url';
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
    return 'Levei $cargo por \"$mission\" ($world) no Narrow Haul: $result.$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return 'Despacho diário · pilotos $tier';
  }

  @override
  String get shareCardTime => 'TEMPO';

  @override
  String get shareCardFuelLeft => 'COMB. RESTANTE';

  @override
  String get shareCardTagline => 'Consegue superar?';

  @override
  String get shareCardStart => 'PARTIDA';
}
