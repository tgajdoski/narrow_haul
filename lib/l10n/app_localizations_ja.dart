// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsCockpit => 'コックピット';

  @override
  String get settingsAccountInfo => 'アカウントと情報';

  @override
  String settingsPresetSemantics(String title, String value) {
    return '$title: $value';
  }

  @override
  String get settingsSoundEffects => '効果音';

  @override
  String get settingsMusic => '音楽';

  @override
  String get settingsVibration => '振動';

  @override
  String get settingsVibrationBlurb => '墜落、着陸、ロープのフック時';

  @override
  String get settingsReminders => 'リマインダー';

  @override
  String get settingsRemindersBlurb => 'デイリー便と次のフライト、多くても1日1回';

  @override
  String get settingsRemindersBlocked =>
      'Narrow Haul の通知がオフです。端末の設定でオンにしてください。';

  @override
  String get settingsLeftHanded => '左利き操作';

  @override
  String get settingsLeftHandedBlurb => '推力は左、操舵は右';

  @override
  String get settingsMinimap => 'ミニマップ';

  @override
  String get settingsSteerWith => '操舵方法';

  @override
  String get settingsSteerTilt => '傾き';

  @override
  String get settingsSteerTiltBlurb => '端末をハンドルのように傾ける。画面にスティックなし';

  @override
  String get settingsJoystick => 'ジョイスティック';

  @override
  String get settingsSteerJoystickBlurb => '画面上のスティック';

  @override
  String get settingsSteerClassic => 'クラシック';

  @override
  String get settingsSteerClassicBlurb => '一定速度。最大入力＝機体の旋回速度';

  @override
  String get settingsSteerTwoSpeed => '2段階';

  @override
  String get settingsSteerTwoSpeedBlurb => '内側は精密、金の目盛りを越えると高速';

  @override
  String get settingsSteerSmooth => 'スムーズ';

  @override
  String get settingsSteerSmoothBlurb => '慣性つき2段階。滑らかに加減速';

  @override
  String get settingsSteerAgile => '俊敏';

  @override
  String get settingsSteerAgileBlurb => 'どこでも高速：半分の入力＝機体の旋回速度';

  @override
  String get settingsSteerPoint => 'ポイント';

  @override
  String get settingsSteerPointBlurb => 'スティックを向けた方へ機首が向く';

  @override
  String get settingsTiltMode => '傾きモード';

  @override
  String get settingsTiltAngle => '角度';

  @override
  String get settingsTiltAngleBlurb => '機首が端末の傾きに追従';

  @override
  String get settingsTiltSpeed => '速度';

  @override
  String get settingsTiltSpeedBlurb => '傾けて旋回。スティックと同じ感覚';

  @override
  String get settingsTiltSensitivity => '傾き感度';

  @override
  String get settingsTiltLow => '低';

  @override
  String get settingsTiltLowBlurb => '大きく傾けて旋回';

  @override
  String get settingsTiltNormal => '標準';

  @override
  String get settingsTiltNormalBlurb => '少し傾けるだけで機首が回る';

  @override
  String get settingsTiltHigh => '高';

  @override
  String get settingsTiltHighBlurb => 'わずかな傾きで回る';

  @override
  String get settingsCamera => 'カメラ';

  @override
  String get settingsCameraDynamic => 'ダイナミック';

  @override
  String get settingsCameraDynamicBlurb => '高速でズームアウト、手を離すとズームイン';

  @override
  String get settingsCameraLookAhead => '先読み';

  @override
  String get settingsCameraLookAheadBlurb => '進行方向を先に映す。牽引中は広く';

  @override
  String get settingsCameraCentred => '中央固定';

  @override
  String get settingsCameraCentredBlurb => '機体に固定、ズームなし';

  @override
  String get settingsCameraWide => 'ワイド';

  @override
  String get settingsCameraWideBlurb => '洞窟を広く見渡す。機体は小さめ';

  @override
  String get settingsCameraClassic => 'クラシック';

  @override
  String get settingsCameraClassicBlurb => '固定画面、画面端でのみスクロール';

  @override
  String get settingsZoom => 'ズーム';

  @override
  String get settingsZoomBlurb => '飛行中に2本指でピンチ（マウスホイールか + / −）';

  @override
  String get settingsZoomBlurbReset => 'タップでリセット · 飛行中に2本指でピンチ';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsSupport => 'サポート';

  @override
  String get settingsFeedback => 'ご意見・アイデアを送る';

  @override
  String get settingsCredits => 'クレジット · Approved by';

  @override
  String get settingsLicenses => 'オープンソースライセンス';

  @override
  String get settingsResetProgress => '進行状況をリセット';

  @override
  String get settingsResetTitle => '進行状況をリセットしますか？';

  @override
  String get settingsResetButton => 'リセット';

  @override
  String get settingsResetBody =>
      'スター、タイム、ランク、コイン、実績、ガレージのアイテムが消去されます。購入（広告削除、Supporter Livery）、Dispatch Ace 塗装、設定は残ります。元に戻せません。';

  @override
  String settingsGamesAchievements(String platform) {
    return '$platform の実績';
  }

  @override
  String get settingsGamesAchievementsBlurb => '進行状況をクラウドに保存';

  @override
  String get settingsStarLeaderboard => 'スターランキング';

  @override
  String settingsGamesSignIn(String platform) {
    return '$platform にサインイン';
  }

  @override
  String get settingsGamesSignInBlurb => 'クラウドセーブ、実績、ランキング';

  @override
  String get pausePaused => '一時停止';

  @override
  String get pauseResume => '再開';

  @override
  String get pauseRestart => 'やり直す';

  @override
  String get storeFullGame => 'Full Game';

  @override
  String get storeFullGameBlurb => 'すべての遠征、ミッション間の広告なし。ずっとあなたのもの。';

  @override
  String get storeSupporterPack => 'Supporter Pack';

  @override
  String storeSupporterBlurb(int coins) {
    return 'Full Game + Supporter Livery + $coins 💰';
  }

  @override
  String storeSupporterBlurbOwned(int coins) {
    return 'Supporter Livery + $coins 💰（Full Game は購入済み）';
  }

  @override
  String get storeFleetPass => 'Fleet Pass';

  @override
  String get storeFleetPassBlurb => '今あるすべての機体と、今後追加される機体も。どの機体もプレイで入手できます。';

  @override
  String get storeAdsRemoved => '広告削除済み';

  @override
  String get storeThanksSupporting => 'Narrow Haul を応援してくれてありがとう！';

  @override
  String storeAdFreeUntil(String date) {
    return '$date まで広告なし';
  }

  @override
  String get storeThanksSupport => '応援ありがとう！';

  @override
  String get storeRestore => '購入を復元';

  @override
  String get storeResetDev => '購入をリセット（開発用）';

  @override
  String get storeResetDevBlurb => 'この端末のテスト購入を消去';

  @override
  String get storePrivacyOptions => 'プライバシー設定';

  @override
  String get storePrivacyOptionsBlurb => '広告の同意内容を変更';

  @override
  String get storePending => '購入保留中：ストアの承認後すぐに解放されます。';

  @override
  String get storeNeedsConnection => '購入にはインターネット接続が必要です。接続を確認して再試行してください。';

  @override
  String storeAmmoDelivered(String pack, String items) {
    return '$pack を武器庫に届けました：$items';
  }

  @override
  String get storeAmmoFallback => '弾薬';

  @override
  String get storeFleetPassDelivered =>
      'Fleet Pass 有効：すべての機体がハンガーに揃いました。ありがとう！';

  @override
  String storeSupporterDelivered(int coins) {
    return '応援ありがとう！すべての遠征が解放され、広告はなくなり、Supporter Livery と $coins 💰 があなたのものに。';
  }

  @override
  String get storeFullGameDelivered =>
      'Full Game 解放：すべての遠征が開き、広告はなくなりました。ありがとう！';

  @override
  String get storeRestoreFailed => 'ストアに接続できません。接続を確認して再試行してください。';

  @override
  String get storeRestoreNone => 'このアカウントに復元できる購入はありません。';

  @override
  String get storeRestored => '購入を復元しました。';

  @override
  String get routeShowRoute => 'ルートを表示';

  @override
  String get routeWatchDemo => 'デモを見る';

  @override
  String get routeGuidedCap => 'ガイド付き飛行は最大2★';

  @override
  String get routeDemoFlight => 'デモ飛行';

  @override
  String get routeFlyItYourself => '自分で飛ぶ';

  @override
  String get routeTakeControls => '操縦を代わる';

  @override
  String get routeGuide => 'ルートガイド';

  @override
  String get routeGuideBlurb => 'ガイド付き飛行は最大2★';

  @override
  String get routeRaceMyBest => '自己ベストと競う';

  @override
  String get routeRaceBlurbNone => 'ベスト飛行を金のゴーストで表示';

  @override
  String routeRaceBlurb(String time) {
    return '金のゴースト · $time · スターに影響なし';
  }

  @override
  String miscNoMailApp(String email) {
    return 'メールアプリが見つかりません。$email 宛に送ってください';
  }

  @override
  String get miscCopy => 'コピー';

  @override
  String get miscReminderTitle => '無線連絡';

  @override
  String get miscReminderNotNow => '今はしない';

  @override
  String get miscReminderYes => 'はい、連絡して';

  @override
  String get miscReminderBody =>
      'デイリー便の掲示や救援フライトの待機時に OPS から連絡を受けますか？多くても1日1回、飛行中は連絡しません。設定でオフにできます。';

  @override
  String get miscLicensesBack => 'ライセンス';

  @override
  String get miscLoading => '読み込み中…';

  @override
  String miscLicensesPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count パッケージ',
    );
    return '$_temp0';
  }

  @override
  String get miscLicensesIntro =>
      '© 2026 zafrk。オープンソースソフトウェアで作られています。制作者の皆さんに感謝します。';

  @override
  String get miscLicensesGame => 'ゲーム';

  @override
  String get miscAchievementUnlocked => '実績解除';

  @override
  String miscAchievementToastLine(String title, int xp) {
    return '$title  ·  +$xp XP';
  }

  @override
  String get miscApprovedBy => 'APPROVED BY';

  @override
  String get miscCopiedToClipboard => 'クリップボードにコピーしました';

  @override
  String get menuTagline => '深宇宙貨物牽引';

  @override
  String get menuLaunch => '発進';

  @override
  String menuLaunchSubtitle(String world, int number, String mission) {
    return '$world $number · $mission';
  }

  @override
  String get menuDaily => 'デイリー';

  @override
  String menuDailyStreak(String name, int streak) {
    return '$name · 🔥$streak';
  }

  @override
  String get menuDailyDone => 'デイリー ✓';

  @override
  String get menuMissions => 'ミッション';

  @override
  String get menuGarage => 'ガレージ';

  @override
  String get menuGarageSubtitle => '装備 · 武器庫';

  @override
  String menuGarageNotFitted(String item) {
    return '$item 未装着';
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
  String get menuGarageFit => '装着';

  @override
  String get menuLogbook => '日誌';

  @override
  String get menuAwards => '実績';

  @override
  String get menuSettingsSubtitle => 'サウンド · 操作';

  @override
  String get menuReliefRequests => '救援依頼';

  @override
  String contractRewardDone(int xp, int coins) {
    return '+$xp XP · $coins 💰';
  }

  @override
  String contractRewardProgress(int progress, int target, int xp, int coins) {
    return '$progress/$target · $xp XP · $coins 💰';
  }

  @override
  String get contractAllDoneToday => '今日の依頼はすべて完了。明日また新しい依頼が届きます。';

  @override
  String contractDeliverInWorld(int count, String world) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$world で貨物を $count 回配送',
    );
    return '$_temp0';
  }

  @override
  String contractFuelFinish(int count, int fuel) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '燃料 $fuel% 以上で $count 回着陸',
      one: '燃料 $fuel% 以上で着陸',
    );
    return '$_temp0';
  }

  @override
  String contractCleanFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '墜落せずに $count 回配送',
    );
    return '$_temp0';
  }

  @override
  String get contractPersonalBest => '自己ベストタイムを更新';

  @override
  String contractEarnStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいスターを $count 個獲得',
    );
    return '$_temp0';
  }

  @override
  String contractQuickDelivery(int seconds) {
    return '$seconds秒以内に配送';
  }

  @override
  String get contractDailyChallenge => '今日のデイリーをクリア';

  @override
  String contractDestroyTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '砲台を $count 基破壊して配送',
    );
    return '$_temp0';
  }

  @override
  String contractSalvageDelivery(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ミステリーキャッシュを開けて配送（$count 回）',
      one: 'ミステリーキャッシュを開けて配送',
    );
    return '$_temp0';
  }

  @override
  String get contractCursedDelivery => 'サルベージの呪い状態で配送';

  @override
  String contractXpLine(String task) {
    return '依頼：$task';
  }

  @override
  String get contractAllDoneXp => '全依頼達成';

  @override
  String goalStarsToWorld(int stars, String world) {
    return '$world まで $stars★';
  }

  @override
  String goalStarsLeft(int stars) {
    return '残り $stars★';
  }

  @override
  String goalFlawlessToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パーフェクトまであと $count 回',
    );
    return '$_temp0';
  }

  @override
  String get goalAllFlawless => '全ミッションパーフェクト';

  @override
  String get mapTitle => 'ミッション';

  @override
  String get mapFullGame => 'FULL GAME';

  @override
  String get factsTestFlight => 'テストフライト：別の機体';

  @override
  String factsNewShip(String ship) {
    return '$ship · 新機体';
  }

  @override
  String get factsZeroG => '無重力';

  @override
  String factsHeavyGravity(String g) {
    return '高重力 $g g';
  }

  @override
  String factsLightGravity(String g) {
    return '低重力 $g g';
  }

  @override
  String factsFuelBurn(String mul) {
    return '燃料消費 ×$mul';
  }

  @override
  String factsFuelLasts(String mul) {
    return '燃料持続 ×$mul';
  }

  @override
  String factsHeavyCargo(String mul) {
    return '重い貨物 ×$mul';
  }

  @override
  String get factsIcyWalls => '凍った壁';

  @override
  String get factsGustingWind => '突風';

  @override
  String get factsWind => '風';

  @override
  String get factsZeroGPocket => '無重力帯';

  @override
  String get factsSidewaysGravity => '横向き重力';

  @override
  String factsGravityWells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '重力井戸 ×$count',
      one: '重力井戸',
    );
    return '$_temp0';
  }

  @override
  String factsMovingHazards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '可動障害物 ×$count',
      one: '可動障害物',
    );
    return '$_temp0';
  }

  @override
  String factsTurrets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '砲台 ×$count',
      one: '砲台',
    );
    return '$_temp0';
  }

  @override
  String get factsReactor => 'リアクター';

  @override
  String factsFuelCanisters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '燃料キャニスター ×$count',
      one: '燃料キャニスター',
    );
    return '$_temp0';
  }

  @override
  String factsStar3Target(int fuel, String time) {
    return '燃料 ≥ $fuel% · ≤ $time';
  }

  @override
  String factsStar2Target(int fuel) {
    return '燃料 ≥ $fuel%';
  }

  @override
  String get briefingChapterDone => 'ブリーフィング';

  @override
  String briefingDispatchLine(String tier, String next) {
    return '今日は $tier のパイロット全員がこのミッションを飛ぶ · 次の便まで $next';
  }

  @override
  String briefingHoursMinutes(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String briefingMinutes(int m) {
    return '$m分';
  }

  @override
  String briefingDailyTitle(String modifier) {
    return 'デイリー · $modifier';
  }

  @override
  String briefingMissionTitle(int number, String world) {
    return 'ミッション $number · $world';
  }

  @override
  String get briefingTestFlightNote => '今日は別の機体で飛びます。';

  @override
  String briefingBest(String time) {
    return 'ベスト $time';
  }

  @override
  String briefingBestFuel(String time, int fuel) {
    return 'ベスト $time · 燃料 $fuel%';
  }

  @override
  String get briefingFullGameNote =>
      'Full Game に含まれます：一度の購入ですべての遠征がずっと遊べて、広告もなし。';

  @override
  String briefingRaceMyBest(String time) {
    return '自己ベストと競う · $time';
  }

  @override
  String get briefingRaceMyBestOff => '自己ベストと競う · オフ';

  @override
  String briefingDailyXpStreak(int xp, int bonus, int streak) {
    return '+$xp XP · 連続 +$bonus XP · 🔥$streak';
  }

  @override
  String briefingDailyXpFirst(int xp) {
    return '+$xp XP · 本日初クリア';
  }

  @override
  String briefingBuyFullGame(String price) {
    return 'Full Game · $price';
  }

  @override
  String get briefingBuyFullGameSub => '全遠征 · 広告なし';

  @override
  String get briefingFlyPreviousFirst => '先に前の遠征を飛ぶ';

  @override
  String get briefingLaunch => '発進';

  @override
  String get briefingWithRoute => 'ルート付き';

  @override
  String get briefingWithRouteSub => '最大2★';

  @override
  String briefingShipPar(String ship) {
    return '$ship · 指定機';
  }

  @override
  String briefingShipChip(String ship) {
    return '$ship  ▾';
  }

  @override
  String briefingShipChipNew(String ship) {
    return '$ship · 新  ▾';
  }

  @override
  String get briefingShipNotOwned => 'ハンガーにない';

  @override
  String get briefingGetMoreShips => '機体を増やす…';

  @override
  String briefingOwnGearOne(String item) {
    return '$item を所持：未装着';
  }

  @override
  String briefingOwnGearMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '未装着の装備が $count 個あります',
    );
    return '$_temp0';
  }

  @override
  String briefingLoadout(String rope, String kit) {
    return '装備：$rope · $kit';
  }

  @override
  String get briefingFitGear => '装着する';

  @override
  String get briefingGarage => 'ガレージ';

  @override
  String get awardsTitle => '実績';

  @override
  String get logbookTitle => 'パイロット日誌';

  @override
  String get logbookFlightHours => '飛行時間';

  @override
  String logbookHoursValue(String hours) {
    return '$hours 時間';
  }

  @override
  String get logbookFlights => '飛行回数';

  @override
  String get logbookDeliveries => '配送数';

  @override
  String get logbookCrashes => '墜落数';

  @override
  String get logbookFuelBurned => '燃料消費量';

  @override
  String logbookFuelValue(int units) {
    return '$units u';
  }

  @override
  String get logbookStars => 'スター';

  @override
  String get logbookTotalXp => '累計 XP';

  @override
  String get logbookDailyStreak => 'デイリー連続';

  @override
  String get logbookFlightRecord => '飛行記録';

  @override
  String logbookMissionLog(int read, int total) {
    return 'ミッション記録  $read/$total';
  }

  @override
  String get logbookTypeRatings => '型式認定';

  @override
  String logbookRelicCatalogue(int found, int total) {
    return '遺物カタログ  $found/$total';
  }

  @override
  String get logbookIdeasTitle => 'アイデアや不具合は？';

  @override
  String get logbookIdeasBody => '直してほしい点や次に欲しいものを開発者に伝えてください。';

  @override
  String get logbookWriteToUs => 'メールする';

  @override
  String logbookRankXp(int xp) {
    return '$xp XP';
  }

  @override
  String get logbookRated => '✓ 認定済み';

  @override
  String get logbookNotRated => '未認定';

  @override
  String get logbookUndiscoveredBoon => '未発見の恩恵。';

  @override
  String get logbookUndiscoveredCurse => '未発見の呪い。';

  @override
  String careerNextRank(int into, int step, String rank) {
    return '$into / $step XP  ·  次：$rank';
  }

  @override
  String careerNextPrestige(int into, int step, int stars) {
    return '$into / $step XP  ·  次：★$stars';
  }

  @override
  String get garageTitle => 'ガレージ';

  @override
  String get garageTabShips => '機体';

  @override
  String get garageTabLiveries => '塗装';

  @override
  String get garageTabTowGear => '牽引具';

  @override
  String get garageTabHandling => '操縦性';

  @override
  String get garageTabPlumes => '噴射炎';

  @override
  String get garageTabArmory => '武器庫';

  @override
  String get garageCaptionShips =>
      '機体ごとに飛び方が違う · 所持機は飛べるミッションならどれでも使える · スターは公平（燃料は航続距離で換算）';

  @override
  String get garageCaptionLooks => '見た目のみ · 飛行に影響なし';

  @override
  String get garageCaptionRopes => 'サイドグレード：どのラインも長所と短所が表裏一体 · ▲▼ は現在の装備との比較';

  @override
  String get garageCaptionKits =>
      'サイドグレード：操縦が楽になる代わりに燃料かタンクを消費 · ▲▼ は現在の装備との比較';

  @override
  String garageRankLocked(String item, String rank, int xp) {
    return '$item は $rank で無料 — あと $xp XP。ミッションを飛んで XP を稼ごう。';
  }

  @override
  String garageNeedCoins(int coins, String item) {
    return '$item にはあと $coins 💰 必要。スターと昇進でコインがもらえます。';
  }

  @override
  String garageTurntablePreview(String item) {
    return '$item · プレビュー';
  }

  @override
  String get garageBuyFit => '購入して装着';

  @override
  String get garageBuyWear => '購入して使用';

  @override
  String garageBuyPrice(int cost) {
    return '購入 · $cost 💰';
  }

  @override
  String get garageLookNote => '新しい見た目。機体の飛び方は変わりません。';

  @override
  String garageBalanceGear(int coins, int left) {
    return '所持 $coins 💰 · 購入後 $left 💰。所持している装備にはいつでも戻せます。';
  }

  @override
  String garageBalanceLook(int coins, int left) {
    return '所持 $coins 💰 · 購入後 $left 💰。見た目はいつでも変更可。';
  }

  @override
  String get garageTry => '試す';

  @override
  String get garageOnTrial => 'お試し中 · 次のレベル';

  @override
  String garageOwnItFor(int cost) {
    return '$cost 💰 で購入';
  }

  @override
  String get garageFitted => '装着中';

  @override
  String get garageEquipped => '使用中';

  @override
  String get garageFit => '装着';

  @override
  String get garageUse => '使用';

  @override
  String get garageOwned => '所持';

  @override
  String garageFreeXpToGo(int xp) {
    return '無料 · あと $xp XP';
  }

  @override
  String garageNeedMore(int coins) {
    return 'あと $coins 必要';
  }

  @override
  String get garageRibbonNew => 'NEW';

  @override
  String get garageRibbonAffordable => '購入可';

  @override
  String get garageRibbonNotFitted => '未装着';

  @override
  String get shipsTraitCannon => '機関砲';

  @override
  String get shipsTraitHoverAssist => 'ホバー補助';

  @override
  String get shipsTraitAutoLevels => '自動水平';

  @override
  String get shipsTraitLongWinch => 'ロングウインチ';

  @override
  String get shipsTraitCompactHull => '小型船体';

  @override
  String get shipsTraitAllRounder => '万能型';

  @override
  String get shipsMissionShip => 'ミッション指定機';

  @override
  String get shipsMissionShipBlurb => '各ミッションはその設計機体で飛びます。';

  @override
  String get shipsDefault => '標準';

  @override
  String get shipsFly => '使用';

  @override
  String get shipsTypeRated => '型式認定済み';

  @override
  String get shipsStock => '初期機体';

  @override
  String shipsOrEarn(String world) {
    return 'または獲得：$world';
  }

  @override
  String shipsFliesMissions(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ミッション中 $count で使用可',
    );
    return '$_temp0';
  }

  @override
  String shipsGetTitle(String ship) {
    return '$ship を入手';
  }

  @override
  String get shipsNotNow => '今はしない';

  @override
  String shipsFreeRating(String world) {
    return '無料：$world の最初のミッション、型式認定を飛ぶ。または今すぐ入手して、飛べるすべてのミッションで使う。';
  }

  @override
  String shipsNeedMore(int coins) {
    return 'あと $coins 💰 必要';
  }

  @override
  String shipsFleetPass(String price) {
    return 'Fleet Pass · 全機体 · $price';
  }

  @override
  String get statsLift => '揚力';

  @override
  String get statsTurn => '旋回';

  @override
  String get statsRange => '航続';

  @override
  String get statsSteady => '安定';

  @override
  String get statsSmall => '小型';

  @override
  String get statsReach => '射程';

  @override
  String get statsGive => '伸縮';

  @override
  String get statsFuel => '燃費';

  @override
  String get statsPower => '威力';

  @override
  String get statsMining => '掘削';

  @override
  String get statsAim => '精度';

  @override
  String get armoryIntro =>
      '一部のレベルには補給クレートが出現：その弾薬は無料で3★も狙えます。ここから持ち込む弾薬はどのレベルでも使えます（デイリー以外）が、そのフライトは最大2★になります。';

  @override
  String get armoryNone => 'なし';

  @override
  String get armoryAmmoPacks => '弾薬パック';

  @override
  String armoryBuyWithCoins(String ammo, int cost) {
    return '+$ammo · 💰 $cost';
  }

  @override
  String armoryWatchForAmmo(String ammo) {
    return '+$ammo';
  }

  @override
  String get resultMissionComplete => 'ミッション完了';

  @override
  String get resultChallengeComplete => 'チャレンジ完了';

  @override
  String resultDelivered(String mission) {
    return '「$mission」を配送しました。';
  }

  @override
  String resultFuelChip(int percent) {
    return '燃料 $percent%';
  }

  @override
  String get resultBadgeFlawless => 'パーフェクト';

  @override
  String resultBadgeNewBest(String seconds) {
    return '新記録 −$seconds 秒';
  }

  @override
  String get resultBadgeBestFuel => '燃料ベスト';

  @override
  String get resultNoteContinued => 'コンティニュー使用 · 最大2★';

  @override
  String get resultNoteCarriedWeapons => '持ち込み武器使用 · 最大2★（クレートで拾った分は対象外）';

  @override
  String resultNoteTrial(String item, int cost) {
    return '$item は気に入った？ガレージで $cost 💰 で入手できます';
  }

  @override
  String resultGarageNote(String item, int cost, int more) {
    String _temp0 = intl.Intl.pluralLogic(
      more,
      locale: localeName,
      other: 'ガレージに新着：$item（$cost 💰）ほか $more 点',
      zero: 'ガレージに新着：$item（$cost 💰）',
    );
    return '$_temp0';
  }

  @override
  String resultMissed3StarFuel(int need, int had) {
    return '★★★ には残り燃料 $need% が必要（今回 $had%）';
  }

  @override
  String resultMissed3StarTime(int seconds) {
    return '★★★ には $seconds秒未満のタイムが必要';
  }

  @override
  String resultMissed2StarFuel(int need, int had) {
    return '★★ には残り燃料 $need% が必要（今回 $had%）';
  }

  @override
  String resultDailyBoard(String tier) {
    return '本日のランキング · $tier';
  }

  @override
  String get resultDoubleCoins => 'コイン2倍';

  @override
  String get resultWatchAd => '広告を見る';

  @override
  String resultFullGameOffer(String price) {
    return 'Full Game · 遠征、広告なし · $price';
  }

  @override
  String get resultShare => 'シェア';

  @override
  String get resultDone => '完了';

  @override
  String get resultReplay => 'もう一度';

  @override
  String get resultNextMission => '次のミッション';

  @override
  String get rewardPilotXp => 'パイロット XP';

  @override
  String rewardXpTotal(int xp) {
    return '+$xp XP';
  }

  @override
  String rewardAchievementsFolded(int count) {
    return '実績 ×$count';
  }

  @override
  String rewardMoreBonuses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ほかボーナス $count 件',
    );
    return '$_temp0';
  }

  @override
  String get crashHullBreach => '船体損壊';

  @override
  String get crashContinue => 'コンティニュー';

  @override
  String get crashContinueNote => '広告 · 墜落前から再開 · 最大2★';

  @override
  String get crashChargeNote => '広告 · 爆破して道を開く · 最大2★';

  @override
  String get crashRestart => '最初から';

  @override
  String get crashTryAgain => 'もう一度';

  @override
  String get crashTryAgainNote => '墜落の直前から';

  @override
  String crashResumePad(int pad) {
    return '再開 · パッド $pad';
  }

  @override
  String get crashMaxTwoStars => '最大2★';

  @override
  String get crashRetry => '再挑戦';

  @override
  String get rankUpPromoted => '昇進';

  @override
  String rankUpPromotionBonus(int coins) {
    return '昇進ボーナス +$coins 💰';
  }

  @override
  String rankUpNext(String rank, int xp) {
    return '次：$rank（$xp XP）';
  }

  @override
  String rankUpNextWithItems(String rank, int xp, String items) {
    return '次：$rank（$xp XP）· $items';
  }

  @override
  String get rankUpFreeGear => '無料 · ガレージに新しい牽引具';

  @override
  String get rankUpFreeLook => '無料 · ガレージにあります';

  @override
  String get rankUpFitted => '装着中';

  @override
  String get rankUpEquipped => '使用中';

  @override
  String get rankUpFitNow => '今すぐ装着';

  @override
  String get rankUpUseNow => '今すぐ使う';

  @override
  String get rankUpContinue => '続ける';

  @override
  String get commonBack => '戻る';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonOk => 'OK';

  @override
  String get commonHangar => 'ハンガー';

  @override
  String get commonPause => '一時停止';

  @override
  String get commonSettings => '設定';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム';

  @override
  String get settingsLanguageBlurb => 'メニュー、操作、ガイド。ストーリーは英語のままです。';

  @override
  String settingsLanguageBlurbSystem(String language) {
    return '端末に合わせる：$language';
  }

  @override
  String get hudCountdownGo => 'GO';

  @override
  String hudReactorCritical(String time) {
    return 'リアクター臨界 — 脱出せよ  $time';
  }

  @override
  String hudTurretsOffline(int seconds) {
    return '砲台停止中  $seconds秒';
  }

  @override
  String get hudFuel => '燃料';

  @override
  String get hudLowFuel => '燃料低下';

  @override
  String hudTargetThree(int fuel, int seconds) {
    return '燃料 ≥$fuel% を維持 · 残り $seconds秒';
  }

  @override
  String hudTargetTwo(int fuel) {
    return '燃料 ≥$fuel% を維持';
  }

  @override
  String get hudTargetOne => '貨物を配送';

  @override
  String get hudThrust => '推力';

  @override
  String get hudFire => '発射';

  @override
  String get hudTow => '牽引';

  @override
  String get hudDrop => '切離';

  @override
  String get hudSalvageSpinning => 'サルベージ  ? ? ?';

  @override
  String get hudSalvageOpening => '開封中…';

  @override
  String get hudSalvageBoon => '恩恵';

  @override
  String get hudSalvageCurse => '呪い';

  @override
  String get hudSalvageBoonInstant => '恩恵 · 即時';

  @override
  String hudLeg(int leg, int count) {
    return '区間 $leg/$count';
  }

  @override
  String hudDailyDispatch(String modifier) {
    return 'デイリー便 · $modifier';
  }

  @override
  String get markerTurret => '砲台';

  @override
  String get markerFuel => '+燃料';

  @override
  String get markerHook => 'フック';

  @override
  String get markerLower => '下ろす ▼';

  @override
  String get markerPod => 'ポッド';

  @override
  String get markerPad => 'パッド';

  @override
  String get markerNoseUp => '機首上げ';

  @override
  String get markerLandBoth => '両方着陸';

  @override
  String get coachSteer => '操舵';

  @override
  String get coachThrustDetail => '長押しでエンジン噴射';

  @override
  String get coachSteerDesktop => '機体を回転';

  @override
  String get coachSteerTilt => '端末をハンドルのように傾けて回転';

  @override
  String get coachSteerPoint => '機首を向けたい方へドラッグ';

  @override
  String get coachSteerDrag => '左右にドラッグして回転';

  @override
  String get coachFireDesktop => '砲台を破壊';

  @override
  String get coachFireTouch => 'タップで砲台を破壊';

  @override
  String coachFireCost(String percent) {
    return '1発 $percent 燃料';
  }

  @override
  String get coachCrateDesktop => '装填完了。発射：';

  @override
  String coachCrateTouch(String label) {
    return '装填完了。$label をタップで発射';
  }

  @override
  String get drillHoldLabel => 'ここでホバー';

  @override
  String get drillHoldTower => 'リングまで上昇して、そこで保持。推力は小刻みに。長く吹かさず短くタップ。';

  @override
  String get drillReachLabel => 'ここへ飛ぶ';

  @override
  String get drillReachTower => 'リングの方へ少しだけ傾けて。小さく傾け、小さく押す。水平に戻せば止まる。';

  @override
  String get drillLandLabel => 'ここに着陸';

  @override
  String get drillLandTower => 'では、リングの中に着陸。機首を上げ、推力を緩め、静かに降ろして。';

  @override
  String get tipNoseDown => '機首が下を向き、エンジンが機体を岩へ押し込みました。機首は上から90度以内に保とう。';

  @override
  String get tipHardLanding => '降下が速すぎました。床の手前で推力を短くタップして落下を緩めよう。';

  @override
  String get tipWallHit => '岩に速くぶつかりすぎました。ゆっくり触れればかすり傷で済むので、壁の近くでは慎重に。';

  @override
  String get tipMachinery => '動く機械は少し触れただけで船体が壊れます。隙間ができるのを待とう。';

  @override
  String get tipShot => '砲台の砲弾に撃たれました。先に撃つか、射線に入らないように。';

  @override
  String get tipMeltdown => 'リアクターが爆発しました。リアクターを破壊したら、すぐパッドへ向かおう。';

  @override
  String get commsRouteArmed => '画面にルートを表示した。赤い ⊕ ごとに止まり、破線に沿って撃て。赤い点は射線内だ。';

  @override
  String get commsStarRules => 'スター：★ 配送、★★ 燃料を節約、★★★ もっと節約して時間内に。目標は燃料バーの下だ。';

  @override
  String commsShipIntro(String ship, String blurb) {
    return '搭乗機は $ship。$blurb';
  }

  @override
  String get commsCanister => '燃料キャニスターをマークした。通り抜けて燃料を補給しろ。';

  @override
  String commsCameraTipTouch(String mode) {
    return 'カメラ：$mode。ピンチでズーム。詳しくは 一時停止 → 設定 → カメラ。';
  }

  @override
  String commsCameraTipDesktop(String mode) {
    return 'カメラ：$mode。スクロールでズーム。詳しくは 一時停止 → 設定 → カメラ。';
  }

  @override
  String get commsDrillsSkipped => '今はそれで十分だ。ポッドをフックしに行け：上空を低くホバーしろ。';

  @override
  String get commsDrillsDone => '見事な飛行だ。次はポッド：上空を低くホバーすればフックが掛かる。';

  @override
  String get commsNoseDown => '機首が下だ！エンジンは機首の方向へ押す。噴かす前に上へ戻せ。';

  @override
  String get commsTiltFlat => '傾きで操舵するには、端末をハンドルのように立てて持て。';

  @override
  String get commsScrapeHint => 'シールドはゆっくりした接触なら耐える。速く岩に当たれば墜落だ。';

  @override
  String get commsTowTipDesktop => 'ライン操作は任せた：E でポッドを切り離し、Z と X で巻き上げ・繰り出し。';

  @override
  String get commsTowTipTouch => 'ライン操作は任せた：牽引 をタップでポッドを切り離し、ドラッグでラインを巻く。';

  @override
  String commsLegDelivered(int pod, int leg, int count) {
    return 'ポッド $pod 配送完了。燃料満タン、このパッドで記録した。区間 $leg/$count：ポッドをマーク。';
  }

  @override
  String get commsLeakPatched => '漏れは塞がった。いいぞ。';

  @override
  String get commsBeeGone => '蜂は消えた。いい振り払いだ。';

  @override
  String get commsCompactorEnding => 'コンパクターが切れかけている。余裕のある場所で元に戻る。';

  @override
  String get commsOvershieldUsed => 'オーバーシールドが防いだ。もう残っていない。';

  @override
  String get shipsFitTooBig => 'この坑道には幅が広すぎる';

  @override
  String get shipsFitLowLift => 'ここでは揚力不足';

  @override
  String get shipsFitLowFuel => 'このフライトにはタンクが小さい';

  @override
  String get shipsFitNeedsCannon => '砲台に機関砲が必要';

  @override
  String get shipsFitParOnly => '型式認定：認定対象の機体で飛ぶ';

  @override
  String get xpDailyChallenge => 'デイリー';

  @override
  String xpStreak(int days) {
    return '連続 ×$days';
  }

  @override
  String get xpFirstDelivery => '初配送';

  @override
  String xpNewStars(int count) {
    return '新スター ×$count';
  }

  @override
  String get xpRepeatDelivery => '再配送';

  @override
  String get xpPersonalBest => '自己ベスト';

  @override
  String get xpCleanFlight => 'クリーンフライト';

  @override
  String get xpReplayLimit => '本日のリプレイ XP 上限に到達';

  @override
  String get xpReactorEscape => 'リアクター脱出';

  @override
  String xpGrit(String curse) {
    return '根性：$curse';
  }

  @override
  String xpAchievement(String title) {
    return '実績：$title';
  }

  @override
  String garageGoalFreeAt(String item, String rank) {
    return '$item · $rank で無料';
  }

  @override
  String garageGoalCoinsToGo(String item, int coins) {
    return '$item · あと $coins 💰';
  }

  @override
  String xpGritSeason(int mul, String curse) {
    return '根性 ×$mul：$curse';
  }

  @override
  String get toastAceKicker => '塗装獲得 · DISPATCH ACE';

  @override
  String toastAceLine(int rank, String tier) {
    return '本日の $tier ランキング $rank位  ·  ガレージへ';
  }

  @override
  String get garageEarnedOnly => '獲得のみ';

  @override
  String get reminderChannelName => 'ミッションのお知らせ';

  @override
  String get reminderChannelDesc => 'デイリー便、連続記録、次の救援フライト';

  @override
  String reminderStreakTitle(int days) {
    return '$days日連続';
  }

  @override
  String get reminderStreakBodyA => '今日の便で記録をつなごう。1回飛ぶだけ。';

  @override
  String reminderStreakBodyB(int next) {
    return '今日1便飛べば、連続記録は $next 日に。';
  }

  @override
  String get reminderStalledRoute => 'あのフライトをまだ待っているぞ、パイロット。ルートガイドも準備できている。';

  @override
  String get reminderStalledRetry => 'あのフライトをまだ待っているぞ、パイロット。燃料は満タン、もう一度どうだ。';

  @override
  String reminderGateTitle(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '★$count',
    );
    return '$place まで $_temp0';
  }

  @override
  String reminderGateBodyA(String place) {
    return 'クリア済みのミッションをもっと少ない燃料で飛べば、$place が開く。';
  }

  @override
  String reminderGateBodyB(String place) {
    return 'クリア済みのミッションで評価を上げれば、$place が開く。';
  }

  @override
  String get reminderGearTitle => 'ハンガーより';

  @override
  String reminderGearBodyA(String gear) {
    return '$gear を買えるコインが貯まった。ガレージで取り置き中だ。';
  }

  @override
  String reminderGearBodyB(String gear) {
    return '$gear に手が届く。ガレージで取り置き中だ。';
  }

  @override
  String get reminderContractsTitle => '救援依頼';

  @override
  String get reminderContractsBodyA => '掲示板に新しい依頼が3件。全部こなせばボーナス XP。';

  @override
  String get reminderContractsBodyB => '新しい救援依頼が届いた。3件すべてでボーナス。';

  @override
  String get reminderDailyTitle => 'デイリー便';

  @override
  String get reminderDailyBodyA => '新しい救援フライトが掲示された。1回だけ、今日限り。';

  @override
  String get reminderDailyBodyB => '今日の便が出た：1フライト、ひとひねり、今日限り。';

  @override
  String reminderExpeditionBody(String brief) {
    return '遠征：$brief';
  }

  @override
  String reminderFarewellBodyA(String place, String cargo) {
    return '$place で次のフライトが待っている：$cargo。';
  }

  @override
  String reminderFarewellBodyB(String cargo, String place) {
    return 'the Narrows はまだパイロットを必要としている。$place で $cargo が待っている。';
  }

  @override
  String get storySkip => 'スキップ';

  @override
  String get storyNext => '次へ';

  @override
  String get storyContinue => '続ける';

  @override
  String storyChapter(int n) {
    return '第$n章';
  }

  @override
  String storyChapterComplete(int n) {
    return '第$n章 完';
  }

  @override
  String get storyActTwo => '第II幕';

  @override
  String get storyActTwoComplete => '第II幕 完';

  @override
  String get storyOperationLifeline => 'Lifeline 作戦';

  @override
  String get dailyStandardRun => '通常フライト';

  @override
  String get dailyStandardRunDesc => '通常の物理。';

  @override
  String get dailyLowGravity => '低重力';

  @override
  String get dailyLowGravityDesc => '重力半分 — ふわりと飛ぶ。';

  @override
  String get dailyHeavyHaul => '重量級';

  @override
  String get dailyHeavyHaulDesc => '重力増加 — 操縦が重い。';

  @override
  String get dailyFuelCrisis => '燃料危機';

  @override
  String get dailyFuelCrisisDesc => '燃料消費が2倍。';

  @override
  String get dailyFuelRich => '燃料潤沢';

  @override
  String get dailyFuelRichDesc => '燃料消費が半分。';

  @override
  String get dailyTestFlight => 'テストフライト';

  @override
  String dailyTestFlightDesc(String ship) {
    return '今日は $ship で飛ぶ。';
  }

  @override
  String get dailySalvageChaos => 'サルベージカオス';

  @override
  String get dailySalvageChaosDesc => 'ミステリーキャッシュが3つ。恩恵か呪いか：50/50。';

  @override
  String get shipBlurbKestrel => '標準的な輸送機。バランスが良く扱いやすい。';

  @override
  String get shipBlurbHopper => '軽量偵察機。旋回が速く、タンクは小さい。';

  @override
  String get shipBlurbMule => '重量級リフター。大きなエンジンとタンク、旋回は遅い。';

  @override
  String get shipBlurbSkate => '安定化機。手を離すと自動で水平に戻る。';

  @override
  String get shipBlurbVector => 'フライ・バイ・ワイヤ。噴射中は重力を打ち消す。';

  @override
  String get shipBlurbTalon => '武装護衛機。機首に機関砲、射撃は燃料を消費。';

  @override
  String get gearBlurbRopeCable => '硬く素直。基準となる装備。';

  @override
  String get gearBlurbRopeChain => '重い鎖が揺れを抑えるが、積荷が重くなる。';

  @override
  String get gearBlurbRopeBraided => '少し遠くから掴み、急停止で伸びる。揺れは大きめ。';

  @override
  String get gearBlurbRopeEnergy => 'ホバー中にポッドを掴む。弾力があり、停止時に跳ねる。';

  @override
  String get gearBlurbRopeNeon => '非常に伸縮性が高い：衝撃を吸収し、ポッドを弾き出す。精度は低い。';

  @override
  String get gearBlurbRopeTractor => 'ラインなしで遠くからロック。燃料を消費し、岩でビームが切れる。';

  @override
  String get gearBlurbKitNone => '出荷時のままの機体。';

  @override
  String get gearBlurbKitGyro => '手を離すと機体を水平に戻す。燃料消費 6% 増。';

  @override
  String get gearBlurbKitVerniers => '旋回 25% 高速。タンク 10% 縮小。';

  @override
  String get gearBlurbKitDampers => '漂流がすぐ収まり、停止とホバーが楽。速度は落ち、燃料 8% 増。';

  @override
  String get weaponBlurbCannon =>
      'Talon の機首砲。1発ごとに燃料を消費。砲台を破壊し砲弾を撃ち落とすが、岩や機械には弾かれる。';

  @override
  String get weaponBlurbDemoCharge =>
      '機体の周囲に衝撃波：範囲内の障害物と砲台をすべて破壊し、飛来する弾を払い、岩に穴を開ける。船体は守られるが、ポッドは押し飛ばされる。';

  @override
  String get weaponBlurbGravityBomb =>
      '機体下部から投下して落とす：その場の引力に従って落ち（風や重力井戸で曲がる）、接触で炸裂。';

  @override
  String get weaponBlurbMiningLaser =>
      '長押しで切断。機首から短いビームを出し、岩を掘り進み、機械を切り裂き、横切る砲弾を焼く。弾薬はビームの秒数。';

  @override
  String get weaponBlurbSeeker => '視界内で最も近い砲台、リアクター、障害物にロックし、自ら誘導して向かう。';

  @override
  String get weaponBlurbFlak => '扇状に5発の散弾。振り子や小型砲台を素早く片付けるが、岩には効かない。';

  @override
  String get salvageQuipOvershield => 'Overshield 展開。一撃を肩代わりしてくれる。';

  @override
  String get salvageBlurbOvershield => '10秒以内の次の墜落か砲弾を弾き返す。';

  @override
  String get salvageQuipTopOff => '予備燃料が入っていた。満タンだ。';

  @override
  String get salvageBlurbTopOff => 'その場でタンクの3分の1を補給。';

  @override
  String get salvageQuipAfterburner => 'アフターバーナーキットだ。推力増、燃料はそのまま。';

  @override
  String get salvageBlurbAfterburner => '8秒間推力 40% 増、燃料の追加消費なし。';

  @override
  String get salvageQuipFuelSaver => '燃料節約装置オン。好きなだけ噴かせ。';

  @override
  String get salvageBlurbFuelSaver => '10秒間エンジンが燃料を消費しない。';

  @override
  String get salvageQuipStealth => 'ステルスフィールドだ。砲台からは見えない。';

  @override
  String get salvageBlurbStealth => '8秒間、砲台がロックできない。';

  @override
  String get salvageQuipCompactor => 'コンパクターだ！ポケットサイズになった。今のうちに隙間を抜けろ。';

  @override
  String get salvageBlurbCompactor => '15秒間、機体が 70% に縮む。余裕のある場所で元に戻る。';

  @override
  String get salvageQuipChrono => 'クロノフィールド。すべてが遅くなる。落ち着いていけ。';

  @override
  String get salvageBlurbChrono => '6秒間、洞窟が 60% の速度で動く。';

  @override
  String get salvageQuipAntiGrav => '反重力バブル。羽のように軽い。';

  @override
  String get salvageBlurbAntiGrav => '10秒間、機体とポッドへの引力が半分に。';

  @override
  String salvageQuipLucky(int coins) {
    return 'お宝だ！持ち帰れ：配送で +$coins コイン。';
  }

  @override
  String salvageBlurbLucky(int coins) {
    return '+$coins コイン、配送すれば支払われる。';
  }

  @override
  String get salvageQuipAmmoCache => '中に弾薬がある。発射ボタンを確認しろ。';

  @override
  String get salvageBlurbAmmoCache => 'このフライト用にランダムな武器の弾薬。';

  @override
  String get salvageQuipSwarmSting => '巣だったか。機体が腫れてきた。回転して振り払え！';

  @override
  String get salvageBlurbSwarmSting => '蜂が船体を刺す：10秒間膨らむ。回転で振り払える。';

  @override
  String get salvageQuipFuelLeak => '罠だ！燃料が漏れている。着地して塞げ。';

  @override
  String get salvageBlurbFuelLeak => '8秒間燃料消費が2倍。着地で塞がる。';

  @override
  String get salvageQuipSporeTrip => '胞子だったか。景色が…ゆがむかも。計器を信じろ。';

  @override
  String get salvageBlurbSporeTrip => '異星の胞子：8秒間、洞窟がゆがみ揺らめく。';

  @override
  String get salvageQuipCrossedWires => 'ショートした！左が右、右が左だ。慎重にな。';

  @override
  String get salvageBlurbCrossedWires => '5秒間、操舵の左右が入れ替わる（パッド付近では起きない）。';

  @override
  String get salvageQuipSputter => '燃料が汚れている。エンジンが咳き込んでいる。';

  @override
  String get salvageBlurbSputter => '6秒間、毎秒一瞬エンジンが止まる。';

  @override
  String get salvageQuipBlackout => '消灯！ヘッドランプだけだ。ミニマップを使え。';

  @override
  String get salvageBlurbBlackout => '8秒間、ヘッドランプだけが洞窟を照らす。';

  @override
  String get salvageQuipHiccups => 'ジャイロのしゃっくりだ。しっかり…ヒック！';

  @override
  String get salvageBlurbHiccups => '6秒間、ジャイロが機首を揺さぶる。';

  @override
  String get salvageQuipHeavyHeart => '何かがポッドに潜り込んだ。重くなったぞ。';

  @override
  String get salvageBlurbHeavyHeart => '10秒間、牽引中のポッドが 40% 重くなる。';

  @override
  String get salvageQuipFlareBeacon => 'フレアが船体に貼り付いた。全砲台に居場所がバレている！';

  @override
  String get salvageBlurbFlareBeacon => '6秒間、砲台の装填が 50% 速くなる。';

  @override
  String get seasonBlurbMidwinterAirlift => '遺物キャッシュと恩恵が増え、ラッキーな発見は2倍。';

  @override
  String get seasonLineMidwinterAirlift =>
      'Midwinter Airlift 開催中。遺物キャッシュが増え、ラッキーな発見は報酬2倍だ。';

  @override
  String get seasonBlurbRelicStorm => '遺物が暴れる：キャッシュも呪いも増え、根性報酬は2倍。';

  @override
  String get seasonLineRelicStorm =>
      '洞窟が激しく唸っている。遺物の目覚め方がおかしい。呪いを抱えて帰還すれば、根性報酬は2倍だ。';

  @override
  String get achDescFirstHaul => '最初のミッションをクリアする。';

  @override
  String get achDescFuelMiser => '燃料を 85% 以上残してレベルをクリアする。';

  @override
  String get achDescSpeedHauler => 'いずれかのレベルを30秒未満でクリアする。';

  @override
  String get achDescNoScratch => 'やり直しなしで5レベル連続クリアする。';

  @override
  String get achDescPerfectPilot => '全レベルで★3を獲得する。';

  @override
  String get achDescLevel10 => 'ミッション10に到達する。';

  @override
  String get achDescLevel20 => '全ミッションをクリアする。';

  @override
  String get achDescDailyPilot => 'デイリーをクリアする。';

  @override
  String get achDescCargoSwinger => 'ロープを付けて着陸前に貨物を360°振り回す。';

  @override
  String get achDescRankCommercial => 'Commercial Pilot の免許を取得する。';

  @override
  String get achDescRankCaptain => 'Captain に昇進する。';

  @override
  String get achDescRankChief => 'パイロットキャリアの頂点に立つ。';

  @override
  String get achDescFullManifest => '1日の依頼をすべて達成する。';

  @override
  String get achDescWeekOnDuty => 'デイリーを7日連続でクリアする。';

  @override
  String get achDescCenturyHauler => '貨物を100回配送する。';

  @override
  String get achDescFleetQualified => '全機体の型式認定を取得する。';

  @override
  String get achDescOffType => '指定機以外の機体でミッションの★3を獲得する。';

  @override
  String get achDescStormRider => '風のあるミッションで★3を獲得する。';

  @override
  String get achDescOrbitalMechanic => '重力井戸のあるミッションで★3を獲得する。';

  @override
  String get achDescHeavyLifter => '1.5 g 以上で貨物を配送する。';

  @override
  String get achDescTestPilot => 'テストフライトのデイリーをクリアする。';

  @override
  String get achDescWeaponsHot => '防衛砲台を初めて破壊する。';

  @override
  String get achDescMeltdownEscape => 'リアクターコアを破壊し、爆発前に配送する。';

  @override
  String get achDescHoldFire => '防衛のあるミッションを武装機で一発も撃たずに配送する。';

  @override
  String get achDescHotRefuel => '飛行中に燃料キャニスターを10個集める。';

  @override
  String get achDescOpenedTheBox => '初めてミステリーキャッシュを開ける。';

  @override
  String get achDescGambler => 'ミステリーキャッシュを50個開ける。';

  @override
  String get achDescGhostProtocol => 'Stealth Field 中に砲台の照準内を飛び抜ける。';

  @override
  String get achDescBeeLieveIt => 'Swarm Sting で膨らんだまま配送する。';

  @override
  String get achDescBadTrip => 'Spore Trip 中に配送する。';

  @override
  String get achDescShakeItOff => 'Swarm Sting の蜂を効果切れ前に回転で振り払う。';

  @override
  String get achDescClover => '恩恵を3回連続で引く。';

  @override
  String get achDescSalvageCollector => 'サルベージ効果をすべて発見する（日誌を参照）。';

  @override
  String get achDescFlawlessWorld => '1つのワールドの全ミッションをパーフェクトで飛ぶ：★3で接触ゼロ。';

  @override
  String get rankPerkStudent => 'ようこそ';

  @override
  String get rankPerkPrivate => '銀の翼章';

  @override
  String get rankPerkCommercial => '通貨 +5% · 毎日の依頼';

  @override
  String get rankPerkSecondOfficer => '牽引具 Long Line';

  @override
  String get rankPerkFirstOfficer => '通貨 +10% · 塗装 Carbon';

  @override
  String get rankPerkSeniorFirstOfficer => '噴射炎 Afterburner';

  @override
  String get rankPerkCaptain => '通貨 +15% · 塗装 Captain\'s Gold Trim';

  @override
  String get rankPerkSeniorCaptain => '指揮官の星章';

  @override
  String get rankPerkTrainingCaptain => '教官の月桂章';

  @override
  String get rankPerkChiefPilot => '通貨 +20% · 噴射炎 Aurora';

  @override
  String get looksEarnHowDispatchAce => 'デイリー便のランキングでトップ10に入る';

  @override
  String garageEarnOnlyLocked(String item, String how) {
    return '$item は購入できません：入手するには$how。';
  }

  @override
  String shareResult(String time, int fuel) {
    return '$time · 燃料残り $fuel%';
  }

  @override
  String shareDailyText(String tier, String result, String extra, String url) {
    return '今日の Narrow Haul デイリー便（$tier パイロット）：$result で配送。$extra 君は超えられる？ $url';
  }

  @override
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  ) {
    return 'Narrow Haul で「$mission」（$world）を配送：$result。$extra $url';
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
    return 'Narrow Haul で $cargo を「$mission」（$world）経由で輸送：$result。$extra $url';
  }

  @override
  String shareCardDailyHeader(String tier) {
    return 'デイリー便 · $tier パイロット';
  }

  @override
  String get shareCardTime => 'タイム';

  @override
  String get shareCardFuelLeft => '残り燃料';

  @override
  String get shareCardTagline => '君は超えられる？';

  @override
  String get shareCardStart => 'スタート';
}
