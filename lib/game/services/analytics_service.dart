
import 'package:flutter/foundation.dart';
import 'package:narrow_haul/game/env.dart';

/// Gameplay analytics (Firebase Analytics on Android / iOS release builds).
///
/// Like [ErrorReporter], the backend plugs in through [sink] and
/// [userPropertySink]; without one (tests, desktop, debug) events are only
/// printed in debug builds. Every call fails safe. Events carry level ids and
/// numbers only, never anything personal. Firebase's recommended names are
/// used where one exists (`level_start`, `level_end`, `level_up`, …), so its
/// standard reports pick them up.
class Analytics {
  Analytics._();

  /// Forwards each event (set once by the Firebase setup in `main.dart`).
  static void Function(String name, Map<String, Object> params)? sink;

  /// Forwards each user property (null clears it).
  static void Function(String name, String? value)? userPropertySink;

  /// Events logged in this process, newest last (tests read it).
  @visibleForTesting
  static final List<(String, Map<String, Object>)> debugLog = [];

  static void log(String name, [Map<String, Object?> params = const {}]) {
    // Firebase takes only strings and numbers: bools become 0/1, doubles are
    // rounded to keep the reports readable, nulls are dropped.
    final clean = <String, Object>{
      for (final e in params.entries)
        if (e.value != null) e.key: _value(e.value!),
    };
    if (kDebugMode) {
      debugLog.add((name, clean));
      if (debugLog.length > 200) debugLog.removeAt(0);
      if (!_underTest) debugPrint('Analytics: $name $clean');
    }
    try {
      sink?.call(name, clean);
    } catch (_) {
      // Analytics must never break the game.
    }
  }

  /// Time since the app started ([markAppStart] in `main`, else since this
  /// class was first used).
  static final Stopwatch _sinceStart = Stopwatch()..start();

  /// Starts the app clock that [introDone] measures from.
  static void markAppStart() {
    if (!_sinceStart.isRunning) _sinceStart.start();
  }

  /// Seconds since [markAppStart].
  static double get secondsSinceStart => _sinceStart.elapsedMicroseconds / 1e6;

  /// `flutter test` (incl. the autopilot) keeps quiet; tests read [debugLog].
  static bool get _underTest => kInFlutterTest;

  static void setUserProperty(String name, String? value) {
    try {
      userPropertySink?.call(name, value);
    } catch (_) {}
  }

  static Object _value(Object v) => switch (v) {
    bool b => b ? 1 : 0,
    double d => (d * 100).roundToDouble() / 100,
    num n => n,
    _ => v.toString().length > 100 ? v.toString().substring(0, 100) : '$v',
  };

  // ── Flights ───────────────────────────────────────────────────────────────

  /// A flight begins (fresh load, retry, next level or daily). [attempt]
  /// counts loads of this level since the player last switched levels.
  /// [fresh] (tut_01 only): a fresh career, flown before any story.
  static void levelStart({
    required String levelId,
    required String world,
    required String ship,
    required String par,
    required String rope,
    required String mode,
    required int attempt,
    required bool guided,
    bool? fresh,
  }) => log('level_start', {
    'level_name': levelId,
    'world': world,
    'ship': ship,
    'par_ship': par,
    'rope': rope,
    'mode': mode,
    'attempt': attempt,
    'guided': guided,
    'fresh': ?fresh,
  });

  /// The ship was lost. [x]/[y] are the wreck's position in whole metres, so
  /// crash hot spots per level can be mapped from the export.
  static void levelFail({
    required String levelId,
    required String cause,
    required int attempt,
    required double seconds,
    required double fuelLeft,
    required bool towing,
    required int x,
    required int y,
    required String mode,
    String crashKind = '',
    int tilt = 0,
  }) => log('level_fail', {
    'level_name': levelId,
    'cause': cause,
    'crash_kind': crashKind,
    'tilt': tilt,
    'attempt': attempt,
    'seconds': seconds,
    'fuel_left_pct': (fuelLeft * 100).round(),
    'towing': towing,
    'x': x,
    'y': y,
    'mode': mode,
  });

  /// Both ship and pod landed on the pad.
  static void levelEnd({
    required String levelId,
    required int stars,
    required int prevStars,
    required int attempt,
    required double seconds,
    required double fuelLeft,
    required bool guided,
    required bool continued,
    required bool carriedAmmo,
    required String mode,
    String ship = '',
    int noseDownWarnings = 0,
    String steer = '',
    String camera = '',
  }) => log('level_end', {
    'level_name': levelId,
    'ship': ship,
    'success': 1,
    'stars': stars,
    'first_clear': prevStars == 0,
    'new_stars': stars > prevStars ? stars - prevStars : 0,
    'attempt': attempt,
    'seconds': seconds,
    'fuel_left_pct': (fuelLeft * 100).round(),
    'guided': guided,
    'continued': continued,
    'carried_ammo': carriedAmmo,
    'mode': mode,
    'nose_down_warnings': noseDownWarnings,
    'steer': steer,
    'camera': camera,
  });

  /// The player left a flight in progress ([reason]: `menu` or `restart`).
  static void levelQuit({
    required String levelId,
    required String reason,
    required double seconds,
    required bool launched,
  }) => log('level_quit', {
    'level_name': levelId,
    'reason': reason,
    'seconds': seconds,
    'launched': launched,
  });

  static void routeShown(String levelId) =>
      log('route_shown', {'level_name': levelId});

  static void demoWatched(String levelId) =>
      log('demo_watched', {'level_name': levelId});

  static void tutorialComplete() => log('tutorial_complete');

  /// A step of the first flights ([step]: `drill_1`…, `drills_done`,
  /// `drills_skipped`, `hooked`), for the onboarding funnel.
  static void tutorialStep(String step, {required String levelId}) =>
      log('tutorial_step', {'step': step, 'level_name': levelId});

  static void worldUnlocked(String worldId) =>
      log('world_unlocked', {'world': worldId});

  // ── First session & screens ───────────────────────────────────────────────

  /// The start-up cover closed: the first-launch credits or the launch
  /// intro ([kind]), [seconds] after the app started; [skipped] when a tap
  /// or the back key closed it early.
  static void introDone({required String kind, required double seconds, required bool skipped}) =>
      log('intro_done', {
        'kind': kind,
        'seconds': (seconds * 10).roundToDouble() / 10,
        'skipped': skipped,
      });

  /// A mission briefing opened ([from]: `map`, `hangar_launch`,
  /// `next_mission` or `daily`).
  static void briefingOpened(String levelId, String from) =>
      log('briefing_opened', {'level_name': levelId, 'from': from});

  /// A purchase offer came on screen ([placement]: `briefing_full_game`,
  /// `ship_offer`, `result_soft_offer`, `settings_buy`, `armory`).
  static void offerShown(String placement) =>
      log('offer_shown', {'placement': placement});

  /// A rewarded-ad button became visible (its [placement] as in
  /// `rewarded_ad`).
  static void rewardedOffered(String placement) =>
      log('rewarded_offered', {'placement': placement});

  /// A setting changed ([key] / [value]: short enum names, `on` / `off`).
  static void settingChanged(String key, String value) =>
      log('setting_changed', {'key': key, 'setting_value': value});

  /// A screen (Flame overlay id) came up.
  static void screenView(String screen) =>
      log('screen_view', {'screen_name': screen, 'screen_class': screen});

  // ── Career & economy ──────────────────────────────────────────────────────

  static void rankUp(int rankIndex, String rankTitle) =>
      log('level_up', {'level': rankIndex, 'character': rankTitle});

  static void achievement(String id) =>
      log('unlock_achievement', {'achievement_id': id});

  /// The Dispatch Ace livery won: top-10 [rank] on the [tier] daily board.
  static void dispatchAce(String tier, int rank) =>
      log('dispatch_ace', {'tier': tier, 'rank': rank});

  static void earnCoins(int amount, String source) => log(
    'earn_virtual_currency',
    {'virtual_currency_name': 'coins', 'value': amount, 'source': source},
  );

  static void spendCoins(int amount, String item) => log(
    'spend_virtual_currency',
    {'virtual_currency_name': 'coins', 'value': amount, 'item_name': item},
  );

  /// A ship joined the fleet ([source]: `rating`, `coins` or `iap`; for an
  /// IAP [shipId] is the product id).
  static void shipUnlock(String shipId, String source) =>
      log('ship_unlock', {'ship': shipId, 'source': source});

  /// The pilot picked a ship ([where]: `garage` or `briefing`).
  static void shipSelected(String shipId, String where) =>
      log('ship_selected', {'ship': shipId, 'where': where});

  static void weaponUsed(String weaponId, {required bool carried}) =>
      log('weapon_used', {'weapon': weaponId, 'carried': carried});

  static void crateCollected(String weaponId) =>
      log('crate_collected', {'weapon': weaponId});

  /// A mystery salvage cache opened: what it rolled, and the salvage
  /// season's id (`none` outside one).
  static void salvageOpened(String effect, {required bool good, String? season}) =>
      log('salvage_opened', {'effect': effect, 'good': good, 'season': season ?? 'none'});

  // ── Reminders ─────────────────────────────────────────────────────────────

  /// The answer to the reminder question or the Settings toggle: `where` is
  /// ask / settings; `granted` false when the OS permission was refused.
  static void reminderOptIn({required bool on, required String where, bool granted = true}) =>
      log('reminder_opt_in', {'on': on, 'where': where, 'granted': granted});

  /// The app was opened from a reminder (its kind: streak / daily / gear /
  /// mission).
  static void reminderOpened(String kind) => log('reminder_opened', {'kind': kind});

  /// The app was opened by a `narrowhaul://` link (route name only: daily /
  /// event / hangar).
  static void deepLinkOpened(String target) =>
      log('deep_link_opened', {'target': target});

  // ── Word of mouth ─────────────────────────────────────────────────────────

  /// The store's rating sheet was requested (the store may not show it).
  static void reviewAsked(String levelId, int ask) =>
      log('review_asked', {'level': levelId, 'ask': ask});

  /// The result screen's Share was tapped; `daily` for a dispatch run,
  /// `image` when the share card went with the text.
  static void runShared(
    String levelId, {
    required bool daily,
    bool image = false,
  }) => log('run_shared', {'level': levelId, 'daily': daily, 'image': image});

  // ── Ads & purchases ───────────────────────────────────────────────────────

  static void rewardedAd(String placement, {required bool earned}) =>
      log('rewarded_ad', {'placement': placement, 'earned': earned});

  static void interstitialShown() => log('interstitial_shown');

  /// The player tapped buy (the store's own `in_app_purchase` event carries
  /// the price once it completes).
  static void purchaseAttempt(String productId) =>
      log('purchase_attempt', {'product_id': productId});

  /// What the store reported: purchased / restored / pending / canceled /
  /// error.
  static void purchaseResult(String productId, String status) =>
      log('purchase_result', {'product_id': productId, 'status': status});
}
