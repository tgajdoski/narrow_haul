// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsCockpit => '조종석';

  @override
  String get settingsAccountInfo => '계정 및 정보';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => '효과음';

  @override
  String get settingsMusic => '음악';

  @override
  String get settingsVibration => '진동';

  @override
  String get settingsVibrationBlurb => '충돌, 착륙, 견인줄 연결 시';

  @override
  String get settingsReminders => '알림';

  @override
  String get settingsRemindersBlurb => '일일 출동과 다음 비행, 하루 최대 한 번';

  @override
  String get settingsRemindersBlocked =>
      'Narrow Haul 알림이 꺼져 있어요. 휴대폰 설정에서 켜 주세요.';

  @override
  String get settingsLeftHanded => '왼손잡이 조작';

  @override
  String get settingsLeftHandedBlurb => '추진은 왼쪽, 조향은 오른쪽';

  @override
  String get settingsMinimap => '미니맵';

  @override
  String get settingsSteerWith => '조향 방식';

  @override
  String get settingsSteerTilt => '기울이기';

  @override
  String get settingsSteerTiltBlurb => '휴대폰을 핸들처럼 기울여요, 화면 스틱 없음';

  @override
  String get settingsJoystick => '조이스틱';

  @override
  String get settingsSteerJoystickBlurb => '화면의 스틱';

  @override
  String get settingsSteerClassic => '클래식';

  @override
  String get settingsSteerClassicBlurb => '한 가지 속도, 스틱 끝까지 = 기체 회전 속도';

  @override
  String get settingsSteerTwoSpeed => '2단 속도';

  @override
  String get settingsSteerTwoSpeedBlurb => '안쪽은 정밀하게, 금색 눈금을 넘으면 빠르게';

  @override
  String get settingsSteerSmooth => '부드럽게';

  @override
  String get settingsSteerSmoothBlurb => '관성이 있는 2단 속도, 천천히 시작하고 멈춰요';

  @override
  String get settingsSteerAgile => '민첩';

  @override
  String get settingsSteerAgileBlurb => '어디서나 빠르게: 스틱 절반 = 기체 회전 속도';

  @override
  String get settingsSteerPoint => '지향';

  @override
  String get settingsSteerPointBlurb => '스틱을 가리킨 방향으로 기수가 돌아요';

  @override
  String get settingsTiltMode => '기울이기 모드';

  @override
  String get settingsTiltAngle => '각도';

  @override
  String get settingsTiltAngleBlurb => '기수가 휴대폰 기울기를 따라가요';

  @override
  String get settingsTiltSpeed => '속도';

  @override
  String get settingsTiltSpeedBlurb => '기울여서 회전, 스틱처럼';

  @override
  String get settingsTiltSensitivity => '기울이기 감도';

  @override
  String get settingsTiltLow => '낮음';

  @override
  String get settingsTiltLowBlurb => '더 많이 기울여야 회전해요';

  @override
  String get settingsTiltNormal => '보통';

  @override
  String get settingsTiltNormalBlurb => '살짝 기울여도 기수가 돌아요';

  @override
  String get settingsTiltHigh => '높음';

  @override
  String get settingsTiltHighBlurb => '아주 조금만 기울여도 돌아요';

  @override
  String get settingsCamera => '카메라';

  @override
  String get settingsCameraDynamic => '다이내믹';

  @override
  String get settingsCameraDynamicBlurb => '빠르면 멀리, 손을 떼면 가까이';

  @override
  String get settingsCameraLookAhead => '전방 주시';

  @override
  String get settingsCameraLookAheadBlurb => '비행 방향을 앞서 보고, 견인 중엔 넓게';

  @override
  String get settingsCameraCentred => '중앙 고정';

  @override
  String get settingsCameraCentredBlurb => '기체에 고정, 줌 없음';

  @override
  String get settingsCameraWide => '광각';

  @override
  String get settingsCameraWideBlurb => '동굴을 더 넓게, 기체는 작게';

  @override
  String get settingsCameraClassic => '클래식';

  @override
  String get settingsCameraClassicBlurb => '고정 화면, 화면 끝에서만 스크롤';

  @override
  String get settingsZoom => '줌';

  @override
  String get settingsZoomBlurb => '비행 중 두 손가락으로 핀치 (마우스 휠 또는 + / −)';

  @override
  String get settingsZoomBlurbReset => '탭하면 초기화 · 비행 중 두 손가락으로 핀치';

  @override
  String get settingsPrivacyPolicy => '개인정보 처리방침';

  @override
  String get settingsSupport => '지원';

  @override
  String get settingsFeedback => '의견 · 아이디어 보내기';

  @override
  String get settingsCredits => '크레딧 · Approved by';

  @override
  String get settingsLicenses => '오픈소스 라이선스';

  @override
  String get settingsResetProgress => '진행 상황 초기화';

  @override
  String get settingsResetTitle => '진행 상황을 초기화할까요?';

  @override
  String get settingsResetButton => '초기화';

  @override
  String get settingsResetBody =>
      '별, 기록, 계급, 코인, 업적, 정비고 아이템이 모두 지워져요. 구매 항목(광고 제거, Supporter Livery), Dispatch Ace 도색, 설정은 유지돼요. 되돌릴 수 없어요.';

  @override
  String settingsGamesAchievements(String platform) {
    return '$platform 업적';
  }

  @override
  String get settingsGamesAchievementsBlurb => '진행 상황이 클라우드에 저장돼요';

  @override
  String get settingsStarLeaderboard => '별 순위표';

  @override
  String settingsGamesSignIn(String platform) {
    return '$platform 로그인';
  }

  @override
  String get settingsGamesSignInBlurb => '클라우드 저장, 업적, 순위표';

  @override
  String get pausePaused => '일시정지';

  @override
  String get pauseResume => '계속';

  @override
  String get pauseRestart => '재시작';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb => '모든 원정, 임무 사이 광고 없음. 영구 소장.';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰 (Full Game은 이미 보유 중)';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb =>
      '지금의 모든 기체, 앞으로 나올 모든 기체. 각 기체는 플레이로도 얻을 수 있어요.';

  @override
  String get storeAdsRemoved => '광고 제거됨';

  @override
  String get storeThanksSupporting => 'Narrow Haul을 응원해 주셔서 감사해요!';

  @override
  String storeAdFreeUntil(String date) {
    return '$date까지 광고 없음';
  }

  @override
  String get storeThanksSupport => '응원해 주셔서 감사해요!';

  @override
  String get storeRestore => '구매 복원';

  @override
  String get storeResetDev => '구매 초기화 (개발용)';

  @override
  String get storeResetDevBlurb => '이 기기의 테스트 구매 기록 삭제';

  @override
  String get storePrivacyOptions => '개인정보 옵션';

  @override
  String get storePrivacyOptionsBlurb => '광고 동의 선택 변경';

  @override
  String get storePending => '구매 대기 중: 스토어가 승인하면 바로 잠금 해제돼요.';

  @override
  String get storeNeedsConnection => '구매하려면 인터넷 연결이 필요해요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack이(가) 무기고에 도착했어요: $items';
  }

  @override
  String get storeAmmoFallback => '탄약';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass 활성화: 모든 기체가 격납고에 있어요. 감사해요!';

  @override
  String storeSupporterDelivered(int coins) {
    return '응원해 주셔서 감사해요! 모든 원정이 열리고 광고가 사라졌으며, Supporter Livery와 $coins 💰를 받았어요.';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game 잠금 해제: 모든 원정이 열리고 광고가 사라졌어요. 감사해요!';

  @override
  String get storeRestoreFailed => '스토어에 연결할 수 없어요. 연결을 확인하고 다시 시도해 주세요.';

  @override
  String get storeRestoreNone => '이 계정에 복원할 구매 내역이 없어요.';

  @override
  String get storeRestored => '구매를 복원했어요.';

  @override
  String get routeShowRoute => '경로 보기';

  @override
  String get routeWatchDemo => '데모 보기';

  @override
  String get routeGuidedCap => '가이드 비행은 최대 2★까지 받을 수 있어요';

  @override
  String get routeDemoFlight => '데모 비행';

  @override
  String get routeFlyItYourself => '직접 비행하기';

  @override
  String get routeTakeControls => '조종 넘겨받기';

  @override
  String get routeGuide => '경로 가이드';

  @override
  String get routeGuideBlurb => '가이드 비행은 최대 2★';

  @override
  String get routeRaceMyBest => '내 기록과 경주';

  @override
  String get routeRaceBlurbNone => '최고 비행을 금색 유령으로';

  @override
  String routeRaceBlurb(String time) {
    return '금색 유령 · $time · 별에 영향 없음';
  }

  @override
  String miscNoMailApp(String email) {
    return '메일 앱이 없어요. $email(으)로 보내 주세요';
  }

  @override
  String get miscCopy => '복사';

  @override
  String get miscReminderTitle => '무전 호출';

  @override
  String get miscReminderNotNow => '나중에';

  @override
  String get miscReminderYes => '네, 불러 주세요';

  @override
  String get miscReminderBody =>
      '일일 출동이 올라오거나 구호 비행이 기다릴 때 OPS가 호출할까요? 하루 최대 한 번, 비행 중에는 절대 안 불러요. 설정에서 끌 수 있어요.';

  @override
  String get miscLicensesBack => '라이선스';

  @override
  String get miscLoading => '로딩 중…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '패키지 $count개',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk. 오픈소스 소프트웨어로 만들었어요. 만들어 주신 모든 분께 감사드려요.';

  @override
  String get miscLicensesGame => '게임';

  @override
  String get miscAchievementUnlocked => '업적 달성';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APPROVED BY';

  @override
  String get miscCopiedToClipboard => '클립보드에 복사했어요';

  @override
  String get menuTagline => '심우주 화물 견인';

  @override
  String get menuLaunch => '출격';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => '일일';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => '일일 ✓';

  @override
  String get menuMissions => '임무';

  @override
  String get menuGarage => '정비고';

  @override
  String get menuGarageSubtitle => '장비 · 무기고';

  @override
  String menuGarageNotFitted(String item) {
    return '$item 미장착';
  }

  @override
  String menuGarageNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'NEW $count',
    );
    return '$_temp0';
  }

  @override
  String get menuGarageFit => '장착';

  @override
  String get menuLogbook => '비행 일지';

  @override
  String get menuAwards => '업적';

  @override
  String get menuSettingsSubtitle => '사운드 · 조작';

  @override
  String get menuReliefRequests => '구호 요청';

  @override
  String contractRewardDone(int xp, int coins) {
    return '+$xp XP · $coins 💰';
  }

  @override
  String contractRewardProgress(int progress, int target, int xp, int coins) {
    return '$progress/$target · $xp XP · $coins 💰';
  }

  @override
  String get contractAllDoneToday => '오늘 요청은 모두 완료. 내일 새 의뢰가 와요.';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$world에서 화물 $count개 배송',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연료 $fuel% 이상 남기고 $count번 착륙',
      one: '연료 $fuel% 이상 남기고 착륙',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '충돌 없이 $count번 배송',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => '개인 최고 기록 경신';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 별 $count개 획득',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return '$seconds초 안에 배송';
  }

  @override
  String get contractDailyChallenge => '오늘의 일일 도전 완료';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '포탑 $count개 파괴 후 배송',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '미스터리 상자를 열고 배송, $count번',
      one: '미스터리 상자를 열고 배송',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery => '인양품 저주를 받은 채 배송';

  @override
  String contractXpLine(String task) {
    return '의뢰: $task';
  }

  @override
  String get contractAllDoneXp => '모든 의뢰 완료';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$world까지 $stars★';
  }

  @override
  String goalStarsLeft(int stars) {
    return '남은 별 $stars★';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '완벽한 비행 $count번 남음',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => '모든 임무 완벽 달성';

  @override
  String get mapTitle => '임무';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'Test Flight: 다른 기체';

  @override
  String factsNewShip(String ship) {
    return '$ship · 새 기체';
  }

  @override
  String get factsZeroG => '무중력';

  @override
  String factsHeavyGravity(String g) {
    return '강한 중력 $g g';
  }

  @override
  String factsLightGravity(String g) {
    return '약한 중력 $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return '연료 소모 ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return '연료 지속 ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return '무거운 화물 ×$mul';
  }

  @override
  String get factsIcyWalls => '얼음 벽';

  @override
  String get factsGustingWind => '돌풍';

  @override
  String get factsWind => '바람';

  @override
  String get factsZeroGPocket => '무중력 구역';

  @override
  String get factsSidewaysGravity => '옆으로 당기는 중력';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '중력정 $count개',
      one: '중력정',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '움직이는 장애물 $count개',
      one: '움직이는 장애물',
    );
    return '$_temp0';
  }

  @override
  String factsTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '포탑 $count개',
      one: '포탑',
    );
    return '$_temp0';
  }

  @override
  String get factsReactor => '반응로';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연료통 $count개',
      one: '연료통',
    );
    return '$_temp0';
  }

  @override
  String factsStar3Target(int fuel, String time) {
    return '연료 ≥ $fuel% · ≤ $time';
  }

  @override
  String factsStar2Target(int fuel) {
    return '연료 ≥ $fuel%';
  }

  @override
  String get briefingChapterDone => '브리핑';

  @override
  String briefingDispatchLine(String tier, String next) {
    return '오늘 모든 $tier 조종사가 이 임무를 비행해요 · 다음 출동까지 $next';
  }

  @override
  String briefingHoursMinutes(int h, int m) {
    return '$h시간 $m분';
  }

  @override
  String briefingMinutes(int m) {
    return '$m분';
  }

  @override
  String briefingDailyTitle(String modifier) {
    return '일일 · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return '임무 $number · $world';
  }

  @override
  String get briefingTestFlightNote => '오늘은 다른 기체로 비행해요.';

  @override
  String briefingBest(String time) {
    return '최고 $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return '최고 $time · 연료 $fuel%';
  }

  @override
  String get briefingFullGameNote =>
      'Full Game에 포함: 한 번 구매로 모든 원정 영구 소장, 광고 없음.';

  @override
  String briefingRaceMyBest(String time) {
    return '내 기록과 경주 · $time';
  }

  @override
  String get briefingRaceMyBestOff => '내 기록과 경주 · 끔';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · 연속 +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · 오늘 첫 클리어';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => '모든 원정 · 광고 없음';

  @override
  String get briefingFlyPreviousFirst => '이전 원정을 먼저 비행';

  @override
  String get briefingLaunch => '출격';

  @override
  String get briefingWithRoute => '경로와 함께';

  @override
  String get briefingWithRouteSub => '최대 2★';

  @override
  String briefingShipPar(String ship) {
    return '$ship · 기준';
  }

  @override
  String briefingShipChip(String ship) {
    return '$ship  ▾';
  }

  @override
  String briefingShipChipNew(String ship) {
    return '$ship · 신규  ▾';
  }

  @override
  String get briefingShipNotOwned => '격납고에 없음';

  @override
  String get briefingGetMoreShips => '기체 더 얻기…';

  @override
  String briefingOwnGearOne(String item) {
    return '$item 보유 중: 미장착';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '장착하지 않은 장비 $count개 보유 중',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return '장비: $rope · $kit';
  }

  @override
  String get briefingFitGear => '장비 장착';

  @override
  String get briefingGarage => '정비고';

  @override
  String get awardsTitle => '업적';

  @override
  String get logbookTitle => '조종사 비행 일지';

  @override
  String get logbookFlightHours => '비행 시간';

  @override
  String logbookHoursValue(String hours) {
    return '$hours시간';
  }

  @override
  String get logbookFlights => '비행';

  @override
  String get logbookDeliveries => '배송';

  @override
  String get logbookCrashes => '충돌';

  @override
  String get logbookFuelBurned => '연료 소모량';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => '별';

  @override
  String get logbookTotalXp => '총 XP';

  @override
  String get logbookDailyStreak => '일일 연속';

  @override
  String get logbookFlightRecord => '비행 기록';

  @override
  String logbookMissionLog(int read, int total) {
    return '임무 기록  $read/$total';
  }

  @override
  String get logbookTypeRatings => '기종 자격';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return '유물 도감  $found/$total';
  }

  @override
  String get logbookIdeasTitle => '아이디어나 문제가 있나요?';

  @override
  String get logbookIdeasBody => '고칠 점이나 다음에 보고 싶은 것을 개발자에게 알려 주세요.';

  @override
  String get logbookWriteToUs => '메일 보내기';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ 자격 있음';

  @override
  String get logbookNotRated => '자격 없음';

  @override
  String get logbookUndiscoveredBoon => '아직 발견하지 못한 축복.';

  @override
  String get logbookUndiscoveredCurse => '아직 발견하지 못한 저주.';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  다음: $rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  다음: ★$stars';
  }

  @override
  String get garageTitle => '정비고';

  @override
  String get garageTabShips => '기체';

  @override
  String get garageTabLiveries => '도색';

  @override
  String get garageTabTowGear => '견인 장비';

  @override
  String get garageTabHandling => '조종';

  @override
  String get garageTabPlumes => '배기 불꽃';

  @override
  String get garageTabArmory => '무기고';

  @override
  String get garageCaptionShips =>
      '기체마다 비행 특성이 달라요 · 보유한 기체는 맞는 곳 어디서든 비행 · 별은 공정하게 (연료는 항속거리로 환산)';

  @override
  String get garageCaptionLooks => '외형 전용 · 비행에 영향 없음';

  @override
  String get garageCaptionRopes =>
      '사이드그레이드: 견인줄마다 장점 하나와 약점 하나 · ▲▼ 지금 쓰는 장비와 비교';

  @override
  String get garageCaptionKits =>
      '사이드그레이드: 쉬운 조종, 대신 연료나 탱크를 희생 · ▲▼ 지금 쓰는 장비와 비교';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item은(는) $rank 계급에서 무료 — $xp XP 남음. 임무를 비행해 XP를 모으세요.';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return '$item에 💰 $coins이(가) 더 필요해요. 별과 진급으로 코인을 받아요.';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · 미리보기';
  }

  @override
  String get garageBuyFit => '구매 후 장착';

  @override
  String get garageBuyWear => '구매 후 적용';

  @override
  String garageBuyPrice(int cost) {
    return '구매 · $cost 💰';
  }

  @override
  String get garageLookNote => '새 외형이에요. 비행 방식은 바뀌지 않아요.';

  @override
  String garageBalanceGear(int coins, int left) {
    return '보유 $coins 💰 · 구매 후 $left 💰 남음. 보유한 장비로 언제든 바꿀 수 있어요.';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return '보유 $coins 💰 · 구매 후 $left 💰 남음. 외형은 언제든 바꿀 수 있어요.';
  }

  @override
  String get garageTry => '체험';

  @override
  String get garageOnTrial => '체험 중 · 다음 레벨';

  @override
  String garageOwnItFor(int cost) {
    return '$cost 💰에 소장';
  }

  @override
  String get garageFitted => '장착됨';

  @override
  String get garageEquipped => '적용됨';

  @override
  String get garageFit => '장착';

  @override
  String get garageUse => '적용';

  @override
  String get garageOwned => '보유';

  @override
  String garageFreeXpToGo(int xp) {
    return '무료 · $xp XP 남음';
  }

  @override
  String garageNeedMore(int coins) {
    return '$coins 더 필요';
  }

  @override
  String get garageRibbonNew => 'NEW';

  @override
  String get garageRibbonAffordable => '구매 가능';

  @override
  String get garageRibbonNotFitted => '미장착';

  @override
  String get shipsTraitCannon => '기관포';

  @override
  String get shipsTraitHoverAssist => '호버 보조';

  @override
  String get shipsTraitAutoLevels => '자동 수평';

  @override
  String get shipsTraitLongWinch => '긴 윈치';

  @override
  String get shipsTraitCompactHull => '소형 선체';

  @override
  String get shipsTraitAllRounder => '만능형';

  @override
  String get shipsMissionShip => '임무 기체';

  @override
  String get shipsMissionShipBlurb => '각 임무는 그 임무에 맞춰진 기체로 비행해요.';

  @override
  String get shipsDefault => '기본';

  @override
  String get shipsFly => '선택';

  @override
  String get shipsTypeRated => '자격 취득';

  @override
  String get shipsStock => '기본 지급';

  @override
  String shipsOrEarn(String world) {
    return '또는 획득: $world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '임무 $total개 중 $count개 비행 가능',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return '$ship 얻기';
  }

  @override
  String get shipsNotNow => '나중에';

  @override
  String shipsFreeRating(String world) {
    return '무료: $world의 첫 임무인 기종 자격 비행을 마치세요. 또는 지금 바로 얻어 맞는 모든 임무에서 비행하세요.';
  }

  @override
  String shipsNeedMore(int coins) {
    return '💰 $coins 더 필요';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · 모든 기체 · $price';
  }

  @override
  String get statsLift => '양력';

  @override
  String get statsTurn => '회전';

  @override
  String get statsRange => '항속';

  @override
  String get statsSteady => '안정';

  @override
  String get statsSmall => '소형';

  @override
  String get statsReach => '사거리';

  @override
  String get statsGive => '탄성';

  @override
  String get statsFuel => '연비';

  @override
  String get statsPower => '위력';

  @override
  String get statsMining => '채굴';

  @override
  String get statsAim => '정확도';

  @override
  String get armoryIntro =>
      '일부 레벨에는 보급 상자가 나와요: 그 탄약은 무료이고 3★도 가능해요. 여기서 챙긴 탄약은 모든 레벨에서 쓸 수 있지만(일일 제외), 그 비행은 최대 2★이에요.';

  @override
  String get armoryNone => '없음';

  @override
  String get armoryAmmoPacks => '탄약 팩';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => '임무 완료';

  @override
  String get resultChallengeComplete => '도전 완료';

  @override
  String resultDelivered(String mission) {
    return '\"$mission\" 배송 완료.';
  }

  @override
  String resultFuelChip(int percent) {
    return '연료 $percent%';
  }

  @override
  String get resultBadgeFlawless => '완벽';

  @override
  String resultBadgeNewBest(String seconds) {
    return '신기록 −$seconds초';
  }

  @override
  String get resultBadgeBestFuel => '최고 연료';

  @override
  String get resultNoteContinued => '이어서 비행 · 최대 2★';

  @override
  String get resultNoteCarriedWeapons => '가져온 무기 사용 · 최대 2★ (상자에서 얻은 건 무료)';

  @override
  String resultNoteTrial(String item, int cost) {
    return '$item 마음에 드세요? 정비고에서 $cost 💰에 소장하세요';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: '정비고 신규: $item ($cost 💰) 외 $more개',
      zero: '정비고 신규: $item ($cost 💰)',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★에는 연료 $need%가 남아야 해요 (남은 연료 $had%)';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★에는 $seconds초 미만이 필요해요';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★에는 연료 $need%가 남아야 해요 (남은 연료 $had%)';
  }

  @override
  String resultDailyBoard(String tier) {
    return '오늘의 순위표 · $tier 조종사';
  }

  @override
  String get resultDoubleCoins => '코인 2배';

  @override
  String get resultWatchAd => '광고 보기';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · 원정, 광고 없음 · $price';
  }

  @override
  String get resultShare => '공유';

  @override
  String get resultDone => '완료';

  @override
  String get resultReplay => '다시 비행';

  @override
  String get resultNextMission => '다음 임무';

  @override
  String get rewardPilotXp => '조종사 XP';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return '업적 ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보너스 $count개 더',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => '선체 파손';

  @override
  String get crashContinue => '이어하기';

  @override
  String get crashContinueNote => '광고 · 충돌 직전부터 · 최대 2★';

  @override
  String get crashChargeNote => '광고 · 폭파해서 길 뚫기 · 최대 2★';

  @override
  String get crashRestart => '재시작';

  @override
  String get crashTryAgain => '다시 시도';

  @override
  String get crashTryAgainNote => '충돌 직전부터';

  @override
  String crashResumePad(int pad) {
    return '이어하기 · 패드 $pad';
  }

  @override
  String get crashMaxTwoStars => '최대 2★';

  @override
  String get crashRetry => '재도전';

  @override
  String get rankUpPromoted => '진급';

  @override
  String rankUpPromotionBonus(int coins) {
    return '진급 보너스 +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return '다음: $rank ($xp XP)';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return '다음: $rank ($xp XP) · $items';
  }

  @override
  String get rankUpFreeGear => '무료 · 정비고에 새 견인 장비';

  @override
  String get rankUpFreeLook => '무료 · 정비고에 있어요';

  @override
  String get rankUpFitted => '장착됨';

  @override
  String get rankUpEquipped => '적용됨';

  @override
  String get rankUpFitNow => '지금 장착';

  @override
  String get rankUpUseNow => '지금 적용';

  @override
  String get rankUpContinue => '계속';

  @override
  String get commonBack => '뒤로';

  @override
  String get commonClose => '닫기';

  @override
  String get commonCancel => '취소';

  @override
  String get commonOk => '확인';

  @override
  String get commonHangar => '격납고';

  @override
  String get commonPause => '일시정지';

  @override
  String get commonSettings => '설정';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템';

  @override
  String get settingsLanguageBlurb => '메뉴, 조작, 안내. 스토리는 영어로 나와요.';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return '휴대폰 설정 따름: $language';
  }

  @override
  String get hudCountdownGo => 'GO';

  @override
  String hudReactorCritical(String time) {
    return '반응로 임계 — 탈출  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return '포탑 정지  $seconds초';
  }

  @override
  String get hudFuel => '연료';

  @override
  String get hudLowFuel => '연료 부족';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return '연료 ≥$fuel% 유지 · $seconds초 남음';
  }

  @override
  String hudTargetTwo(int fuel) {
    return '연료 ≥$fuel% 유지';
  }

  @override
  String get hudTargetOne => '화물을 배송하세요';

  @override
  String get hudThrust => '추진';

  @override
  String get hudFire => '발사';

  @override
  String get hudTow => '견인';

  @override
  String get hudDrop => '놓기';

  @override
  String get hudSalvageSpinning => '인양품  ? ? ?';

  @override
  String get hudSalvageOpening => '여는 중…';

  @override
  String get hudSalvageBoon => '축복';

  @override
  String get hudSalvageCurse => '저주';

  @override
  String get hudSalvageBoonInstant => '축복 · 즉시';

  @override
  String hudLeg(int leg, int count) {
    return '구간 $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return '일일 출동 · $modifier';
  }

  @override
  String get markerTurret => '포탑';

  @override
  String get markerFuel => '+연료';

  @override
  String get markerHook => '연결';

  @override
  String get markerLower => '내리기 ▼';

  @override
  String get markerPod => '포드';

  @override
  String get markerPad => '패드';

  @override
  String get markerNoseUp => '기수 올려';

  @override
  String get markerLandBoth => '둘 다 착륙';

  @override
  String get coachSteer => '조향';

  @override
  String get coachThrustDetail => '누르고 있으면 엔진 점화';

  @override
  String get coachSteerDesktop => '기체 회전';

  @override
  String get coachSteerTilt => '휴대폰을 핸들처럼 기울여 회전';

  @override
  String get coachSteerPoint => '기수가 향할 쪽으로 드래그';

  @override
  String get coachSteerDrag => '좌우로 드래그해 회전';

  @override
  String get coachFireDesktop => '포탑 파괴';

  @override
  String get coachFireTouch => '탭해서 포탑 파괴';

  @override
  String coachFireCost(String percent) {
    return '발당 연료 $percent';
  }

  @override
  String get coachCrateDesktop => '장전 완료. 발사 키';

  @override
  String coachCrateTouch(String label) {
    return '장전 완료. $label을(를) 탭해 발사';
  }

  @override
  String get drillHoldLabel => '여기서 정지';

  @override
  String get drillHoldTower => '링 안으로 올라가 그대로 버티세요. 추진은 길게 말고 짧게 톡톡.';

  @override
  String get drillReachLabel => '여기로 비행';

  @override
  String get drillReachTower => '링 쪽으로 살짝만 기울이세요. 작게 기울이고 작게 밀기. 멈추려면 수평으로.';

  @override
  String get drillLandLabel => '착륙';

  @override
  String get drillLandTower => '이제 링 안에 내려앉으세요. 기수는 위로, 추진을 줄이고 천천히 앉히세요.';

  @override
  String get tipNoseDown =>
      '기수가 아래를 향해 엔진이 기체를 바위로 밀었어요. 기수를 위쪽에서 90° 이내로 유지하세요.';

  @override
  String get tipHardLanding => '너무 빨리 내려왔어요. 바닥에 닿기 전에 짧게 추진해 낙하 속도를 줄이세요.';

  @override
  String get tipWallHit => '바위에 너무 빨리 부딪혔어요. 천천히 닿으면 긁히기만 하니 벽 근처에선 살살.';

  @override
  String get tipMachinery => '움직이는 기계는 살짝만 닿아도 선체가 부서져요. 틈이 열릴 때를 기다리세요.';

  @override
  String get tipShot => '포탑 포탄에 맞았어요. 먼저 쏘거나 사선 밖에 머무르세요.';

  @override
  String get tipMeltdown => '반응로가 폭발했어요. 반응로를 파괴하면 곧장 패드로 가세요.';

  @override
  String get commsRouteArmed =>
      '화면에 경로가 떠 있다. 빨간 ⊕마다 멈추고 점선을 따라 사격. 빨간 점은 사정권이다.';

  @override
  String get commsStarRules =>
      '별: ★ 배송, ★★ 연료 절약, ★★★ 더 절약하고 시간 안에. 목표는 연료 게이지 아래에 있다.';

  @override
  String commsShipIntro(String ship, String blurb) {
    return '$ship에 탑승했다. $blurb';
  }

  @override
  String get commsCanister => '연료통 표시했다. 통과하면 탱크가 채워진다.';

  @override
  String commsCameraTipTouch(String mode) {
    return '카메라: $mode. 핀치로 줌, 더 많은 건 일시정지 → 설정 → 카메라.';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return '카메라: $mode. 스크롤로 줌, 더 많은 건 일시정지 → 설정 → 카메라.';
  }

  @override
  String get commsDrillsSkipped => '지금은 그 정도면 됐다. 포드를 연결해라: 바로 위에서 낮게 호버링.';

  @override
  String get commsDrillsDone => '잘 날았다. 이제 포드다: 위에서 낮게 호버링하면 후크가 건다.';

  @override
  String get commsNoseDown => '기수가 아래다! 엔진은 기수 방향으로 민다. 분사 전에 위로 돌려라.';

  @override
  String get commsTiltFlat => '기울여 조향하려면 휴대폰을 핸들처럼 세워 들어라.';

  @override
  String get commsScrapeHint => '실드는 느린 접촉은 버틴다. 바위에 빠르게 부딪히면 추락이다.';

  @override
  String get commsTowTipDesktop => '견인줄 조작은 네 몫이다: E로 포드 놓기, Z와 X로 감고 풀기.';

  @override
  String get commsTowTipTouch => '견인줄 조작은 네 몫이다: 견인을 탭해 포드 놓기, 드래그해 줄 감기.';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return '포드 $pod 배송 완료. 탱크 가득, 이 패드에서 이어갈 수 있다. 구간 $leg/$count: 포드 표시했다.';
  }

  @override
  String get commsLeakPatched => '누유 수리 완료. 좋아.';

  @override
  String get commsBeeGone => '벌이 떨어졌다. 잘 털었어.';

  @override
  String get commsCompactorEnding => 'Compactor 효과가 끝나간다. 공간이 생기면 원래 크기로 돌아온다.';

  @override
  String get commsOvershieldUsed => 'Overshield가 막아 줬다. 이제 없다.';

  @override
  String get shipsFitTooBig => '이 터널엔 너무 넓어요';

  @override
  String get shipsFitLowLift => '여기선 양력이 부족해요';

  @override
  String get shipsFitLowFuel => '이 비행엔 탱크가 작아요';

  @override
  String get shipsFitNeedsCannon => '포탑 때문에 기관포가 필요해요';

  @override
  String get shipsFitParOnly => '기종 자격: 해당 기체로만 비행';

  @override
  String get xpDailyChallenge => '일일 도전';

  @override
  String xpStreak(int days) {
    return '연속 ×$days';
  }

  @override
  String get xpFirstDelivery => '첫 배송';

  @override
  String xpNewStars(int count) {
    return '새 별 ×$count';
  }

  @override
  String get xpRepeatDelivery => '반복 배송';

  @override
  String get xpPersonalBest => '개인 최고 기록';

  @override
  String get xpCleanFlight => '깔끔한 비행';

  @override
  String get xpReplayLimit => '오늘의 반복 비행 XP 한도 도달';

  @override
  String get xpReactorEscape => '반응로 탈출';

  @override
  String xpGrit(String curse) {
    return '근성: $curse';
  }

  @override
  String xpAchievement(String title) {
    return '업적: $title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · $rank에서 무료';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · $coins 💰 남음';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return '근성 ×$mul: $curse';
  }

  @override
  String get toastAceKicker => '도색 획득 · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return '오늘의 $tier 순위표 #$rank  ·  정비고에 있어요';
  }

  @override
  String get garageEarnedOnly => '획득 전용';

  @override
  String get reminderChannelName => '임무 알림';

  @override
  String get reminderChannelDesc => '일일 출동, 연속 기록, 다음 구호 비행';

  @override
  String reminderStreakTitle(int days) {
    return '$days일 연속';
  }

  @override
  String get reminderStreakBodyA => '오늘 출동이면 연속 기록이 이어진다. 비행 한 번이면 된다.';

  @override
  String reminderStreakBodyB(int next) {
    return '오늘 출동 한 번이면 연속 기록이 $next일이 된다.';
  }

  @override
  String get reminderStalledRoute => '그 비행 아직 기다리고 있다, 조종사. 경로 가이드도 준비됐다.';

  @override
  String get reminderStalledRetry => '그 비행 아직 기다리고 있다, 조종사. 탱크는 가득 채워 뒀다.';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '별 $count개',
    );
    return '$place까지 $_temp0';
  }

  @override
  String reminderGateBodyA(String place) {
    return '클리어한 임무를 연료를 아껴 다시 비행하면 $place이(가) 열린다.';
  }

  @override
  String reminderGateBodyB(String place) {
    return '클리어한 임무 아무거나 더 좋은 점수를 내면 $place이(가) 열린다.';
  }

  @override
  String get reminderGearTitle => '격납고 소식';

  @override
  String reminderGearBodyA(String gear) {
    return '$gear을(를) 살 코인이 모였다. 정비고에서 맡아 두고 있다.';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear이(가) 손에 닿는 곳에 있다. 정비고에서 맡아 두고 있다.';
  }

  @override
  String get reminderContractsTitle => '구호 요청';

  @override
  String get reminderContractsBodyA => '새 요청 세 건이 올라왔다. 셋 다 하면 보너스 XP.';

  @override
  String get reminderContractsBodyB => '새 구호 요청이 올라왔다. 셋 다 해결하면 보너스.';

  @override
  String get reminderDailyTitle => '일일 출동';

  @override
  String get reminderDailyBodyA => '새 구호 비행이 올라왔다. 비행 한 번, 오늘만.';

  @override
  String get reminderDailyBodyB => '오늘의 출동이 올라왔다: 비행 한 번, 변수 하나, 오늘만.';

  @override
  String reminderExpeditionBody(String brief) {
    return '원정: $brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place에서 다음 비행이 기다린다: $cargo.';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'Narrows에는 아직 조종사가 필요하다. $place에서 $cargo이(가) 기다린다.';
  }

  @override
  String get storySkip => '건너뛰기';

  @override
  String get storyNext => '다음';

  @override
  String get storyContinue => '계속';

  @override
  String storyChapter(int n) {
    return '$n장';
  }

  @override
  String storyChapterComplete(int n) {
    return '$n장 완료';
  }

  @override
  String get storyActTwo => '제2막';

  @override
  String get storyActTwoComplete => '제2막 완료';

  @override
  String get storyOperationLifeline => 'Lifeline 작전';

  @override
  String get dailyStandardRun => '기본 비행';

  @override
  String get dailyStandardRunDesc => '일반 물리.';

  @override
  String get dailyLowGravity => '저중력';

  @override
  String get dailyLowGravityDesc => '중력 절반 — 더 둥실둥실한 비행.';

  @override
  String get dailyHeavyHaul => '중량 운송';

  @override
  String get dailyHeavyHaulDesc => '중력 강화 — 더 묵직한 조종.';

  @override
  String get dailyFuelCrisis => '연료 위기';

  @override
  String get dailyFuelCrisisDesc => '연료 소모 2배.';

  @override
  String get dailyFuelRich => '연료 풍족';

  @override
  String get dailyFuelRichDesc => '연료 소모 절반.';

  @override
  String get dailyTestFlight => 'Test Flight';

  @override
  String dailyTestFlightDesc(String ship) {
    return '오늘은 $ship로 비행하세요.';
  }

  @override
  String get dailySalvageChaos => '인양품 대혼란';

  @override
  String get dailySalvageChaosDesc => '미스터리 상자 세 개. 축복 아니면 저주: 50/50.';

  @override
  String get shipBlurbKestrel => '표준 운송기. 균형 잡히고 관대해요.';

  @override
  String get shipBlurbHopper => '경량 정찰기. 회전이 빠르고 탱크가 작아요.';

  @override
  String get shipBlurbMule => '중량 운송기. 엔진과 탱크가 크고 회전이 느려요.';

  @override
  String get shipBlurbSkate => '안정화 기체. 손을 떼면 스스로 수평을 잡아요.';

  @override
  String get shipBlurbVector => '플라이 바이 와이어. 추진 중 중력을 상쇄해요.';

  @override
  String get shipBlurbTalon => '무장 호위기. 기수 기관포, 발사에 연료가 들어요.';

  @override
  String get gearBlurbRopeCable => '단단하고 예측 가능해요. 기본형.';

  @override
  String get gearBlurbRopeChain => '무거운 고리가 흔들림을 잡지만 화물이 무거워져요.';

  @override
  String get gearBlurbRopeBraided => '조금 더 멀리서 잡고 급정지 때 늘어나요. 흔들림은 커요.';

  @override
  String get gearBlurbRopeEnergy => '호버링 중에 포드를 잡아요. 탄력이 있어 멈출 때 튕겨요.';

  @override
  String get gearBlurbRopeNeon => '아주 탄력적: 충격을 흡수하고 포드를 튕겨 보내요. 정밀하지 않아요.';

  @override
  String get gearBlurbRopeTractor => '줄 없이 멀리서 고정. 연료를 소모하고 바위에 막히면 빔이 끊겨요.';

  @override
  String get gearBlurbKitNone => '출고 상태 그대로의 기체.';

  @override
  String get gearBlurbKitGyro => '손을 떼면 기체가 수평을 잡아요. 연료 6% 더 소모.';

  @override
  String get gearBlurbKitVerniers => '회전 25% 빠름. 탱크 10% 작음.';

  @override
  String get gearBlurbKitDampers =>
      '미끄러짐이 금세 잦아들어 정지와 호버링이 쉬워요. 느려지고 연료 8% 더 소모.';

  @override
  String get weaponBlurbCannon =>
      'Talon의 기수 기관포. 한 발마다 연료가 들어요. 포탑을 무력화하고 포탄을 격추하지만 바위와 기계에는 튕겨 나가요.';

  @override
  String get weaponBlurbDemoCharge =>
      '기체 주변에 충격파: 범위 안의 장애물과 포탑을 모두 부수고, 날아오는 포탄을 쳐내고, 바위에 구멍을 내요. 선체는 보호되지만 포드는 밀려나요.';

  @override
  String get weaponBlurbGravityBomb =>
      '기체 아래에서 떨어뜨려요. 그 자리의 중력을 따라 떨어지고(바람과 중력정에 휘어요) 닿으면 터져요.';

  @override
  String get weaponBlurbMiningLaser =>
      '누르고 있으면 절단. 기수에서 나가는 짧은 빔이 바위를 뚫고 기계를 자르고 지나가는 포탄을 태워요. 탄약은 빔 지속 초예요.';

  @override
  String get weaponBlurbSeeker => '시야 안에서 가장 가까운 포탑, 반응로, 장애물에 고정해 스스로 날아가요.';

  @override
  String get weaponBlurbFlak =>
      '부채꼴로 퍼지는 파편 다섯 개. 진자와 소형 벽 포대는 금방 처리하지만 바위엔 소용없어요.';

  @override
  String get salvageQuipOvershield => 'Overshield 가동. 한 방은 대신 막아 준다.';

  @override
  String get salvageBlurbOvershield => '10초 안의 다음 충돌이나 포탄 한 번을 튕겨내요.';

  @override
  String get salvageQuipTopOff => '여분 연료가 들어 있었다. 탱크 보충 완료.';

  @override
  String get salvageBlurbTopOff => '그 자리에서 탱크 3분의 1 보충.';

  @override
  String get salvageQuipAfterburner => 'Afterburner 키트. 연료는 그대로, 추력은 더.';

  @override
  String get salvageBlurbAfterburner => '8초간 추력 40% 증가, 추가 연료 없음.';

  @override
  String get salvageQuipFuelSaver => 'Fuel Saver 가동. 마음껏 태워라.';

  @override
  String get salvageBlurbFuelSaver => '10초간 엔진이 연료를 쓰지 않아요.';

  @override
  String get salvageQuipStealth => 'Stealth Field. 포대가 널 못 본다.';

  @override
  String get salvageBlurbStealth => '8초간 포탑이 조준하지 못해요.';

  @override
  String get salvageQuipCompactor => 'Compactor! 주머니 크기가 됐다. 효과 있을 때 비집고 지나가라.';

  @override
  String get salvageBlurbCompactor => '15초간 기체가 70%로 줄어요. 공간이 생기면 원래대로 돌아와요.';

  @override
  String get salvageQuipChrono => 'Chrono 필드. 모든 게 느려진다. 천천히 해라.';

  @override
  String get salvageBlurbChrono => '6초간 동굴이 60% 속도로 움직여요.';

  @override
  String get salvageQuipAntiGrav => '반중력 버블. 깃털처럼 가볍다.';

  @override
  String get salvageBlurbAntiGrav => '10초간 기체와 포드에 걸리는 중력이 절반.';

  @override
  String salvageQuipLucky(int coins) {
    return '귀중품이다! 가져오면 배송 시 +$coins 코인.';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins 코인, 배송하면 지급.';
  }

  @override
  String get salvageQuipAmmoCache => '무기가 들어 있었다. 발사 버튼을 확인해라.';

  @override
  String get salvageBlurbAmmoCache => '이번 비행 동안 무작위 무기의 탄약.';

  @override
  String get salvageQuipSwarmSting => '벌집이었다. 기체가 붓고 있다. 회전해서 털어내라!';

  @override
  String get salvageBlurbSwarmSting => '벌이 선체를 쏘아 10초간 부풀어요. 회전하면 털어낼 수 있어요.';

  @override
  String get salvageQuipFuelLeak => '부비트랩! 연료가 샌다. 착지해서 막아라.';

  @override
  String get salvageBlurbFuelLeak => '8초간 연료 소모 2배. 착지하면 수리돼요.';

  @override
  String get salvageQuipSporeTrip => '포자였다. 화면이… 일렁일 수 있다. 계기를 믿어라.';

  @override
  String get salvageBlurbSporeTrip => '외계 포자: 8초간 동굴이 일렁이고 반짝여요.';

  @override
  String get salvageQuipCrossedWires => '합선! 왼쪽이 오른쪽, 오른쪽이 왼쪽이다. 침착하게.';

  @override
  String get salvageBlurbCrossedWires => '5초간 조향 좌우가 바뀌어요 (패드 근처에선 안 걸려요).';

  @override
  String get salvageQuipSputter => '불량 연료다. 엔진이 콜록거린다.';

  @override
  String get salvageBlurbSputter => '6초간 매초 엔진이 잠깐씩 꺼져요.';

  @override
  String get salvageQuipBlackout => '소등! 헤드램프뿐이다. 미니맵을 써라.';

  @override
  String get salvageBlurbBlackout => '8초간 헤드램프만 동굴을 비춰요.';

  @override
  String get salvageQuipHiccups => '자이로 딸꾹질. 꽉 잡아… 딸꾹!';

  @override
  String get salvageBlurbHiccups => '6초간 자이로가 기수를 이리저리 튕겨요.';

  @override
  String get salvageQuipHeavyHeart => '뭔가 포드 안으로 기어들어 갔다. 더 무거워졌다.';

  @override
  String get salvageBlurbHeavyHeart => '10초간 견인 중인 포드가 40% 무거워져요.';

  @override
  String get salvageQuipFlareBeacon => '선체에 조명탄이 붙었다. 모든 포대가 네 위치를 안다!';

  @override
  String get salvageBlurbFlareBeacon => '6초간 포탑 재장전이 50% 빨라져요.';

  @override
  String get seasonBlurbMidwinterAirlift => '유물 상자 증가, 축복 증가, 행운의 발견은 2배 지급.';

  @override
  String get seasonLineMidwinterAirlift =>
      'Midwinter Airlift 진행 중. 유물 상자가 더 많고 행운의 발견은 2배로 지급된다.';

  @override
  String get seasonBlurbRelicStorm => '유물이 말썽: 상자 증가, 저주 증가, 근성 보상 2배.';

  @override
  String get seasonLineRelicStorm =>
      '동굴이 세게 웅웅거린다. 유물들이 이상하게 깨어나고 있다. 저주를 안고 돌아오면 근성 보상 2배.';

  @override
  String get achDescFirstHaul => '첫 임무를 완료하세요.';

  @override
  String get achDescFuelMiser => '연료를 85% 이상 남기고 레벨을 완료하세요.';

  @override
  String get achDescSpeedHauler => '아무 레벨이나 30초 안에 완료하세요.';

  @override
  String get achDescNoScratch => '재시도 없이 5개 레벨을 연속으로 완료하세요.';

  @override
  String get achDescPerfectPilot => '모든 레벨에서 별 3개를 받으세요.';

  @override
  String get achDescLevel10 => '임무 10에 도달하세요.';

  @override
  String get achDescLevel20 => '모든 임무를 완료하세요.';

  @override
  String get achDescDailyPilot => '일일 도전을 완료하세요.';

  @override
  String get achDescCargoSwinger => '견인줄을 연결하고 착륙 전에 화물을 360° 돌리세요.';

  @override
  String get achDescRankCommercial => 'Commercial Pilot 면허를 따세요.';

  @override
  String get achDescRankCaptain => 'Captain이 되세요.';

  @override
  String get achDescRankChief => '조종사 경력의 정점에 오르세요.';

  @override
  String get achDescFullManifest => '하루의 의뢰를 모두 완료하세요.';

  @override
  String get achDescWeekOnDuty => '7일 연속으로 일일 도전을 완료하세요.';

  @override
  String get achDescCenturyHauler => '화물 100개를 배송하세요.';

  @override
  String get achDescFleetQualified => '모든 기체의 기종 자격을 취득하세요.';

  @override
  String get achDescOffType => '임무 기준 기체가 아닌 기체로 별 3개를 받으세요.';

  @override
  String get achDescStormRider => '바람이 부는 임무에서 별 3개를 받으세요.';

  @override
  String get achDescOrbitalMechanic => '중력정이 있는 임무에서 별 3개를 받으세요.';

  @override
  String get achDescHeavyLifter => '1.5 g 이상의 중력에서 화물을 배송하세요.';

  @override
  String get achDescTestPilot => 'Test Flight 일일 도전을 완료하세요.';

  @override
  String get achDescWeaponsHot => '첫 방어 포탑을 파괴하세요.';

  @override
  String get achDescMeltdownEscape => '반응로 노심을 파괴하고 폭발 전에 배송하세요.';

  @override
  String get achDescHoldFire => '방어된 임무에서 무장 기체로 한 발도 쏘지 않고 배송하세요.';

  @override
  String get achDescHotRefuel => '비행 중 연료통 10개를 모으세요.';

  @override
  String get achDescOpenedTheBox => '첫 미스터리 상자를 여세요.';

  @override
  String get achDescGambler => '미스터리 상자 50개를 여세요.';

  @override
  String get achDescGhostProtocol => 'Stealth Field 상태로 포탑의 조준선을 통과하세요.';

  @override
  String get achDescBeeLieveIt => 'Swarm Sting으로 부푼 상태로 배송하세요.';

  @override
  String get achDescBadTrip => 'Spore Trip 중에 배송하세요.';

  @override
  String get achDescShakeItOff => 'Swarm Sting이 끝나기 전에 회전해서 벌을 털어내세요.';

  @override
  String get achDescClover => '축복을 세 번 연속으로 여세요.';

  @override
  String get achDescSalvageCollector => '인양품 효과를 모두 찾으세요 (비행 일지 참고).';

  @override
  String get achDescFlawlessWorld =>
      '한 월드의 모든 임무를 완벽하게 비행하세요: 별 3개, 긁힘 한 번 없이.';

  @override
  String get rankPerkStudent => '환영해요';

  @override
  String get rankPerkPrivate => '은색 윙';

  @override
  String get rankPerkCommercial => '+5% 코인 · 일일 의뢰';

  @override
  String get rankPerkSecondOfficer => 'Long Line 견인 장비';

  @override
  String get rankPerkFirstOfficer => '+10% 코인 · Carbon 도색';

  @override
  String get rankPerkSeniorFirstOfficer => 'Afterburner 배기 불꽃';

  @override
  String get rankPerkCaptain => '+15% 코인 · Captain\'s Gold Trim 도색';

  @override
  String get rankPerkSeniorCaptain => '지휘관 별';

  @override
  String get rankPerkTrainingCaptain => '교관 월계관';

  @override
  String get rankPerkChiefPilot => '+20% 코인 · Aurora 배기 불꽃';

  @override
  String get looksEarnHowDispatchAce => '일일 출동 순위표에서 10위 안에 들어야';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item은(는) 구매할 수 없어요: $how 얻을 수 있어요.';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · 연료 $fuel% 남음';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return '오늘의 Narrow Haul 출동 ($tier 조종사): $result에 배송 완료.$extra 이길 수 있어요? $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Narrow Haul의 \"$mission\" ($world) 배송 완료: $result.$extra $url';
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
    return 'Narrow Haul의 \"$mission\" ($world)에서 $cargo 운송 완료: $result.$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return '일일 출동 · $tier 조종사';
  }

  @override
  String get shareCardTime => '시간';

  @override
  String get shareCardFuelLeft => '남은 연료';

  @override
  String get shareCardTagline => '이길 수 있어요?';

  @override
  String get shareCardStart => '출발';
}
