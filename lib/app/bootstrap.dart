import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:narrow_haul/firebase_options.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/error_reporter.dart';
import 'package:narrow_haul/game/services/first_start.dart';
import 'package:narrow_haul/game/services/games_service.dart';
import 'package:narrow_haul/game/services/monetization_service.dart';

// Start-up work that main() kicks off: licences, Firebase, and the ad /
// store / games services once the first-launch credits are gone.

/// Licences for bundled assets that don't come from a package, shown in
/// Settings → Licenses.
void registerLicenses() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'RussoOne',
    ], await rootBundle.loadString('assets/fonts/OFL.txt'));
  });
  LicenseRegistry.addLicense(() async* {
    yield const LicenseEntryWithLineBreaks(
      ['Music'],
      'Music and level-start sound: "Space Music Pack" by Goose Ninja '
      '(https://gooseninja.itch.io/space-music-pack). Additional music by '
      'maksymmalko, paulyudin, starostin and tatamusic via Pixabay '
      '(Pixabay Content License).',
    );
  });
}

/// Ads, the store and Play Games / Game Center, once the first-launch
/// credits are gone.
void startServicesAfterCredits(NarrowHaulGame game) {
  final credits = game.creditsVisible;
  var started = false;
  late final VoidCallback listener;
  void start() {
    if (started) return;
    started = true;
    credits.removeListener(listener);
    unawaited(MonetizationService.instance.init());
    // Play Games / Game Center sign-in after the consent form and the iOS
    // tracking prompt: its sheet on screen makes iOS drop the ATT request.
    // A fresh install waits longer, for its first delivery (or Settings),
    // so a new pilot reaches the controls without a sign-in sheet.
    unawaited(
      MonetizationService.instance.privacyPromptsDone
          .timeout(const Duration(seconds: 60), onTimeout: () {})
          .then((_) => startGamesService()),
    );
  }

  listener = () {
    if (!credits.value) start();
  };
  if (!credits.value) {
    start();
    return;
  }
  credits.addListener(listener);
  // Safety net: the credits never take this long.
  Timer(const Duration(seconds: 20), start);
}

/// Play Games / Game Center sign-in: now for a returning pilot, after the
/// first delivery or Settings on a fresh career ([FirstStart]). Only Game
/// Center puts a sheet on screen; Play Games v2 signs in silently, so Android
/// always signs in now (a reinstall gets its cloud save back at once).
/// [backend] and [signInShowsSheet] are for tests.
Future<void> startGamesService({
  GamesBackend? backend,
  bool? signInShowsSheet,
}) {
  final sheet = signInShowsSheet ?? (!kIsWeb && Platform.isIOS);
  return sheet && FirstStart.isFreshCareer()
      ? GamesService.initDeferred(backend: backend)
      : GamesService.init(backend: backend);
}

/// Firebase (Android / iOS only). Crashlytics: native crashes are captured by
/// the SDK, Dart errors arrive through [ErrorReporter.sink]. Analytics:
/// installs, retention and purchases are automatic, gameplay events come
/// through [Analytics.sink]. Both are off in debug builds so development runs
/// don't fill the dashboards. Capped at 5 s so the game always starts
/// (offline it's local and quick; on a time-out reports just stay off).
Future<void> initFirebase() async {
  if (kIsWeb || !(Platform.isAndroid || Platform.isIOS)) return;
  try {
    await _connectFirebase().timeout(const Duration(seconds: 5));
  } catch (e, st) {
    ErrorReporter.report(e, st, context: 'firebase init');
  }
}

/// Crash reports and analytics go to the live Firebase project only from
/// release builds (profile builds are playtests: they'd skew the
/// dashboards). `--dart-define=FIREBASE_COLLECT=true` turns them on in a
/// profile build, e.g. for a DebugView check.
const bool _firebaseCollect =
    kReleaseMode || bool.fromEnvironment('FIREBASE_COLLECT');

Future<void> _connectFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final crashlytics = FirebaseCrashlytics.instance;
  await crashlytics.setCrashlyticsCollectionEnabled(_firebaseCollect);
  ErrorReporter.sink = (error, stack, context) => crashlytics.recordError(
    error,
    stack,
    reason: context,
    fatal: context == 'uncaught',
  );
  final analytics = FirebaseAnalytics.instance;
  // Firebase Test Lab / Play pre-launch robots: no Analytics (they'd skew
  // the first-session funnel), crash reports stay on.
  final robot = await _isTestLabDevice();
  await analytics.setAnalyticsCollectionEnabled(_firebaseCollect && !robot);
  Analytics.sink = (name, params) =>
      analytics.logEvent(name: name, parameters: params);
  Analytics.userPropertySink = (name, value) =>
      analytics.setUserProperty(name: name, value: value);
}

const _deviceChannel = MethodChannel('narrow_haul/device');

/// Android: `Settings.System` "firebase.test.lab" is "true" on Firebase Test
/// Lab and Play pre-launch report devices. Any error means a real device.
Future<bool> _isTestLabDevice() async {
  if (!Platform.isAndroid) return false;
  try {
    return await _deviceChannel.invokeMethod<bool>('isTestLab') ?? false;
  } catch (_) {
    return false;
  }
}
