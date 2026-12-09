import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('pt', 'BR'),
  ];

  /// Settings screen header, all caps.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settingsTitle;

  /// Settings: heading of the left column (sound, controls, camera).
  ///
  /// In en, this message translates to:
  /// **'Cockpit'**
  String get settingsCockpit;

  /// Settings: heading of the right column (purchases, links).
  ///
  /// In en, this message translates to:
  /// **'Account & info'**
  String get settingsAccountInfo;

  /// Screen-reader label of a settings row that cycles through options, e.g. 'Camera: Dynamic'.
  ///
  /// In en, this message translates to:
  /// **'{title}: {value}'**
  String settingsPresetSemantics(String title, String value);

  /// No description provided for @settingsSoundEffects.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get settingsSoundEffects;

  /// No description provided for @settingsMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get settingsMusic;

  /// No description provided for @settingsVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get settingsVibration;

  /// One-line subtitle: what vibrates.
  ///
  /// In en, this message translates to:
  /// **'Crash, landing and rope hook'**
  String get settingsVibrationBlurb;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// One-line subtitle of the Reminders toggle. 'Daily dispatch' is the game's daily challenge.
  ///
  /// In en, this message translates to:
  /// **'Daily dispatch and the next run, at most once a day'**
  String get settingsRemindersBlurb;

  /// SnackBar when the OS blocks notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Narrow Haul. Turn them on in the phone\'s Settings.'**
  String get settingsRemindersBlocked;

  /// No description provided for @settingsLeftHanded.
  ///
  /// In en, this message translates to:
  /// **'Left-handed controls'**
  String get settingsLeftHanded;

  /// No description provided for @settingsLeftHandedBlurb.
  ///
  /// In en, this message translates to:
  /// **'Thrust on the left, steering on the right'**
  String get settingsLeftHandedBlurb;

  /// No description provided for @settingsMinimap.
  ///
  /// In en, this message translates to:
  /// **'Minimap'**
  String get settingsMinimap;

  /// Settings row: choose tilt or joystick steering.
  ///
  /// In en, this message translates to:
  /// **'Steer with'**
  String get settingsSteerWith;

  /// Option chip: steer by tilting the phone. Short.
  ///
  /// In en, this message translates to:
  /// **'Tilt'**
  String get settingsSteerTilt;

  /// No description provided for @settingsSteerTiltBlurb.
  ///
  /// In en, this message translates to:
  /// **'Tilt the phone like a wheel, no stick on screen'**
  String get settingsSteerTiltBlurb;

  /// Option chip (steer with the on-screen joystick) and the title of the joystick mode row. Short.
  ///
  /// In en, this message translates to:
  /// **'Joystick'**
  String get settingsJoystick;

  /// No description provided for @settingsSteerJoystickBlurb.
  ///
  /// In en, this message translates to:
  /// **'The on-screen stick'**
  String get settingsSteerJoystickBlurb;

  /// Joystick mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get settingsSteerClassic;

  /// No description provided for @settingsSteerClassicBlurb.
  ///
  /// In en, this message translates to:
  /// **'One speed, full stick = ship turn rate'**
  String get settingsSteerClassicBlurb;

  /// Joystick mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Two-speed'**
  String get settingsSteerTwoSpeed;

  /// The gold notch is a mark drawn on the steering dial.
  ///
  /// In en, this message translates to:
  /// **'Precise inside, fast past the gold notch'**
  String get settingsSteerTwoSpeedBlurb;

  /// Joystick mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get settingsSteerSmooth;

  /// No description provided for @settingsSteerSmoothBlurb.
  ///
  /// In en, this message translates to:
  /// **'Two-speed with inertia, eases in and out'**
  String get settingsSteerSmoothBlurb;

  /// Joystick mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Agile'**
  String get settingsSteerAgile;

  /// No description provided for @settingsSteerAgileBlurb.
  ///
  /// In en, this message translates to:
  /// **'Fast everywhere: half stick = ship turn rate'**
  String get settingsSteerAgileBlurb;

  /// Joystick mode name (the nose points where the stick points), short chip label.
  ///
  /// In en, this message translates to:
  /// **'Point'**
  String get settingsSteerPoint;

  /// No description provided for @settingsSteerPointBlurb.
  ///
  /// In en, this message translates to:
  /// **'The nose turns to where you point the stick'**
  String get settingsSteerPointBlurb;

  /// No description provided for @settingsTiltMode.
  ///
  /// In en, this message translates to:
  /// **'Tilt mode'**
  String get settingsTiltMode;

  /// Tilt mode name: the ship's angle follows the phone's. Short chip label.
  ///
  /// In en, this message translates to:
  /// **'Angle'**
  String get settingsTiltAngle;

  /// No description provided for @settingsTiltAngleBlurb.
  ///
  /// In en, this message translates to:
  /// **'The nose follows the phone\'s lean'**
  String get settingsTiltAngleBlurb;

  /// Tilt mode name: the lean sets the turn speed. Short chip label.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get settingsTiltSpeed;

  /// No description provided for @settingsTiltSpeedBlurb.
  ///
  /// In en, this message translates to:
  /// **'Lean to turn, like the stick'**
  String get settingsTiltSpeedBlurb;

  /// No description provided for @settingsTiltSensitivity.
  ///
  /// In en, this message translates to:
  /// **'Tilt sensitivity'**
  String get settingsTiltSensitivity;

  /// Tilt sensitivity level, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get settingsTiltLow;

  /// No description provided for @settingsTiltLowBlurb.
  ///
  /// In en, this message translates to:
  /// **'Lean further to turn'**
  String get settingsTiltLowBlurb;

  /// Tilt sensitivity level, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get settingsTiltNormal;

  /// No description provided for @settingsTiltNormalBlurb.
  ///
  /// In en, this message translates to:
  /// **'A small lean turns the nose'**
  String get settingsTiltNormalBlurb;

  /// Tilt sensitivity level, short chip label.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get settingsTiltHigh;

  /// No description provided for @settingsTiltHighBlurb.
  ///
  /// In en, this message translates to:
  /// **'The slightest lean turns it'**
  String get settingsTiltHighBlurb;

  /// No description provided for @settingsCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get settingsCamera;

  /// Camera mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Dynamic'**
  String get settingsCameraDynamic;

  /// No description provided for @settingsCameraDynamicBlurb.
  ///
  /// In en, this message translates to:
  /// **'Zooms out when fast, in when you let go'**
  String get settingsCameraDynamicBlurb;

  /// Camera mode name (the view leads where the ship flies), short chip label.
  ///
  /// In en, this message translates to:
  /// **'Look-ahead'**
  String get settingsCameraLookAhead;

  /// No description provided for @settingsCameraLookAheadBlurb.
  ///
  /// In en, this message translates to:
  /// **'Leads where you fly, opens up while towing'**
  String get settingsCameraLookAheadBlurb;

  /// Camera mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Centred'**
  String get settingsCameraCentred;

  /// No description provided for @settingsCameraCentredBlurb.
  ///
  /// In en, this message translates to:
  /// **'Locked on the ship, no zooming'**
  String get settingsCameraCentredBlurb;

  /// Camera mode name, short chip label.
  ///
  /// In en, this message translates to:
  /// **'Wide'**
  String get settingsCameraWide;

  /// No description provided for @settingsCameraWideBlurb.
  ///
  /// In en, this message translates to:
  /// **'See more of the cave, smaller ship'**
  String get settingsCameraWideBlurb;

  /// Camera mode name, short chip label. The 80s cave-flyer camera: a still view that scrolls only when the ship nears the screen edge.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get settingsCameraClassic;

  /// No description provided for @settingsCameraClassicBlurb.
  ///
  /// In en, this message translates to:
  /// **'Still view, scrolls only at the screen edge'**
  String get settingsCameraClassicBlurb;

  /// No description provided for @settingsZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get settingsZoom;

  /// No description provided for @settingsZoomBlurb.
  ///
  /// In en, this message translates to:
  /// **'Pinch with two fingers in flight (mouse wheel or + / −)'**
  String get settingsZoomBlurb;

  /// No description provided for @settingsZoomBlurbReset.
  ///
  /// In en, this message translates to:
  /// **'Tap to reset · pinch with two fingers in flight'**
  String get settingsZoomBlurbReset;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get settingsPrivacyPolicy;

  /// Link to the support web page.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback · ideas'**
  String get settingsFeedback;

  /// Replays the credits screen; 'Approved by' is its title (the kids who approved the game).
  ///
  /// In en, this message translates to:
  /// **'Credits · Approved by'**
  String get settingsCredits;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get settingsLicenses;

  /// No description provided for @settingsResetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get settingsResetProgress;

  /// No description provided for @settingsResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset progress?'**
  String get settingsResetTitle;

  /// Button label in the reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get settingsResetButton;

  /// No description provided for @settingsResetBody.
  ///
  /// In en, this message translates to:
  /// **'This erases your stars, times, rank, coins, achievements and Garage items. Purchases (ad removal, Supporter Livery), the Dispatch Ace livery and settings are kept. This cannot be undone.'**
  String get settingsResetBody;

  /// {platform} is 'Game Center' or 'Play Games'.
  ///
  /// In en, this message translates to:
  /// **'{platform} achievements'**
  String settingsGamesAchievements(String platform);

  /// No description provided for @settingsGamesAchievementsBlurb.
  ///
  /// In en, this message translates to:
  /// **'Progress saved to the cloud'**
  String get settingsGamesAchievementsBlurb;

  /// No description provided for @settingsStarLeaderboard.
  ///
  /// In en, this message translates to:
  /// **'Star leaderboard'**
  String get settingsStarLeaderboard;

  /// {platform} is 'Game Center' or 'Play Games'.
  ///
  /// In en, this message translates to:
  /// **'Sign in to {platform}'**
  String settingsGamesSignIn(String platform);

  /// No description provided for @settingsGamesSignInBlurb.
  ///
  /// In en, this message translates to:
  /// **'Cloud save, achievements, leaderboard'**
  String get settingsGamesSignInBlurb;

  /// Pause menu header, all caps.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get pausePaused;

  /// Button label (shown in caps).
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get pauseResume;

  /// Tile label (shown in caps), restarts the mission.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get pauseRestart;

  /// In-app purchase name: unlocks every Expedition and removes ads.
  ///
  /// In en, this message translates to:
  /// **'Full Game'**
  String get storeFullGame;

  /// 'Expedition' is a game mode (long multi-leg missions).
  ///
  /// In en, this message translates to:
  /// **'Every Expedition, and no ads between missions. Yours for good.'**
  String get storeFullGameBlurb;

  /// In-app purchase name.
  ///
  /// In en, this message translates to:
  /// **'Supporter Pack'**
  String get storeSupporterPack;

  /// {coins} is the number of coins in the pack; 💰 is the coin icon. 'Supporter Livery' is a ship paint job.
  ///
  /// In en, this message translates to:
  /// **'Full Game + Supporter Livery + {coins} 💰'**
  String storeSupporterBlurb(int coins);

  /// {coins} is the number of coins in the pack; 💰 is the coin icon.
  ///
  /// In en, this message translates to:
  /// **'Supporter Livery + {coins} 💰 (you already own the Full Game)'**
  String storeSupporterBlurbOwned(int coins);

  /// In-app purchase name: every ship.
  ///
  /// In en, this message translates to:
  /// **'Fleet Pass'**
  String get storeFleetPass;

  /// No description provided for @storeFleetPassBlurb.
  ///
  /// In en, this message translates to:
  /// **'Every ship now, and every ship to come. Each one is also earned by play.'**
  String get storeFleetPassBlurb;

  /// No description provided for @storeAdsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Ads removed'**
  String get storeAdsRemoved;

  /// No description provided for @storeThanksSupporting.
  ///
  /// In en, this message translates to:
  /// **'Thanks for supporting Narrow Haul!'**
  String get storeThanksSupporting;

  /// {date} is a short month and day, already formatted.
  ///
  /// In en, this message translates to:
  /// **'Ad-free until {date}'**
  String storeAdFreeUntil(String date);

  /// No description provided for @storeThanksSupport.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your support!'**
  String get storeThanksSupport;

  /// No description provided for @storeRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get storeRestore;

  /// Developer builds only.
  ///
  /// In en, this message translates to:
  /// **'Reset purchases (dev)'**
  String get storeResetDev;

  /// No description provided for @storeResetDevBlurb.
  ///
  /// In en, this message translates to:
  /// **'Forget test purchases on this device'**
  String get storeResetDevBlurb;

  /// No description provided for @storePrivacyOptions.
  ///
  /// In en, this message translates to:
  /// **'Privacy options'**
  String get storePrivacyOptions;

  /// No description provided for @storePrivacyOptionsBlurb.
  ///
  /// In en, this message translates to:
  /// **'Change your ad consent choices'**
  String get storePrivacyOptionsBlurb;

  /// No description provided for @storePending.
  ///
  /// In en, this message translates to:
  /// **'Purchase pending: it unlocks as soon as the store approves it.'**
  String get storePending;

  /// No description provided for @storeNeedsConnection.
  ///
  /// In en, this message translates to:
  /// **'Purchases need an internet connection. Check it and try again.'**
  String get storeNeedsConnection;

  /// SnackBar after buying an ammo pack. {pack} is the pack's name, {items} the list of weapons and amounts (English game terms). 'Armory' is the Garage tab for weapons.
  ///
  /// In en, this message translates to:
  /// **'{pack} delivered to your Armory: {items}'**
  String storeAmmoDelivered(String pack, String items);

  /// Pack name used when the product has no name.
  ///
  /// In en, this message translates to:
  /// **'Ammo'**
  String get storeAmmoFallback;

  /// No description provided for @storeFleetPassDelivered.
  ///
  /// In en, this message translates to:
  /// **'Fleet Pass active: every ship is in your hangar. Thanks!'**
  String get storeFleetPassDelivered;

  /// {coins} is the number of coins; 💰 is the coin icon.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your support! Every Expedition is open, ads are gone, and the Supporter Livery and {coins} 💰 are yours.'**
  String storeSupporterDelivered(int coins);

  /// No description provided for @storeFullGameDelivered.
  ///
  /// In en, this message translates to:
  /// **'Full Game unlocked: every Expedition is open and ads are gone. Thanks!'**
  String get storeFullGameDelivered;

  /// No description provided for @storeRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the store. Check your connection and try again.'**
  String get storeRestoreFailed;

  /// No description provided for @storeRestoreNone.
  ///
  /// In en, this message translates to:
  /// **'No purchases to restore on this account.'**
  String get storeRestoreNone;

  /// No description provided for @storeRestored.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored.'**
  String get storeRestored;

  /// Button label on the crash screen: draws the recorded route in the cave.
  ///
  /// In en, this message translates to:
  /// **'Show route'**
  String get routeShowRoute;

  /// Button label on the crash screen: replays a recorded flight.
  ///
  /// In en, this message translates to:
  /// **'Watch a demo'**
  String get routeWatchDemo;

  /// No description provided for @routeGuidedCap.
  ///
  /// In en, this message translates to:
  /// **'A guided flight can earn up to 2★'**
  String get routeGuidedCap;

  /// Badge over a demo replay, all caps.
  ///
  /// In en, this message translates to:
  /// **'DEMO FLIGHT'**
  String get routeDemoFlight;

  /// Button label after a demo flight ended.
  ///
  /// In en, this message translates to:
  /// **'Fly it yourself'**
  String get routeFlyItYourself;

  /// Button label during a demo flight.
  ///
  /// In en, this message translates to:
  /// **'Take the controls'**
  String get routeTakeControls;

  /// Pause-menu toggle: show the route line and ghost ship.
  ///
  /// In en, this message translates to:
  /// **'Route guide'**
  String get routeGuide;

  /// No description provided for @routeGuideBlurb.
  ///
  /// In en, this message translates to:
  /// **'Guided flights earn up to 2★'**
  String get routeGuideBlurb;

  /// Pause-menu toggle: show the pilot's own best flight as a gold ghost ship.
  ///
  /// In en, this message translates to:
  /// **'Race my best'**
  String get routeRaceMyBest;

  /// No description provided for @routeRaceBlurbNone.
  ///
  /// In en, this message translates to:
  /// **'Your best flight as a gold ghost'**
  String get routeRaceBlurbNone;

  /// {time} is the best flight time, already formatted (e.g. 1m05s).
  ///
  /// In en, this message translates to:
  /// **'Gold ghost · {time} · stars unaffected'**
  String routeRaceBlurb(String time);

  /// SnackBar when no mail app opens; {email} is the address.
  ///
  /// In en, this message translates to:
  /// **'No mail app found. Write to {email}'**
  String miscNoMailApp(String email);

  /// SnackBar action: copy the address to the clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get miscCopy;

  /// Dialog title asking to turn on reminder notifications (in-world: OPS calling the pilot).
  ///
  /// In en, this message translates to:
  /// **'Radio calls'**
  String get miscReminderTitle;

  /// No description provided for @miscReminderNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get miscReminderNotNow;

  /// No description provided for @miscReminderYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, call me'**
  String get miscReminderYes;

  /// OPS is a radio callsign, keep it untranslated. 'Daily dispatch' is the daily challenge; a 'relief run' is a mission.
  ///
  /// In en, this message translates to:
  /// **'Want OPS to call when the daily dispatch is posted or a relief run is waiting? At most once a day, never while you fly. You can switch it off in Settings.'**
  String get miscReminderBody;

  /// Back button label while reading one licence text, returns to the list.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get miscLicensesBack;

  /// No description provided for @miscLoading.
  ///
  /// In en, this message translates to:
  /// **'LOADING…'**
  String get miscLoading;

  /// Licenses list header.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 package} other{{count} packages}}'**
  String miscLicensesPackages(int count);

  /// zafrk is the developer's name, keep it.
  ///
  /// In en, this message translates to:
  /// **'© 2026 zafrk. Built with open-source software. Thanks to everyone who made these.'**
  String get miscLicensesIntro;

  /// Small tag on the game's own entries (font, music) in the licences list, all caps.
  ///
  /// In en, this message translates to:
  /// **'GAME'**
  String get miscLicensesGame;

  /// Toast header, all caps.
  ///
  /// In en, this message translates to:
  /// **'ACHIEVEMENT UNLOCKED'**
  String get miscAchievementUnlocked;

  /// Toast line: {title} is the achievement name (English), {xp} the experience points.
  ///
  /// In en, this message translates to:
  /// **'{title}  ·  +{xp} XP'**
  String miscAchievementToastLine(String title, int xp);

  /// Credits screen title, all caps: the kids who approved the game.
  ///
  /// In en, this message translates to:
  /// **'APPROVED BY'**
  String get miscApprovedBy;

  /// SnackBar when sharing falls back to the clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to the clipboard'**
  String get miscCopiedToClipboard;

  /// Hangar: small all-caps tagline under the game's title (Narrow Haul, not translated).
  ///
  /// In en, this message translates to:
  /// **'DEEP-SPACE CARGO TOW'**
  String get menuTagline;

  /// Hangar: main button that flies the next mission. Short.
  ///
  /// In en, this message translates to:
  /// **'Launch'**
  String get menuLaunch;

  /// Hangar: under Launch. {world} is the world name, {number} the mission's number in it, {mission} the mission name (names stay English).
  ///
  /// In en, this message translates to:
  /// **'{world} {number} · {mission}'**
  String menuLaunchSubtitle(String world, int number, String mission);

  /// Hangar: button for today's daily challenge. Short.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get menuDaily;

  /// Hangar: under Daily. {name} is today's modifier name, {streak} the days-in-a-row streak.
  ///
  /// In en, this message translates to:
  /// **'{name} · 🔥{streak}'**
  String menuDailyStreak(String name, int streak);

  /// Hangar top-bar chip once today's daily is flown. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'DAILY ✓'**
  String get menuDailyDone;

  /// Hangar tile that opens the mission map. Short.
  ///
  /// In en, this message translates to:
  /// **'Missions'**
  String get menuMissions;

  /// Hangar tile: ships, liveries, tow gear, weapons. Short.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get menuGarage;

  /// Hangar: Garage tile subtitle when there's no news. Armory = the weapons shop tab.
  ///
  /// In en, this message translates to:
  /// **'Gear · Armory'**
  String get menuGarageSubtitle;

  /// Hangar: Garage tile subtitle; {item} is owned gear never equipped (item name stays English).
  ///
  /// In en, this message translates to:
  /// **'{item} not fitted'**
  String menuGarageNotFitted(String item);

  /// Hangar: small all-caps badge on the Garage tile, count of new items. Very short.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count} NEW}}'**
  String menuGarageNew(int count);

  /// Hangar: small all-caps badge on the Garage tile when owned gear isn't equipped yet (fit = equip). Very short.
  ///
  /// In en, this message translates to:
  /// **'FIT'**
  String get menuGarageFit;

  /// Hangar tile: the Pilot Logbook (rank and stats). Short.
  ///
  /// In en, this message translates to:
  /// **'Logbook'**
  String get menuLogbook;

  /// Hangar tile: achievements. Short.
  ///
  /// In en, this message translates to:
  /// **'Awards'**
  String get menuAwards;

  /// Hangar: Settings tile subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sound · Controls'**
  String get menuSettingsSubtitle;

  /// Hangar: title of the daily contracts popover (the game's name for daily tasks).
  ///
  /// In en, this message translates to:
  /// **'Relief requests'**
  String get menuReliefRequests;

  /// Contracts popover: reward of a finished task. {coins} are coins.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · {coins} 💰'**
  String contractRewardDone(int xp, int coins);

  /// Contracts popover: progress and reward of an open task.
  ///
  /// In en, this message translates to:
  /// **'{progress}/{target} · {xp} XP · {coins} 💰'**
  String contractRewardProgress(int progress, int target, int xp, int coins);

  /// Contracts popover footer once all of today's tasks are done.
  ///
  /// In en, this message translates to:
  /// **'All done for today. New contracts tomorrow.'**
  String get contractAllDoneToday;

  /// Daily task. {world} is a world name (stays English).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Deliver 1 cargo in {world}} other{Deliver {count} cargos in {world}}}'**
  String contractDeliverInWorld(int count, String world);

  /// Daily task: deliver with at least {fuel} percent fuel left.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Land with ≥ {fuel}% fuel} other{Land {count} times with ≥ {fuel}% fuel}}'**
  String contractFuelFinish(int count, int fuel);

  /// Daily task.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 delivery without crashing} other{{count} deliveries without crashing}}'**
  String contractCleanFlights(int count);

  /// Daily task.
  ///
  /// In en, this message translates to:
  /// **'Beat a personal best time'**
  String get contractPersonalBest;

  /// Daily task.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Earn 1 new star} other{Earn {count} new stars}}'**
  String contractEarnStars(int count);

  /// Daily task; {seconds} is a time limit in seconds (s = seconds).
  ///
  /// In en, this message translates to:
  /// **'Deliver in under {seconds}s'**
  String contractQuickDelivery(int seconds);

  /// Daily task.
  ///
  /// In en, this message translates to:
  /// **'Complete today\'s daily challenge'**
  String get contractDailyChallenge;

  /// Daily task.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Destroy 1 turret and deliver} other{Destroy {count} turrets and deliver}}'**
  String contractDestroyTurrets(int count);

  /// Daily task; a mystery cache is a random salvage box in the cave.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Open a mystery cache and deliver} other{Open a mystery cache and deliver, {count} times}}'**
  String contractSalvageDelivery(int count);

  /// Daily task; a salvage curse is a bad effect from a mystery cache.
  ///
  /// In en, this message translates to:
  /// **'Deliver after a salvage curse'**
  String get contractCursedDelivery;

  /// Mission-complete XP breakdown line for a finished daily task; {task} is the task text.
  ///
  /// In en, this message translates to:
  /// **'Contract: {task}'**
  String contractXpLine(String task);

  /// Mission-complete XP breakdown line: bonus for finishing all of today's tasks.
  ///
  /// In en, this message translates to:
  /// **'All contracts done'**
  String get contractAllDoneXp;

  /// Hangar Missions tile subtitle: stars still needed to open the next world (world name stays English).
  ///
  /// In en, this message translates to:
  /// **'{stars}★ to {world}'**
  String goalStarsToWorld(int stars, String world);

  /// Hangar Missions tile subtitle: stars not yet earned in the career.
  ///
  /// In en, this message translates to:
  /// **'{stars}★ left to earn'**
  String goalStarsLeft(int stars);

  /// Hangar Missions tile subtitle: missions not yet flown 3-star with no wall scrape.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 flawless run to go} other{{count} flawless runs to go}}'**
  String goalFlawlessToGo(int count);

  /// Hangar Missions tile subtitle when the career is complete and flawless.
  ///
  /// In en, this message translates to:
  /// **'Every mission flawless'**
  String get goalAllFlawless;

  /// Mission map screen title. Short.
  ///
  /// In en, this message translates to:
  /// **'Missions'**
  String get mapTitle;

  /// Mission map: tiny all-caps label on a locked mission that needs the Full Game purchase. Very short.
  ///
  /// In en, this message translates to:
  /// **'FULL GAME'**
  String get mapFullGame;

  /// Mission briefing chip: on a Test Flight daily the pilot flies a different ship. 'Test Flight' is a game term (daily challenge type).
  ///
  /// In en, this message translates to:
  /// **'Test Flight: another ship'**
  String get factsTestFlight;

  /// Mission briefing chip: the mission's ship, not flown before. {ship} is the ship's name (never translated).
  ///
  /// In en, this message translates to:
  /// **'{ship} · new ship'**
  String factsNewShip(String ship);

  /// Mission briefing chip: the whole level has no gravity.
  ///
  /// In en, this message translates to:
  /// **'Zero-g'**
  String get factsZeroG;

  /// Mission briefing chip: gravity stronger than normal. {g} is the multiplier, e.g. 1.35; the trailing 'g' is the unit (g-force).
  ///
  /// In en, this message translates to:
  /// **'Heavy gravity {g} g'**
  String factsHeavyGravity(String g);

  /// Mission briefing chip: gravity weaker than normal. {g} is the multiplier, e.g. 0.6; the trailing 'g' is the unit (g-force).
  ///
  /// In en, this message translates to:
  /// **'Light gravity {g} g'**
  String factsLightGravity(String g);

  /// Mission briefing chip: the engine burns fuel faster. {mul} is the factor, e.g. 1.5.
  ///
  /// In en, this message translates to:
  /// **'Fuel burn ×{mul}'**
  String factsFuelBurn(String mul);

  /// Mission briefing chip: fuel lasts longer than normal. {mul} is the factor, e.g. 2.
  ///
  /// In en, this message translates to:
  /// **'Fuel lasts ×{mul}'**
  String factsFuelLasts(String mul);

  /// Mission briefing chip: the cargo pod is heavier. {mul} is the weight factor, e.g. 1.5.
  ///
  /// In en, this message translates to:
  /// **'Heavy cargo ×{mul}'**
  String factsHeavyCargo(String mul);

  /// Mission briefing chip: slippery cave walls.
  ///
  /// In en, this message translates to:
  /// **'Icy walls'**
  String get factsIcyWalls;

  /// Mission briefing chip: the level has wind that comes in gusts.
  ///
  /// In en, this message translates to:
  /// **'Gusting wind'**
  String get factsGustingWind;

  /// Mission briefing chip: the level has steady wind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get factsWind;

  /// Mission briefing chip: one area of the cave has no gravity.
  ///
  /// In en, this message translates to:
  /// **'Zero-g pocket'**
  String get factsZeroGPocket;

  /// Mission briefing chip: an area where gravity pulls sideways.
  ///
  /// In en, this message translates to:
  /// **'Sideways gravity'**
  String get factsSidewaysGravity;

  /// Mission briefing chip: point attractors that pull the ship in.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Gravity well} other{{count} gravity wells}}'**
  String factsGravityWells(int count);

  /// Mission briefing chip: rotating bars, pendulums or sliding blocks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Moving hazard} other{{count} moving hazards}}'**
  String factsMovingHazards(int count);

  /// Mission briefing chip: enemy gun turrets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Turret} other{{count} turrets}}'**
  String factsTurrets(int count);

  /// Mission briefing chip: the level has an enemy reactor that powers the turrets.
  ///
  /// In en, this message translates to:
  /// **'Reactor'**
  String get factsReactor;

  /// Mission briefing chip: fuel pickups in the cave.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Fuel canister} other{{count} fuel canisters}}'**
  String factsFuelCanisters(int count);

  /// Mission briefing, next to three stars: what 3 stars need. {fuel} is the fuel percent left, {time} the flight time, e.g. 1m00s. One short line.
  ///
  /// In en, this message translates to:
  /// **'≥ {fuel}% fuel · ≤ {time}'**
  String factsStar3Target(int fuel, String time);

  /// Mission briefing, next to two stars: the fuel percent left that 2 stars need.
  ///
  /// In en, this message translates to:
  /// **'≥ {fuel}% fuel'**
  String factsStar2Target(int fuel);

  /// Button on a story chapter card that goes on to the mission briefing.
  ///
  /// In en, this message translates to:
  /// **'Briefing'**
  String get briefingChapterDone;

  /// Daily mission briefing, one scrolling line. {tier} is the pilot tier name (Cadet/Line/Senior/Veteran, not translated); {next} is the time until the next daily, e.g. 3h 12m.
  ///
  /// In en, this message translates to:
  /// **'Every {tier} pilot flies this one today · next dispatch in {next}'**
  String briefingDispatchLine(String tier, String next);

  /// Short time left: hours and minutes, e.g. 3h 12m.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String briefingHoursMinutes(int h, int m);

  /// Short time left in minutes, e.g. 45m.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String briefingMinutes(int m);

  /// Dialog title of the daily challenge briefing. {modifier} is today's modifier name.
  ///
  /// In en, this message translates to:
  /// **'Daily · {modifier}'**
  String briefingDailyTitle(String modifier);

  /// Dialog title of a mission briefing. {number} is the mission's number in its world, {world} the world's name (not translated).
  ///
  /// In en, this message translates to:
  /// **'Mission {number} · {world}'**
  String briefingMissionTitle(int number, String world);

  /// Daily briefing note on a Test Flight day.
  ///
  /// In en, this message translates to:
  /// **'You fly a different ship today.'**
  String get briefingTestFlightNote;

  /// Mission briefing header: the player's best time. {time} e.g. 1m05s.
  ///
  /// In en, this message translates to:
  /// **'Best {time}'**
  String briefingBest(String time);

  /// Mission briefing header: best time and best fuel percent left.
  ///
  /// In en, this message translates to:
  /// **'Best {time} · {fuel}% fuel'**
  String briefingBestFuel(String time, int fuel);

  /// Briefing of a paid Expedition. 'Full Game' is the in-app purchase name; 'Expedition' is a game term (multi-leg mission).
  ///
  /// In en, this message translates to:
  /// **'Part of the Full Game: one purchase, every Expedition for good, and no ads.'**
  String get briefingFullGameNote;

  /// Briefing toggle chip: fly against a ghost of your best flight. {time} is that flight's time.
  ///
  /// In en, this message translates to:
  /// **'Race my best · {time}'**
  String briefingRaceMyBest(String time);

  /// Briefing toggle chip, turned off: fly against a ghost of your best flight.
  ///
  /// In en, this message translates to:
  /// **'Race my best · off'**
  String get briefingRaceMyBestOff;

  /// Daily briefing reward line. {xp} base XP, {bonus} streak bonus XP, {streak} days in a row.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · streak +{bonus} XP · 🔥{streak}'**
  String briefingDailyXpStreak(int xp, int bonus, int streak);

  /// Daily briefing reward line, no streak yet.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP · first clear today'**
  String briefingDailyXpFirst(int xp);

  /// Button label: buy the Full Game (in-app purchase name). {price} is the store price.
  ///
  /// In en, this message translates to:
  /// **'Full Game · {price}'**
  String briefingBuyFullGame(String price);

  /// Small subtitle under the Full Game buy button. Keep short.
  ///
  /// In en, this message translates to:
  /// **'every Expedition · no ads'**
  String get briefingBuyFullGameSub;

  /// Disabled-looking button: this Expedition opens after the previous one is flown. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Fly the one before first'**
  String get briefingFlyPreviousFirst;

  /// Button label: start the mission. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Launch'**
  String get briefingLaunch;

  /// Button label: start the mission with the route guide shown. Keep short.
  ///
  /// In en, this message translates to:
  /// **'With route'**
  String get briefingWithRoute;

  /// Subtitle under 'With route': a guided flight earns at most 2 stars.
  ///
  /// In en, this message translates to:
  /// **'max 2★'**
  String get briefingWithRouteSub;

  /// Ship picker: the ship the mission was built for ('par' as in golf). {ship} is the ship name (not translated).
  ///
  /// In en, this message translates to:
  /// **'{ship} · par'**
  String briefingShipPar(String ship);

  /// Briefing chip that opens the ship picker. {ship} is the ship name, maybe with ' · par'.
  ///
  /// In en, this message translates to:
  /// **'{ship}  ▾'**
  String briefingShipChip(String ship);

  /// Briefing chip that opens the ship picker, for a ship not flown before. {ship} is the ship name, maybe with ' · par'.
  ///
  /// In en, this message translates to:
  /// **'{ship} · new  ▾'**
  String briefingShipChipNew(String ship);

  /// Ship picker menu, small grey note: the player doesn't own this ship.
  ///
  /// In en, this message translates to:
  /// **'not in your hangar'**
  String get briefingShipNotOwned;

  /// Ship picker menu item: opens the Garage's ships tab.
  ///
  /// In en, this message translates to:
  /// **'Get more ships…'**
  String get briefingGetMoreShips;

  /// Briefing loadout nudge. {item} is a gear item's name (not translated).
  ///
  /// In en, this message translates to:
  /// **'You own {item}: not fitted'**
  String briefingOwnGearOne(String item);

  /// Briefing loadout nudge: owned tow gear or handling kits never equipped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You own 1 gear item you haven\'t fitted} other{You own {count} gear items you haven\'t fitted}}'**
  String briefingOwnGearMany(int count);

  /// Briefing line: the equipped tow gear and handling kit names (not translated).
  ///
  /// In en, this message translates to:
  /// **'Loadout: {rope} · {kit}'**
  String briefingLoadout(String rope, String kit);

  /// Small button label: open the Garage to equip owned gear. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Fit gear'**
  String get briefingFitGear;

  /// Small button label: open the Garage (the ship upgrade/cosmetics screen). Keep short.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get briefingGarage;

  /// Screen title: the achievements list.
  ///
  /// In en, this message translates to:
  /// **'Awards'**
  String get awardsTitle;

  /// Screen title: the pilot's profile, stats and story log.
  ///
  /// In en, this message translates to:
  /// **'Pilot Logbook'**
  String get logbookTitle;

  /// Pilot Logbook stat label: total time flown.
  ///
  /// In en, this message translates to:
  /// **'Flight hours'**
  String get logbookFlightHours;

  /// Pilot Logbook stat value: hours, e.g. 2.5 h.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String logbookHoursValue(String hours);

  /// Pilot Logbook stat label: number of flights started.
  ///
  /// In en, this message translates to:
  /// **'Flights'**
  String get logbookFlights;

  /// Pilot Logbook stat label: number of missions delivered.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get logbookDeliveries;

  /// Pilot Logbook stat label.
  ///
  /// In en, this message translates to:
  /// **'Crashes'**
  String get logbookCrashes;

  /// Pilot Logbook stat label: total fuel used.
  ///
  /// In en, this message translates to:
  /// **'Fuel burned'**
  String get logbookFuelBurned;

  /// Pilot Logbook stat value: fuel units ('u' = units).
  ///
  /// In en, this message translates to:
  /// **'{units} u'**
  String logbookFuelValue(int units);

  /// Pilot Logbook stat label: stars earned.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get logbookStars;

  /// Pilot Logbook stat label: experience points.
  ///
  /// In en, this message translates to:
  /// **'Total XP'**
  String get logbookTotalXp;

  /// Pilot Logbook stat label: daily challenges flown in a row.
  ///
  /// In en, this message translates to:
  /// **'Daily streak'**
  String get logbookDailyStreak;

  /// Pilot Logbook section heading: lifetime stats.
  ///
  /// In en, this message translates to:
  /// **'Flight record'**
  String get logbookFlightRecord;

  /// Pilot Logbook section heading: story chapters read out of all.
  ///
  /// In en, this message translates to:
  /// **'Mission log  {read}/{total}'**
  String logbookMissionLog(int read, int total);

  /// Pilot Logbook section heading: which ship types the pilot is qualified on (aviation term).
  ///
  /// In en, this message translates to:
  /// **'Type ratings'**
  String get logbookTypeRatings;

  /// Pilot Logbook section heading: mystery salvage effects found out of all.
  ///
  /// In en, this message translates to:
  /// **'Relic catalogue  {found}/{total}'**
  String logbookRelicCatalogue(int found, int total);

  /// Pilot Logbook section heading above the feedback button.
  ///
  /// In en, this message translates to:
  /// **'Ideas or trouble?'**
  String get logbookIdeasTitle;

  /// No description provided for @logbookIdeasBody.
  ///
  /// In en, this message translates to:
  /// **'Tell the developer what to fix or what you would like next.'**
  String get logbookIdeasBody;

  /// Button label: opens an email to the developer.
  ///
  /// In en, this message translates to:
  /// **'Write to us'**
  String get logbookWriteToUs;

  /// Rank ladder: XP needed to reach a rank.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP'**
  String logbookRankXp(int xp);

  /// Type ratings list: the pilot is qualified on this ship.
  ///
  /// In en, this message translates to:
  /// **'✓ Rated'**
  String get logbookRated;

  /// Type ratings list: not qualified on this ship yet.
  ///
  /// In en, this message translates to:
  /// **'Not rated'**
  String get logbookNotRated;

  /// Relic catalogue: a good salvage effect not found yet.
  ///
  /// In en, this message translates to:
  /// **'An undiscovered boon.'**
  String get logbookUndiscoveredBoon;

  /// Relic catalogue: a bad salvage effect not found yet.
  ///
  /// In en, this message translates to:
  /// **'An undiscovered curse.'**
  String get logbookUndiscoveredCurse;

  /// Under the XP bar: progress toward the next rank. {rank} is the rank name (not translated).
  ///
  /// In en, this message translates to:
  /// **'{into} / {step} XP  ·  next: {rank}'**
  String careerNextRank(int into, int step, String rank);

  /// Under the XP bar at the top rank: progress toward the next prestige star.
  ///
  /// In en, this message translates to:
  /// **'{into} / {step} XP  ·  next: ★{stars}'**
  String careerNextPrestige(int into, int step, int stars);

  /// Screen title of the Garage (ships, looks, gear and weapons shop).
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get garageTitle;

  /// Garage tab label (shown in caps), one short word.
  ///
  /// In en, this message translates to:
  /// **'Ships'**
  String get garageTabShips;

  /// Garage tab label (shown in caps): ship paint schemes. One short word.
  ///
  /// In en, this message translates to:
  /// **'Liveries'**
  String get garageTabLiveries;

  /// Garage tab label (shown in caps): ropes/tractor beam used to tow the cargo pod. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Tow gear'**
  String get garageTabTowGear;

  /// Garage tab label (shown in caps): handling kits that change how the ship steers. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Handling'**
  String get garageTabHandling;

  /// Garage tab label (shown in caps): engine exhaust colours. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Plumes'**
  String get garageTabPlumes;

  /// Garage tab label (shown in caps): weapons and ammo. Keep short.
  ///
  /// In en, this message translates to:
  /// **'Armory'**
  String get garageTabArmory;

  /// Caption under the Garage tabs on the Ships tab, at most two lines.
  ///
  /// In en, this message translates to:
  /// **'Each ship flies differently · fly any you own where it fits · stars stay fair (fuel scaled by range)'**
  String get garageCaptionShips;

  /// Caption on the Liveries and Plumes tabs.
  ///
  /// In en, this message translates to:
  /// **'Looks only · no effect on flight'**
  String get garageCaptionLooks;

  /// Caption on the Tow gear tab. 'line' = tow line/rope. ▲▼ are the stat-change arrows.
  ///
  /// In en, this message translates to:
  /// **'Sidegrades: each line trades one strength for a weakness · ▲▼ compare with the one you fly now'**
  String get garageCaptionRopes;

  /// Caption on the Handling tab. 'tank' = fuel tank size. ▲▼ are the stat-change arrows.
  ///
  /// In en, this message translates to:
  /// **'Sidegrades: easier handling, paid in fuel or tank · ▲▼ compare with the one you fly now'**
  String get garageCaptionKits;

  /// Message when tapping an item unlocked by pilot rank. {item} is the item name, {rank} a rank name (English), {xp} the XP still needed.
  ///
  /// In en, this message translates to:
  /// **'{item} is free at {rank} — {xp} XP to go. Fly missions to earn XP.'**
  String garageRankLocked(String item, String rank, int xp);

  /// Message when tapping an item the player can't afford. {coins} is the coins still missing, {item} the item name.
  ///
  /// In en, this message translates to:
  /// **'Need {coins} more 💰 for {item}. Stars and promotions pay coins.'**
  String garageNeedCoins(int coins, String item);

  /// One line under the ship turntable when the shown look isn't owned yet. {item} is the livery or plume name.
  ///
  /// In en, this message translates to:
  /// **'{item} · preview'**
  String garageTurntablePreview(String item);

  /// Dialog title: buy a piece of gear and fit it to the ship.
  ///
  /// In en, this message translates to:
  /// **'Buy & fit'**
  String get garageBuyFit;

  /// Dialog title: buy a look (livery/plume) and use it.
  ///
  /// In en, this message translates to:
  /// **'Buy & wear'**
  String get garageBuyWear;

  /// Button label: buy for {cost} coins (💰 = coins).
  ///
  /// In en, this message translates to:
  /// **'Buy · {cost} 💰'**
  String garageBuyPrice(int cost);

  /// No description provided for @garageLookNote.
  ///
  /// In en, this message translates to:
  /// **'A new look. It does not change how the ship flies.'**
  String get garageLookNote;

  /// Buy dialog for gear: current coins and coins left after buying.
  ///
  /// In en, this message translates to:
  /// **'You have {coins} 💰 · {left} 💰 left after. You can switch back to any gear you own at any time.'**
  String garageBalanceGear(int coins, int left);

  /// Buy dialog for a look: current coins and coins left after buying.
  ///
  /// In en, this message translates to:
  /// **'You have {coins} 💰 · {left} 💰 left after. Switch looks any time.'**
  String garageBalanceLook(int coins, int left);

  /// Small button: watch an ad to borrow the item for the next level.
  ///
  /// In en, this message translates to:
  /// **'Try'**
  String get garageTry;

  /// Status label, all caps: the item is lent for the next level.
  ///
  /// In en, this message translates to:
  /// **'ON TRIAL · NEXT LEVEL'**
  String get garageOnTrial;

  /// Small line under ON TRIAL: the price to keep the item.
  ///
  /// In en, this message translates to:
  /// **'own it for {cost} 💰'**
  String garageOwnItFor(int cost);

  /// Chip label, all caps: this gear is on the ship now.
  ///
  /// In en, this message translates to:
  /// **'FITTED'**
  String get garageFitted;

  /// Chip label, all caps: this look is in use now.
  ///
  /// In en, this message translates to:
  /// **'EQUIPPED'**
  String get garageEquipped;

  /// Chip label, all caps: tap to fit this owned gear.
  ///
  /// In en, this message translates to:
  /// **'FIT'**
  String get garageFit;

  /// Chip label, all caps: tap to use this owned look.
  ///
  /// In en, this message translates to:
  /// **'USE'**
  String get garageUse;

  /// Small status word under a chip: the player owns this.
  ///
  /// In en, this message translates to:
  /// **'owned'**
  String get garageOwned;

  /// Small line under a rank-locked item: free at that rank, {xp} XP still needed.
  ///
  /// In en, this message translates to:
  /// **'free · {xp} XP to go'**
  String garageFreeXpToGo(int xp);

  /// Small line under a price the player can't afford: coins still missing.
  ///
  /// In en, this message translates to:
  /// **'need {coins} more'**
  String garageNeedMore(int coins);

  /// Tiny ribbon on a Garage tile, all caps.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get garageRibbonNew;

  /// Tiny ribbon on a Garage tile, all caps: the player has enough coins now.
  ///
  /// In en, this message translates to:
  /// **'AFFORDABLE'**
  String get garageRibbonAffordable;

  /// Tiny ribbon on a Garage tile, all caps: owned gear never put on the ship.
  ///
  /// In en, this message translates to:
  /// **'NOT FITTED'**
  String get garageRibbonNotFitted;

  /// A ship's defining trait, short tag (shown in caps on tiles): it has a nose cannon.
  ///
  /// In en, this message translates to:
  /// **'Cannon'**
  String get shipsTraitCannon;

  /// A ship's defining trait, short tag: it partly cancels gravity while thrusting.
  ///
  /// In en, this message translates to:
  /// **'Hover assist'**
  String get shipsTraitHoverAssist;

  /// A ship's defining trait, short tag: it rights itself when the controls are released.
  ///
  /// In en, this message translates to:
  /// **'Auto-levels'**
  String get shipsTraitAutoLevels;

  /// A ship's defining trait, short tag: longer tow line.
  ///
  /// In en, this message translates to:
  /// **'Long winch'**
  String get shipsTraitLongWinch;

  /// A ship's defining trait, short tag: smaller ship.
  ///
  /// In en, this message translates to:
  /// **'Compact hull'**
  String get shipsTraitCompactHull;

  /// A ship's defining trait, short tag: balanced, no special trait.
  ///
  /// In en, this message translates to:
  /// **'All-rounder'**
  String get shipsTraitAllRounder;

  /// Garage Ships row: no default ship, each mission uses its own.
  ///
  /// In en, this message translates to:
  /// **'Mission ship'**
  String get shipsMissionShip;

  /// No description provided for @shipsMissionShipBlurb.
  ///
  /// In en, this message translates to:
  /// **'Each mission flies the ship it was built for.'**
  String get shipsMissionShipBlurb;

  /// Chip label, all caps: the ship the player flies by default.
  ///
  /// In en, this message translates to:
  /// **'DEFAULT'**
  String get shipsDefault;

  /// Chip label, all caps: tap to make this owned ship the default.
  ///
  /// In en, this message translates to:
  /// **'FLY'**
  String get shipsFly;

  /// Small status: the player earned this ship by passing its type rating (aviation term: qualified to fly the type).
  ///
  /// In en, this message translates to:
  /// **'type-rated'**
  String get shipsTypeRated;

  /// Small status: the ship the player starts with.
  ///
  /// In en, this message translates to:
  /// **'stock'**
  String get shipsStock;

  /// Small line under a locked ship's price. {world} is a world name (English).
  ///
  /// In en, this message translates to:
  /// **'or earn: {world}'**
  String shipsOrEarn(String world);

  /// Line on a ship tile: on how many of the career missions this ship fits.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{Flies {count} of 1 mission} other{Flies {count} of {total} missions}}'**
  String shipsFliesMissions(int count, int total);

  /// Dialog title. {ship} is a ship name (English), e.g. Hopper.
  ///
  /// In en, this message translates to:
  /// **'Get the {ship}'**
  String shipsGetTitle(String ship);

  /// Button label: close the offer without buying.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get shipsNotNow;

  /// Ship offer dialog. 'type rating' = the qualifying mission that unlocks the ship. {world} is a world name (English).
  ///
  /// In en, this message translates to:
  /// **'Free: fly its type rating, the first mission of {world}. Or skip ahead now and fly it on every mission it fits.'**
  String shipsFreeRating(String world);

  /// Disabled button label: coins still missing to buy the ship.
  ///
  /// In en, this message translates to:
  /// **'Need {coins} more 💰'**
  String shipsNeedMore(int coins);

  /// Button label. 'Fleet Pass' is the store product name (keep it). {price} is the store price.
  ///
  /// In en, this message translates to:
  /// **'Fleet Pass · every ship · {price}'**
  String shipsFleetPass(String price);

  /// Stat bar label, all caps, very short (~6 letters): how much the ship can lift.
  ///
  /// In en, this message translates to:
  /// **'LIFT'**
  String get statsLift;

  /// Stat bar label, all caps, very short: turn rate.
  ///
  /// In en, this message translates to:
  /// **'TURN'**
  String get statsTurn;

  /// Stat bar label, all caps, very short: how far a full tank goes.
  ///
  /// In en, this message translates to:
  /// **'RANGE'**
  String get statsRange;

  /// Stat bar label, all caps, very short: stability.
  ///
  /// In en, this message translates to:
  /// **'STEADY'**
  String get statsSteady;

  /// Stat bar label, all caps, very short: hull compactness (higher = smaller ship).
  ///
  /// In en, this message translates to:
  /// **'SMALL'**
  String get statsSmall;

  /// Stat bar label, all caps, very short: how far the hook/weapon reaches.
  ///
  /// In en, this message translates to:
  /// **'REACH'**
  String get statsReach;

  /// Stat bar label, all caps, very short: rope elasticity (stretch).
  ///
  /// In en, this message translates to:
  /// **'GIVE'**
  String get statsGive;

  /// Stat bar label, all caps, very short: fuel economy.
  ///
  /// In en, this message translates to:
  /// **'FUEL'**
  String get statsFuel;

  /// Weapon stat bar label, all caps, very short: damage.
  ///
  /// In en, this message translates to:
  /// **'POWER'**
  String get statsPower;

  /// Weapon stat bar label, all caps, very short: how much rock it carves.
  ///
  /// In en, this message translates to:
  /// **'MINING'**
  String get statsMining;

  /// Weapon stat bar label, all caps, very short: precision.
  ///
  /// In en, this message translates to:
  /// **'AIM'**
  String get statsAim;

  /// Armory tab intro. 3★/2★ = star ratings; 'the daily' = the daily challenge mission.
  ///
  /// In en, this message translates to:
  /// **'Supply crates turn up on some levels: their ammo is free and keeps 3★ possible. Ammo you carry from here works on any level (not in the daily), but caps that run at 2★.'**
  String get armoryIntro;

  /// Ammo count when the player carries none of a weapon.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get armoryNone;

  /// Section header, all caps: ammo bundles sold in the store.
  ///
  /// In en, this message translates to:
  /// **'AMMO PACKS'**
  String get armoryAmmoPacks;

  /// Small button: buy {ammo} (e.g. ×3 or 10 s) for {cost} coins.
  ///
  /// In en, this message translates to:
  /// **'+{ammo} · 💰 {cost}'**
  String armoryBuyWithCoins(String ammo, int cost);

  /// Small button with a video icon: watch an ad for {ammo} (e.g. ×1 or 5 s).
  ///
  /// In en, this message translates to:
  /// **'+{ammo}'**
  String armoryWatchForAmmo(String ammo);

  /// Result screen title after a career delivery. All caps, one line.
  ///
  /// In en, this message translates to:
  /// **'MISSION COMPLETE'**
  String get resultMissionComplete;

  /// Result screen title after a daily challenge delivery. All caps, one line.
  ///
  /// In en, this message translates to:
  /// **'CHALLENGE COMPLETE'**
  String get resultChallengeComplete;

  /// Result screen subtitle when a mission has no story debrief. {mission} is the mission name (not translated).
  ///
  /// In en, this message translates to:
  /// **'\"{mission}\" delivered.'**
  String resultDelivered(String mission);

  /// Small chip on the result screen: fuel left at delivery. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'{percent}% FUEL'**
  String resultFuelChip(int percent);

  /// Gold badge under the stars: first 3-star run without touching a wall. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'FLAWLESS'**
  String get resultBadgeFlawless;

  /// Gold badge under the stars: a new best time. {seconds} is the time saved, already formatted (e.g. 1.4). All caps, short.
  ///
  /// In en, this message translates to:
  /// **'NEW BEST −{seconds} s'**
  String resultBadgeNewBest(String seconds);

  /// Gold badge under the stars: most fuel left so far on this mission. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'BEST FUEL'**
  String get resultBadgeBestFuel;

  /// Result screen note: the pilot used a continue after a crash, which caps the run at 2 stars.
  ///
  /// In en, this message translates to:
  /// **'Continued flight · max 2★'**
  String get resultNoteContinued;

  /// Result screen note: weapons brought from the Armory cap the run at 2 stars; weapons found in supply crates don't.
  ///
  /// In en, this message translates to:
  /// **'Carried weapons used · max 2★ (crate finds are free)'**
  String get resultNoteCarriedWeapons;

  /// Result screen note after flying with a trial cosmetic. {item} is the cosmetic name (not translated), {cost} its price in coins.
  ///
  /// In en, this message translates to:
  /// **'Enjoying the {item}? Own it in the Garage for {cost} 💰'**
  String resultNoteTrial(String item, int cost);

  /// Result screen note: this payout made Garage items affordable. {item} is the first item's name (not translated), {cost} its price in coins, {more} how many other items became affordable.
  ///
  /// In en, this message translates to:
  /// **'{more, plural, =0{New in the Garage: {item} ({cost} 💰)} other{New in the Garage: {item} ({cost} 💰) and {more} more}}'**
  String resultGarageNote(String item, int cost, int more);

  /// Result screen hint: what a third star would have taken. {need} and {had} are fuel percentages.
  ///
  /// In en, this message translates to:
  /// **'★★★ needs {need}% fuel left (you had {had}%)'**
  String resultMissed3StarFuel(int need, int had);

  /// Result screen hint: the third star needs a faster flight. {seconds} is the time limit in whole seconds.
  ///
  /// In en, this message translates to:
  /// **'★★★ needs a time under {seconds}s'**
  String resultMissed3StarTime(int seconds);

  /// Result screen hint: what a second star would have taken. {need} and {had} are fuel percentages.
  ///
  /// In en, this message translates to:
  /// **'★★ needs {need}% fuel left (you had {had}%)'**
  String resultMissed2StarFuel(int need, int had);

  /// Button label on a daily result: opens today's leaderboard. {tier} is the dispatch tier name (Cadet/Line/Senior/Veteran, not translated).
  ///
  /// In en, this message translates to:
  /// **'Today\'s board · {tier} pilots'**
  String resultDailyBoard(String tier);

  /// Rewarded-ad button label: doubles this run's coin payout.
  ///
  /// In en, this message translates to:
  /// **'Double coins'**
  String get resultDoubleCoins;

  /// Small note under the Double coins button.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad'**
  String get resultWatchAd;

  /// Button label: buy the Full Game (unlocks the Expeditions, removes ads). {price} is the store price, already formatted.
  ///
  /// In en, this message translates to:
  /// **'Full Game · Expeditions, no ads · {price}'**
  String resultFullGameOffer(String price);

  /// Button label: share this run.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get resultShare;

  /// Primary button label after a daily challenge: back to the hangar.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get resultDone;

  /// Primary button label after the last mission: fly it again.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get resultReplay;

  /// Primary button label: go to the next mission.
  ///
  /// In en, this message translates to:
  /// **'Next mission'**
  String get resultNextMission;

  /// Panel title over the XP breakdown on the result screen.
  ///
  /// In en, this message translates to:
  /// **'Pilot XP'**
  String get rewardPilotXp;

  /// XP earned this run, next to the Pilot XP title.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String rewardXpTotal(int xp);

  /// XP breakdown line folding several achievement bonuses into one.
  ///
  /// In en, this message translates to:
  /// **'Achievements ×{count}'**
  String rewardAchievementsFolded(int count);

  /// XP breakdown line folding the remaining bonus lines into one.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more bonus} other{{count} more bonuses}}'**
  String rewardMoreBonuses(int count);

  /// Crash screen title. All caps, one line.
  ///
  /// In en, this message translates to:
  /// **'HULL BREACH'**
  String get crashHullBreach;

  /// Rewarded-ad button label on the crash screen: fly on from before the crash.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get crashContinue;

  /// Small note under the crash screen's Continue button: costs an ad, rewinds to before the crash, caps the run at 2 stars.
  ///
  /// In en, this message translates to:
  /// **'Ad · from before the crash · max 2★'**
  String get crashContinueNote;

  /// Small note under the rewarded Demolition Charge button: costs an ad, the charge blasts rock, caps the run at 2 stars.
  ///
  /// In en, this message translates to:
  /// **'Ad · blast a way through · max 2★'**
  String get crashChargeNote;

  /// Crash screen button label: start the mission over.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get crashRestart;

  /// Crash screen primary button on training missions: free rewind.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get crashTryAgain;

  /// Subtitle under the Try again button.
  ///
  /// In en, this message translates to:
  /// **'from just before the crash'**
  String get crashTryAgainNote;

  /// Crash screen primary button on an Expedition: fly on from the last staging pad. {pad} is the pad number.
  ///
  /// In en, this message translates to:
  /// **'Resume · pad {pad}'**
  String crashResumePad(int pad);

  /// Subtitle under Resume: the run is capped at 2 stars.
  ///
  /// In en, this message translates to:
  /// **'max 2★'**
  String get crashMaxTwoStars;

  /// Crash screen primary button: fly the mission again.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get crashRetry;

  /// Rank-up card heading over the new rank name. All caps, one line.
  ///
  /// In en, this message translates to:
  /// **'PROMOTED'**
  String get rankUpPromoted;

  /// Rank-up card: one-off coin bonus for the promotion.
  ///
  /// In en, this message translates to:
  /// **'Promotion bonus +{coins} 💰'**
  String rankUpPromotionBonus(int coins);

  /// Rank-up card: the next rank and the XP it needs. {rank} is a rank name (not translated).
  ///
  /// In en, this message translates to:
  /// **'Next: {rank} at {xp} XP'**
  String rankUpNext(String rank, int xp);

  /// Rank-up card: the next rank, the XP it needs and the Garage items it unlocks. {rank} is a rank name, {items} a comma-separated list of item names (neither translated).
  ///
  /// In en, this message translates to:
  /// **'Next: {rank} at {xp} XP · {items}'**
  String rankUpNextWithItems(String rank, int xp, String items);

  /// Rank-up card: an unlocked item is gear (tow gear or a handling kit), now free in the Garage.
  ///
  /// In en, this message translates to:
  /// **'Free · new tow gear in your Garage'**
  String get rankUpFreeGear;

  /// Rank-up card: an unlocked cosmetic, now free in the Garage.
  ///
  /// In en, this message translates to:
  /// **'Free · in your Garage'**
  String get rankUpFreeLook;

  /// Chip on the rank-up card: this gear is fitted to the ship. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'FITTED'**
  String get rankUpFitted;

  /// Chip on the rank-up card: this cosmetic is in use. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'EQUIPPED'**
  String get rankUpEquipped;

  /// Small button on the rank-up card: fit this gear now.
  ///
  /// In en, this message translates to:
  /// **'Fit now'**
  String get rankUpFitNow;

  /// Small button on the rank-up card: use this cosmetic now.
  ///
  /// In en, this message translates to:
  /// **'Use now'**
  String get rankUpUseNow;

  /// Rank-up card button: close the card.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get rankUpContinue;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonHangar.
  ///
  /// In en, this message translates to:
  /// **'Hangar'**
  String get commonHangar;

  /// No description provided for @commonPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get commonPause;

  /// No description provided for @commonSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get commonSettings;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Language setting: follow the phone's language.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageBlurb.
  ///
  /// In en, this message translates to:
  /// **'Menus, controls and guidance. The story stays in English.'**
  String get settingsLanguageBlurb;

  /// Shown when the language follows the phone; {language} is the language's own name, e.g. Deutsch.
  ///
  /// In en, this message translates to:
  /// **'Follows the phone: {language}'**
  String settingsLanguageBlurbSystem(String language);

  /// Last step of the 3 · 2 · 1 · GO start countdown, shown huge mid-screen. One short word, all caps.
  ///
  /// In en, this message translates to:
  /// **'GO'**
  String get hudCountdownGo;

  /// In-flight alert plate after the reactor is destroyed: get to the pad before the timer runs out. All caps, keep short. {time} is a m:ss countdown.
  ///
  /// In en, this message translates to:
  /// **'REACTOR CRITICAL — ESCAPE  {time}'**
  String hudReactorCritical(String time);

  /// In-flight status plate: enemy turrets are disabled for {seconds} more seconds. All caps, keep short; 's' is the seconds unit.
  ///
  /// In en, this message translates to:
  /// **'TURRETS OFFLINE  {seconds}s'**
  String hudTurretsOffline(int seconds);

  /// Label on the fuel gauge, and on the off-screen arrow pointing at a fuel canister. One short word, all caps.
  ///
  /// In en, this message translates to:
  /// **'FUEL'**
  String get hudFuel;

  /// Blinking warning under the fuel gauge. All caps, keep short.
  ///
  /// In en, this message translates to:
  /// **'LOW FUEL'**
  String get hudLowFuel;

  /// HUD line under the fuel gauge after ★★★: what keeps the 3-star rating. {fuel} is a whole percent, {seconds} the seconds left on the 3-star clock. Lower case, short.
  ///
  /// In en, this message translates to:
  /// **'keep ≥{fuel}% fuel · {seconds}s left'**
  String hudTargetThree(int fuel, int seconds);

  /// HUD line under the fuel gauge after ★★: what keeps the 2-star rating. {fuel} is a whole percent. Lower case, short.
  ///
  /// In en, this message translates to:
  /// **'keep ≥{fuel}% fuel'**
  String hudTargetTwo(int fuel);

  /// HUD line under the fuel gauge after ★: one star just needs the delivery. Lower case, short.
  ///
  /// In en, this message translates to:
  /// **'deliver the cargo'**
  String get hudTargetOne;

  /// Label on the hexagonal THRUST button (fires the engine) and title of its tutorial callout. Button label, all caps, very short.
  ///
  /// In en, this message translates to:
  /// **'THRUST'**
  String get hudThrust;

  /// Label on the FIRE button (the ship's cannon) and title of its tutorial callout. Button label, all caps, very short.
  ///
  /// In en, this message translates to:
  /// **'FIRE'**
  String get hudFire;

  /// Label on the small tow-line button: tap drops the towed pod, drag reels the line. Button label, all caps, very short.
  ///
  /// In en, this message translates to:
  /// **'TOW'**
  String get hudTow;

  /// Label on the tow button with a tractor beam: tap drops the pod. Button label, all caps, very short.
  ///
  /// In en, this message translates to:
  /// **'DROP'**
  String get hudDrop;

  /// Salvage badge title while the mystery cache's roulette spins. 'Salvage' is the game's mystery box. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'SALVAGE  ? ? ?'**
  String get hudSalvageSpinning;

  /// Small tag on the salvage badge while the mystery cache opens. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'OPENING…'**
  String get hudSalvageOpening;

  /// Small tag on the salvage badge: the effect is a good one. Game term. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'BOON'**
  String get hudSalvageBoon;

  /// Small tag on the salvage badge: the effect is a bad one. Game term. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'CURSE'**
  String get hudSalvageCurse;

  /// Small tag on the salvage badge: a good effect that applies at once (no timer). All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'BOON · INSTANT'**
  String get hudSalvageBoonInstant;

  /// HUD level label on an Expedition (a multi-haul mission): which haul ('leg') of how many. Short.
  ///
  /// In en, this message translates to:
  /// **'Leg {leg}/{count}'**
  String hudLeg(int leg, int count);

  /// Subtitle on the level intro card of the daily challenge ('Daily dispatch' is the daily mission). {modifier} is the day's modifier name (stays English).
  ///
  /// In en, this message translates to:
  /// **'Daily dispatch · {modifier}'**
  String hudDailyDispatch(String modifier);

  /// Tag over an enemy gun turret (and on the off-screen arrow to it) while FIRE is taught. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'TURRET'**
  String get markerTurret;

  /// Tag under a ring marking a fuel canister to fly through. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'+FUEL'**
  String get markerFuel;

  /// Tag over the cargo pod in the tutorial: fly over it to hook it on the tow line. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'HOOK'**
  String get markerHook;

  /// Tag over the towed pod when the ship is on the pad but the pod isn't: lower the pod onto the pad. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'LOWER ▼'**
  String get markerLower;

  /// Off-screen arrow label pointing at the cargo pod. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'POD'**
  String get markerPod;

  /// Off-screen arrow label pointing at the landing pad. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'PAD'**
  String get markerPad;

  /// Warning arrow round the ship when it points down: turn the nose back up. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'NOSE UP'**
  String get markerNoseUp;

  /// Beacon over the landing pad: both the ship and the pod must be on the pad. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'LAND BOTH'**
  String get markerLandBoth;

  /// Title of the tutorial callout on the steering dial. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'STEER'**
  String get coachSteer;

  /// Tutorial callout beside the THRUST button. One short line.
  ///
  /// In en, this message translates to:
  /// **'Hold to fire the engine'**
  String get coachThrustDetail;

  /// Tutorial callout beside the steering dial on desktop; the keys follow it. One short line.
  ///
  /// In en, this message translates to:
  /// **'Rotate the ship'**
  String get coachSteerDesktop;

  /// Tutorial callout when steering by tilting the phone (held like a steering wheel). One short line.
  ///
  /// In en, this message translates to:
  /// **'Tilt the phone like a wheel to rotate'**
  String get coachSteerTilt;

  /// Tutorial callout on the steering dial in Point steering mode. One short line.
  ///
  /// In en, this message translates to:
  /// **'Drag toward where the nose should point'**
  String get coachSteerPoint;

  /// Tutorial callout on the steering dial. One short line.
  ///
  /// In en, this message translates to:
  /// **'Drag left or right to rotate'**
  String get coachSteerDrag;

  /// Tutorial callout beside FIRE on desktop; the keys follow it. One short line.
  ///
  /// In en, this message translates to:
  /// **'Knock out turrets'**
  String get coachFireDesktop;

  /// Tutorial callout beside the FIRE button. One short line.
  ///
  /// In en, this message translates to:
  /// **'Tap to knock out turrets'**
  String get coachFireTouch;

  /// Chip on the FIRE callout: each cannon shot costs fuel. {percent} is formatted, e.g. '0.5%'.
  ///
  /// In en, this message translates to:
  /// **'{percent} fuel / shot'**
  String coachFireCost(String percent);

  /// Callout after picking up a weapon crate on desktop; the fire keys follow it as keycaps. One short line.
  ///
  /// In en, this message translates to:
  /// **'Loaded. Fire with'**
  String get coachCrateDesktop;

  /// Callout after picking up a weapon crate. {label} is the weapon's short label on the FIRE button (e.g. SEEKER, stays English).
  ///
  /// In en, this message translates to:
  /// **'Loaded. Tap {label} to fire'**
  String coachCrateTouch(String label);

  /// Tag on the first tutorial ring: hover inside it. All caps, very short. The first word alone labels the off-screen arrow.
  ///
  /// In en, this message translates to:
  /// **'HOLD HERE'**
  String get drillHoldLabel;

  /// Radio line from the control tower (TOWER) on the first tutorial ring. 'her' is the ship. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Lift into the ring and hold her there. Feather the thrust: short taps, not one long burn.'**
  String get drillHoldTower;

  /// Tag on a tutorial ring to fly through. All caps, very short. The first word alone labels the off-screen arrow.
  ///
  /// In en, this message translates to:
  /// **'FLY HERE'**
  String get drillReachLabel;

  /// Radio line from the control tower (TOWER) on the fly-through tutorial ring. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Tilt a little toward the ring, not a lot. Small tilt, small push. Level out to stop.'**
  String get drillReachTower;

  /// Tag on the last tutorial ring: land inside it. All caps, very short. The first word alone labels the off-screen arrow.
  ///
  /// In en, this message translates to:
  /// **'SET DOWN'**
  String get drillLandLabel;

  /// Radio line from the control tower (TOWER) on the landing tutorial ring. 'her' is the ship. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Now set her down in the ring. Nose up, ease off, let her settle.'**
  String get drillLandTower;

  /// Crash screen advice line. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'The nose was pointing down, so the engine pushed you into the rock. Keep the nose within a quarter turn of up.'**
  String get tipNoseDown;

  /// Crash screen advice line. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'Came down too fast. Short taps of thrust slow the fall before the floor.'**
  String get tipHardLanding;

  /// Crash screen advice line. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'Hit the rock too fast. Slow touches only scrape, so ease in near walls.'**
  String get tipWallHit;

  /// Crash screen advice line. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'Moving machinery breaks the hull on any touch. Wait for the gap.'**
  String get tipMachinery;

  /// Crash screen advice line. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'A turret shell got you. Shoot first, or stay out of its sight line.'**
  String get tipShot;

  /// Crash screen advice line: the meltdown timer ran out after the player destroyed the enemy reactor. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'The reactor blew. After a reactor kill, head for the pad straight away.'**
  String get tipMeltdown;

  /// Radio line from dispatch (OPS) when the route guide is on in a level with turrets: the guide marks where to stop and shoot. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Route is on your screen. Hold at each red ⊕ and fire along its dashes. Red dots are under fire.'**
  String get commsRouteArmed;

  /// Radio line from the control tower (TOWER) explaining the star rating on the second tutorial mission. Keep the ★ symbols. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Stars: ★ deliver, ★★ save fuel, ★★★ save more and beat the clock. Your target is under the fuel bar.'**
  String get commsStarRules;

  /// Radio line from dispatch (OPS) on a ship's first flight. {ship} is the ship's name (stays English) and {blurb} its translated blurb (shipBlurb…).
  ///
  /// In en, this message translates to:
  /// **'You\'re flying the {ship}. {blurb}'**
  String commsShipIntro(String ship, String blurb);

  /// Radio line from dispatch (OPS) the first time a level has a fuel canister. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Fuel canister marked. Fly through it to top up the tank.'**
  String get commsCanister;

  /// Radio line (TOWER) on the first flight: names the camera mode and how to change it. {mode} is the camera mode's name from Settings. 'Pause → Settings → Camera' must match the menu names.
  ///
  /// In en, this message translates to:
  /// **'Camera: {mode}. Pinch to zoom; more in Pause → Settings → Camera.'**
  String commsCameraTipTouch(String mode);

  /// Desktop version of commsCameraTipTouch (mouse wheel instead of pinch). {mode} is the camera mode's name from Settings.
  ///
  /// In en, this message translates to:
  /// **'Camera: {mode}. Scroll to zoom; more in Pause → Settings → Camera.'**
  String commsCameraTipDesktop(String mode);

  /// Radio line (TOWER) when the tutorial flight drills end early. 'Pod' is the cargo. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Good enough for now. Go and hook the pod: hover low over it.'**
  String get commsDrillsSkipped;

  /// Radio line (TOWER) after the tutorial flight drills. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Nicely flown. Now the pod: hover low over it and the hook catches it.'**
  String get commsDrillsDone;

  /// Urgent radio line (TOWER) when the ship points down. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Nose down! The engine pushes where the nose points. Turn back toward up before you burn.'**
  String get commsNoseDown;

  /// Radio line (TOWER) when tilt steering is on but the phone is held flat. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone up like a wheel to steer by tilt.'**
  String get commsTiltFlat;

  /// Radio line (TOWER) on the first gentle touch of a cave wall. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Shields take slow touches. Hit the rock fast and you crash.'**
  String get commsScrapeHint;

  /// Radio line (TOWER) on desktop, once ever: the keys for the tow line. Keep the key names E, Z, X. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Line control is yours: E drops the pod, Z and X reel it in and out.'**
  String get commsTowTipDesktop;

  /// Radio line (TOWER) once ever: the tow button. 'TOW' must match the button label (hudTow). Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Line control is yours: tap TOW to drop the pod, drag it to reel the line.'**
  String get commsTowTipTouch;

  /// Radio line (OPS) when one haul of an Expedition (multi-haul mission) lands: the tank is refilled and the pad is a checkpoint. {pod} is the pod just delivered, {leg} the next haul, {count} the number of hauls.
  ///
  /// In en, this message translates to:
  /// **'Pod {pod} delivered. Tanks full, this pad saves your place. Leg {leg} of {count}: pod marked.'**
  String commsLegDelivered(int pod, int leg, int count);

  /// Radio line (TOWER): a landing fixed the Fuel Leak curse. Short.
  ///
  /// In en, this message translates to:
  /// **'Leak patched. Nice.'**
  String get commsLeakPatched;

  /// Radio line (TOWER): spinning the ship shook off the Swarm Sting curse (a space bee). Short.
  ///
  /// In en, this message translates to:
  /// **'Bee\'s gone. Good shake.'**
  String get commsBeeGone;

  /// Radio line (OPS): the Compactor boon (smaller ship) is ending. Max ~110 characters.
  ///
  /// In en, this message translates to:
  /// **'Compactor\'s wearing off. You\'ll grow back when there\'s room.'**
  String get commsCompactorEnding;

  /// Radio line (OPS): the Overshield boon absorbed one crash and is used up. Short.
  ///
  /// In en, this message translates to:
  /// **'Overshield took that one. It\'s gone now.'**
  String get commsOvershieldUsed;

  /// Mission briefing ship picker: why a ship can't fly this mission. One line, short.
  ///
  /// In en, this message translates to:
  /// **'Too wide for these tunnels'**
  String get shipsFitTooBig;

  /// Mission briefing ship picker: why a ship can't fly this mission (gravity too strong). One line, short.
  ///
  /// In en, this message translates to:
  /// **'Not enough lift here'**
  String get shipsFitLowLift;

  /// Mission briefing ship picker: why a ship can't fly this mission. One line, short.
  ///
  /// In en, this message translates to:
  /// **'Tank too small for this run'**
  String get shipsFitLowFuel;

  /// Mission briefing ship picker: why a ship can't fly this mission. One line, short.
  ///
  /// In en, this message translates to:
  /// **'Needs a cannon for the turrets'**
  String get shipsFitNeedsCannon;

  /// Mission briefing ship picker: a type-rating mission is flown only in the ship it rates. One line, short.
  ///
  /// In en, this message translates to:
  /// **'Type rating: fly the rated ship'**
  String get shipsFitParOnly;

  /// Mission complete XP breakdown line (label left of the XP number). Short.
  ///
  /// In en, this message translates to:
  /// **'Daily challenge'**
  String get xpDailyChallenge;

  /// XP breakdown line: daily streak bonus; {days} is the streak length in days.
  ///
  /// In en, this message translates to:
  /// **'Streak ×{days}'**
  String xpStreak(int days);

  /// XP breakdown line: first time this mission was delivered. Short.
  ///
  /// In en, this message translates to:
  /// **'First delivery'**
  String get xpFirstDelivery;

  /// XP breakdown line: stars earned for the first time on this run. Short.
  ///
  /// In en, this message translates to:
  /// **'New stars ×{count}'**
  String xpNewStars(int count);

  /// XP breakdown line: a replay that earned nothing new. Short.
  ///
  /// In en, this message translates to:
  /// **'Repeat delivery'**
  String get xpRepeatDelivery;

  /// XP breakdown line: fastest time on this mission. Short.
  ///
  /// In en, this message translates to:
  /// **'Personal best'**
  String get xpPersonalBest;

  /// XP breakdown line: delivered without a retry. Short.
  ///
  /// In en, this message translates to:
  /// **'Clean flight'**
  String get xpCleanFlight;

  /// XP breakdown line when replays already used today's XP budget.
  ///
  /// In en, this message translates to:
  /// **'Daily replay XP limit reached'**
  String get xpReplayLimit;

  /// XP breakdown line: escaped a reactor meltdown. Short.
  ///
  /// In en, this message translates to:
  /// **'Reactor escape'**
  String get xpReactorEscape;

  /// XP breakdown line: bonus for delivering while cursed by salvage; {curse} is the curse's English name.
  ///
  /// In en, this message translates to:
  /// **'Grit: {curse}'**
  String xpGrit(String curse);

  /// XP breakdown line; {title} is the achievement's English name.
  ///
  /// In en, this message translates to:
  /// **'Achievement: {title}'**
  String xpAchievement(String title);

  /// Hangar Garage tile subtitle: the next item unlocks for free at a pilot rank. {item} and {rank} are English names. One line.
  ///
  /// In en, this message translates to:
  /// **'{item} · free at {rank}'**
  String garageGoalFreeAt(String item, String rank);

  /// Hangar Garage tile subtitle: coins still needed for the next item. {item} is an English name. One line.
  ///
  /// In en, this message translates to:
  /// **'{item} · {coins} 💰 to go'**
  String garageGoalCoinsToGo(String item, int coins);

  /// XP line for a cursed delivery during a salvage season that multiplies grit; {curse} is the curse's English name.
  ///
  /// In en, this message translates to:
  /// **'Grit ×{mul}: {curse}'**
  String xpGritSeason(int mul, String curse);

  /// Toast title when the pilot places top 10 on today's daily board and earns the Dispatch Ace livery.
  ///
  /// In en, this message translates to:
  /// **'LIVERY EARNED · DISPATCH ACE'**
  String get toastAceKicker;

  /// Toast line: board placing; {tier} is the dispatch tier's English name (Cadet, Line…).
  ///
  /// In en, this message translates to:
  /// **'#{rank} on today\'s {tier} board  ·  in the Garage'**
  String toastAceLine(int rank, String tier);

  /// Garage tile tag on an item that can't be bought, only earned (e.g. the Dispatch Ace livery). Short, after a lock icon.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get garageEarnedOnly;

  /// Android notification channel name (Settings → Notifications) for return reminders. Short.
  ///
  /// In en, this message translates to:
  /// **'Mission reminders'**
  String get reminderChannelName;

  /// Android notification channel description. 'Daily dispatch' is the daily challenge; a 'relief run' is a mission.
  ///
  /// In en, this message translates to:
  /// **'Daily dispatch, streaks and the next relief run'**
  String get reminderChannelDesc;

  /// Reminder notification title after 'OPS · ': the daily-challenge streak, {days} days in a row (always 3 or more).
  ///
  /// In en, this message translates to:
  /// **'{days}-day streak'**
  String reminderStreakTitle(int days);

  /// Reminder body: flying today's daily challenge keeps the streak going.
  ///
  /// In en, this message translates to:
  /// **'Today\'s dispatch keeps it alive. One flight.'**
  String get reminderStreakBodyA;

  /// Reminder body: {next} is the streak length after today's daily.
  ///
  /// In en, this message translates to:
  /// **'One dispatch today and the streak holds at {next}.'**
  String reminderStreakBodyB(int next);

  /// Reminder body for a mission the player tried and hasn't cleared; its route guide is unlocked.
  ///
  /// In en, this message translates to:
  /// **'Still waiting on that run, pilot. The route guide is ready when you are.'**
  String get reminderStalledRoute;

  /// Reminder body for a mission the player tried and hasn't cleared.
  ///
  /// In en, this message translates to:
  /// **'Still waiting on that run, pilot. Tank\'s full for another try.'**
  String get reminderStalledRetry;

  /// Reminder title after 'OPS · ': stars still needed to open the next world; {place} is its settlement name (stays English).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}} to {place}'**
  String reminderGateTitle(int count, String place);

  /// Reminder body: replaying a finished mission with less fuel earns stars that open {place} (a settlement name).
  ///
  /// In en, this message translates to:
  /// **'Fly a cleared mission again on less fuel and {place} opens.'**
  String reminderGateBodyA(String place);

  /// Reminder body: a better star rating on a finished mission opens {place} (a settlement name).
  ///
  /// In en, this message translates to:
  /// **'A better score on any cleared mission and {place} opens up.'**
  String reminderGateBodyB(String place);

  /// Reminder title after 'OPS · ': a note about gear in the Garage.
  ///
  /// In en, this message translates to:
  /// **'Hangar note'**
  String get reminderGearTitle;

  /// Reminder body: {gear} is a tow gear or handling kit name (stays English).
  ///
  /// In en, this message translates to:
  /// **'You have the coins for the {gear}. The Garage is holding it for you.'**
  String reminderGearBodyA(String gear);

  /// Reminder body: {gear} is a tow gear or handling kit name (stays English).
  ///
  /// In en, this message translates to:
  /// **'The {gear} is in reach. The Garage is holding it for you.'**
  String reminderGearBodyB(String gear);

  /// Reminder title after 'OPS · ': the three daily tasks (contracts). Same term as menuReliefRequests.
  ///
  /// In en, this message translates to:
  /// **'Relief requests'**
  String get reminderContractsTitle;

  /// Reminder body about the three daily tasks.
  ///
  /// In en, this message translates to:
  /// **'Three new requests on the board. Bonus XP for all three.'**
  String get reminderContractsBodyA;

  /// Reminder body about the three daily tasks.
  ///
  /// In en, this message translates to:
  /// **'New relief requests are up. Clear all three for a bonus.'**
  String get reminderContractsBodyB;

  /// Reminder title after 'OPS · ': the daily challenge. Same term as hudDailyDispatch.
  ///
  /// In en, this message translates to:
  /// **'Daily dispatch'**
  String get reminderDailyTitle;

  /// Reminder body about the daily challenge.
  ///
  /// In en, this message translates to:
  /// **'A new relief run is posted. One flight, today only.'**
  String get reminderDailyBodyA;

  /// Reminder body about the daily challenge ('twist' = today's modifier).
  ///
  /// In en, this message translates to:
  /// **'Today\'s dispatch is up: one run, one twist, today only.'**
  String get reminderDailyBodyB;

  /// Reminder body for the free Expedition; {brief} is its story brief (stays English).
  ///
  /// In en, this message translates to:
  /// **'Expedition: {brief}'**
  String reminderExpeditionBody(String brief);

  /// Last reminder: {place} is a settlement, {cargo} the next mission's cargo (both stay English).
  ///
  /// In en, this message translates to:
  /// **'{place} is holding your next run: {cargo}.'**
  String reminderFarewellBodyA(String place, String cargo);

  /// Last reminder: 'the Narrows' is the game's setting (proper name). {cargo} and {place} stay English.
  ///
  /// In en, this message translates to:
  /// **'The Narrows still need pilots. {cargo} is waiting at {place}.'**
  String reminderFarewellBodyB(String cargo, String place);

  /// Story chapter card button: skip the remaining pages. Very short.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get storySkip;

  /// Story chapter card button: next page. Very short.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get storyNext;

  /// Story chapter card button on the last page. Short.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get storyContinue;

  /// Story chapter card kicker: the world's chapter number.
  ///
  /// In en, this message translates to:
  /// **'Chapter {n}'**
  String storyChapter(int n);

  /// Story chapter card kicker on a world's ending.
  ///
  /// In en, this message translates to:
  /// **'Chapter {n} complete'**
  String storyChapterComplete(int n);

  /// Story chapter card kicker for the Expeditions (the story's second act). Roman numeral.
  ///
  /// In en, this message translates to:
  /// **'Act II'**
  String get storyActTwo;

  /// Story chapter card kicker at the end of the second act.
  ///
  /// In en, this message translates to:
  /// **'Act II complete'**
  String get storyActTwoComplete;

  /// Story chapter card kicker on the first chapter: the story's name. 'Lifeline' is a proper name: keep it, translate 'Operation'.
  ///
  /// In en, this message translates to:
  /// **'Operation Lifeline'**
  String get storyOperationLifeline;

  /// Daily challenge modifier name: no modifier. Short.
  ///
  /// In en, this message translates to:
  /// **'Standard Run'**
  String get dailyStandardRun;

  /// Daily challenge modifier description.
  ///
  /// In en, this message translates to:
  /// **'Normal physics.'**
  String get dailyStandardRunDesc;

  /// Daily challenge modifier name. Short.
  ///
  /// In en, this message translates to:
  /// **'Low Gravity'**
  String get dailyLowGravity;

  /// Daily challenge modifier description.
  ///
  /// In en, this message translates to:
  /// **'Half gravity — floatier flight.'**
  String get dailyLowGravityDesc;

  /// Daily challenge modifier name (stronger gravity). Short.
  ///
  /// In en, this message translates to:
  /// **'Heavy Haul'**
  String get dailyHeavyHaul;

  /// Daily challenge modifier description.
  ///
  /// In en, this message translates to:
  /// **'Extra gravity — heavier control.'**
  String get dailyHeavyHaulDesc;

  /// Daily challenge modifier name. Short.
  ///
  /// In en, this message translates to:
  /// **'Fuel Crisis'**
  String get dailyFuelCrisis;

  /// Daily challenge modifier description.
  ///
  /// In en, this message translates to:
  /// **'Twice the fuel burn rate.'**
  String get dailyFuelCrisisDesc;

  /// Daily challenge modifier name (fuel lasts longer). Short.
  ///
  /// In en, this message translates to:
  /// **'Fuel Rich'**
  String get dailyFuelRich;

  /// Daily challenge modifier description.
  ///
  /// In en, this message translates to:
  /// **'Half the fuel burn rate.'**
  String get dailyFuelRichDesc;

  /// Daily challenge type: fly a different ship. A game term, kept as 'Test Flight' in factsTestFlight.
  ///
  /// In en, this message translates to:
  /// **'Test Flight'**
  String get dailyTestFlight;

  /// Test Flight daily description; {ship} is a ship name (stays English). The ship's translated blurb (shipBlurb…) follows.
  ///
  /// In en, this message translates to:
  /// **'Fly the {ship} today.'**
  String dailyTestFlightDesc(String ship);

  /// Daily challenge modifier name: three mystery caches. Short.
  ///
  /// In en, this message translates to:
  /// **'Salvage Chaos'**
  String get dailySalvageChaos;

  /// Daily challenge modifier description. Boon/curse as in hudSalvageBoon/hudSalvageCurse.
  ///
  /// In en, this message translates to:
  /// **'Three mystery caches. Boon or curse: 50/50.'**
  String get dailySalvageChaosDesc;

  /// Ship blurb (Garage, briefing, OPS radio intro): one or two short sentences on how the Kestrel (baseline ship) handles. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Standard hauler. Balanced and forgiving.'**
  String get shipBlurbKestrel;

  /// Ship blurb (Garage, briefing, OPS radio intro): one or two short sentences on how the Hopper (light ship) handles. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Light scout. Quick turns, small tank.'**
  String get shipBlurbHopper;

  /// Ship blurb (Garage, briefing, OPS radio intro): one or two short sentences on how the Mule (heavy lifter) handles. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Heavy lifter. Big engine and tank, slow to turn.'**
  String get shipBlurbMule;

  /// Ship blurb (Garage, briefing, OPS radio intro): one or two short sentences on how the Skate (levels itself when the controls are released) handles. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Stabilised. Rights itself when you let go.'**
  String get shipBlurbSkate;

  /// Ship blurb (Garage, briefing, OPS radio intro): one or two short sentences on how the Vector (hover assist cancels gravity while thrusting) handles. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Fly-by-wire. Cancels gravity while thrusting.'**
  String get shipBlurbVector;

  /// Ship blurb (Garage, briefing, OPS radio intro): one or two short sentences on how the Talon (armed: nose cannon) handles. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Armed escort. Nose cannon, shots cost fuel.'**
  String get shipBlurbTalon;

  /// Garage blurb of the stock tow cable "Steel Winch Cable" (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Rigid and predictable. The baseline.'**
  String get gearBlurbRopeCable;

  /// Garage blurb of the "Tow Chain" (damps the pod's swing, heavier pod) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Heavy links calm the swing, but add weight to the load.'**
  String get gearBlurbRopeChain;

  /// Garage blurb of the "Long Line" tow (longer reach, a little stretch) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Grabs a little further and gives on hard stops; swings wider.'**
  String get gearBlurbRopeBraided;

  /// Garage blurb of the "Magnetic Grapple" (catches the pod from a hover, springy) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Grabs the pod from a hover. Springy: it bounces on stops.'**
  String get gearBlurbRopeEnergy;

  /// Garage blurb of the "Shock Cord" (very elastic tow) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Very elastic: soaks up bumps, slingshots the pod. Imprecise.'**
  String get gearBlurbRopeNeon;

  /// Garage blurb of the "Tractor Beam" (tows with a beam, costs fuel) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Locks on from range, no line. Burns fuel; rock breaks the beam.'**
  String get gearBlurbRopeTractor;

  /// Garage blurb of the stock handling kit "Standard Fit" (no kit fitted) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The ship as delivered.'**
  String get gearBlurbKitNone;

  /// Garage blurb of the "Gyro Stabiliser" kit (keep the numbers as they are) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Rights the ship when you let go. Burns 6% more fuel.'**
  String get gearBlurbKitGyro;

  /// Garage blurb of the "Vernier Thrusters" kit (keep the numbers as they are) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Turns 25% faster. Tank 10% smaller.'**
  String get gearBlurbKitVerniers;

  /// Garage blurb of the "Inertial Dampers" kit (keep the numbers as they are) (one line under its name). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Drift dies away: easy stops and hovers. Slower, 8% more fuel.'**
  String get gearBlurbKitDampers;

  /// Armory blurb of the Talon's built-in cannon ("Autocannon"). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The Talon\'s nose gun. Each round costs fuel; it knocks out turrets and shoots down their shells, but bounces off rock and machinery.'**
  String get weaponBlurbCannon;

  /// Armory blurb of the "Demolition Charge" (a blast around the ship). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'A shockwave around the ship: wrecks every obstacle and turret in reach, swats incoming fire and blows a hole in the rock. Your hull is shielded; the pod gets shoved.'**
  String get weaponBlurbDemoCharge;

  /// Armory blurb of the "Gravity Bomb" (dropped, falls under local gravity; wells = gravity wells). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Released from the belly and left to fall: it follows the local pull (wind and wells bend it) and bursts on contact.'**
  String get weaponBlurbGravityBomb;

  /// Armory blurb of the "Mining Laser" (held beam). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Hold to cut. A short beam from the nose that tunnels through rock, slices machinery and burns shells that cross it. Ammo is seconds of beam.'**
  String get weaponBlurbMiningLaser;

  /// Armory blurb of the "Seeker Missile" (homing). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Locks on to the nearest turret, reactor or obstacle in sight and steers itself there.'**
  String get weaponBlurbSeeker;

  /// Armory blurb of the "Flak Burst" (five pellets in a fan; limpet guns = small wall-mounted turrets). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Five pellets in a fan. Short work of pendulums and limpet guns, no use against rock.'**
  String get weaponBlurbFlak;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Overshield boon. Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Overshield up. It takes one hit for you.'**
  String get salvageQuipOvershield;

  /// Pilot Logbook relic catalogue: what the Overshield boon does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The next crash or shell within 10 s just bounces off.'**
  String get salvageBlurbOvershield;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Top-off boon (refuel). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Spare fuel in that one. Tank topped off.'**
  String get salvageQuipTopOff;

  /// Pilot Logbook relic catalogue: what the Top-off boon (refuel) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'A third of a tank, on the spot.'**
  String get salvageBlurbTopOff;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Afterburner boon (more thrust). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Afterburner kit. Extra push, same fuel.'**
  String get salvageQuipAfterburner;

  /// Pilot Logbook relic catalogue: what the Afterburner boon (more thrust) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'40% more thrust for 8 s, no extra fuel.'**
  String get salvageBlurbAfterburner;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Fuel Saver boon (no fuel burn). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Fuel saver online. Burn all you like.'**
  String get salvageQuipFuelSaver;

  /// Pilot Logbook relic catalogue: what the Fuel Saver boon (no fuel burn) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The engine burns nothing for 10 s.'**
  String get salvageBlurbFuelSaver;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Stealth Field boon (turrets can't lock on). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Stealth field. The guns can\'t see you.'**
  String get salvageQuipStealth;

  /// Pilot Logbook relic catalogue: what the Stealth Field boon (turrets can't lock on) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Turrets can\'t lock on for 8 s.'**
  String get salvageBlurbStealth;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Compactor boon (the ship shrinks). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Compactor! You\'re pocket-sized. Squeeze through while it lasts.'**
  String get salvageQuipCompactor;

  /// Pilot Logbook relic catalogue: what the Compactor boon (the ship shrinks) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The ship shrinks to 70% for 15 s. It grows back when there\'s room.'**
  String get salvageBlurbCompactor;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Chrono boon (slow motion). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Chrono field. Everything slows down. Take your time.'**
  String get salvageQuipChrono;

  /// Pilot Logbook relic catalogue: what the Chrono boon (slow motion) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The cave runs at 60% speed for 6 s.'**
  String get salvageBlurbChrono;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Anti-grav boon (half gravity). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Anti-grav bubble. Light as a feather.'**
  String get salvageQuipAntiGrav;

  /// Pilot Logbook relic catalogue: what the Anti-grav boon (half gravity) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Half the pull on ship and pod for 10 s.'**
  String get salvageBlurbAntiGrav;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Lucky Salvage boon (bonus coins on delivery; {coins} is the amount). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Valuables! Bring them home: +{coins} coins on delivery.'**
  String salvageQuipLucky(int coins);

  /// Pilot Logbook relic catalogue: what the Lucky Salvage boon (bonus coins on delivery; {coins} is the amount) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'+{coins} coins, paid if you deliver.'**
  String salvageBlurbLucky(int coins);

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Ammo Cache boon (FIRE = the fire button's label, hudFire). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Ordnance in there. Check your FIRE button.'**
  String get salvageQuipAmmoCache;

  /// Pilot Logbook relic catalogue: what the Ammo Cache boon (FIRE = the fire button's label, hudFire) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'A random weapon\'s ammo for this flight.'**
  String get salvageBlurbAmmoCache;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Swarm Sting curse (a bee makes the hull swell; spinning shakes it off). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'That was a hive. You\'re swelling up. Spin to shake it off!'**
  String get salvageQuipSwarmSting;

  /// Pilot Logbook relic catalogue: what the Swarm Sting curse (a bee makes the hull swell; spinning shakes it off) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'A bee stings the hull: it swells for 10 s. Spinning shakes it off.'**
  String get salvageBlurbSwarmSting;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Fuel Leak curse (double fuel burn until a touchdown). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Booby trap! You\'re leaking fuel. Set down to patch it.'**
  String get salvageQuipFuelLeak;

  /// Pilot Logbook relic catalogue: what the Fuel Leak curse (double fuel burn until a touchdown) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Double fuel burn for 8 s. A touchdown patches it.'**
  String get salvageBlurbFuelLeak;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Spore Trip curse (the screen wobbles). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Those were spores. Things may look… wobbly. Trust your gauges.'**
  String get salvageQuipSporeTrip;

  /// Pilot Logbook relic catalogue: what the Spore Trip curse (the screen wobbles) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Alien spores: the cave wobbles and shimmers for 8 s.'**
  String get salvageBlurbSporeTrip;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Crossed Wires curse (steering swaps sides). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Short circuit! Left is right and right is left. Easy now.'**
  String get salvageQuipCrossedWires;

  /// Pilot Logbook relic catalogue: what the Crossed Wires curse (steering swaps sides) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Steering swaps sides for 5 s (never near the pad).'**
  String get salvageBlurbCrossedWires;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Sputter curse (the engine cuts out briefly). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Dirty fuel. The engine\'s coughing.'**
  String get salvageQuipSputter;

  /// Pilot Logbook relic catalogue: what the Sputter curse (the engine cuts out briefly) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The engine cuts out for a blink every second, for 6 s.'**
  String get salvageBlurbSputter;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Blackout curse (only a headlamp lights the cave). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Lights out! Headlamp only. Use the minimap.'**
  String get salvageQuipBlackout;

  /// Pilot Logbook relic catalogue: what the Blackout curse (only a headlamp lights the cave) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Only the headlamp lights the cave for 8 s.'**
  String get salvageBlurbBlackout;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Hiccups curse (the gyro kicks the nose around). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Gyro hiccups. Hold on… hic!'**
  String get salvageQuipHiccups;

  /// Pilot Logbook relic catalogue: what the Hiccups curse (the gyro kicks the nose around) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The gyro kicks the nose about for 6 s.'**
  String get salvageBlurbHiccups;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Heavy Heart curse (the towed pod gets heavier). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Something crawled into the pod. It\'s heavier now.'**
  String get salvageQuipHeavyHeart;

  /// Pilot Logbook relic catalogue: what the Heavy Heart curse (the towed pod gets heavier) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'The towed pod weighs 40% more for 10 s.'**
  String get salvageBlurbHeavyHeart;

  /// Radio line (comms HUD) when a mystery salvage cache turns out to be the Flare Beacon curse (turrets reload faster). Keep it short (it is read in flight). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'A flare\'s stuck to your hull. Every gun knows where you are!'**
  String get salvageQuipFlareBeacon;

  /// Pilot Logbook relic catalogue: what the Flare Beacon curse (turrets reload faster) does. Keep the numbers. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Turrets reload 50% faster for 6 s.'**
  String get salvageBlurbFlareBeacon;

  /// Hangar chip tooltip for the "Midwinter Airlift" salvage season (December event: more mystery caches, kinder ones, Lucky Salvage pays double). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'More relic caches, more boons, lucky finds pay double.'**
  String get seasonBlurbMidwinterAirlift;

  /// Radio line (OPS) once a session during the "Midwinter Airlift" salvage season. At most ~110 characters. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Midwinter Airlift is on. More relic caches out there, and lucky finds pay double.'**
  String get seasonLineMidwinterAirlift;

  /// Hangar chip tooltip for the "Relic Storm" salvage season (late October: more caches, more curses, Grit pay doubled; Grit as in xpGrit). Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Relics misbehave: more caches, more curses, double Grit pay.'**
  String get seasonBlurbRelicStorm;

  /// Radio line (GROVE, a xenobiologist) once a session during the "Relic Storm" salvage season. At most ~110 characters. Grit as in xpGrit.
  ///
  /// In en, this message translates to:
  /// **'The caves are humming hard. Relics are waking up wrong. Fly a curse home: grit pays double.'**
  String get seasonLineRelicStorm;

  /// Achievement description (Awards screen) for "First Haul". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete your first mission.'**
  String get achDescFirstHaul;

  /// Achievement description (Awards screen) for "Fuel Miser". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete a level with 85% or more fuel remaining.'**
  String get achDescFuelMiser;

  /// Achievement description (Awards screen) for "Speed Hauler". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete any level in under 30 seconds.'**
  String get achDescSpeedHauler;

  /// Achievement description (Awards screen) for "No Scratch". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete 5 levels in a row without retrying.'**
  String get achDescNoScratch;

  /// Achievement description (Awards screen) for "Perfect Pilot". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Earn 3 stars on every level.'**
  String get achDescPerfectPilot;

  /// Achievement description (Awards screen) for "Mission 10". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Reach Mission 10.'**
  String get achDescLevel10;

  /// Achievement description (Awards screen) for "every mission". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete every mission.'**
  String get achDescLevel20;

  /// Achievement description (Awards screen) for "Daily Pilot". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete a daily challenge.'**
  String get achDescDailyPilot;

  /// Achievement description (Awards screen) for "Cargo Swinger". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Attach rope and swing cargo 360° before landing.'**
  String get achDescCargoSwinger;

  /// Achievement description (Awards screen) for "Commercial Pilot rank". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Earn your Commercial Pilot licence.'**
  String get achDescRankCommercial;

  /// Achievement description (Awards screen) for "Captain rank". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Make Captain.'**
  String get achDescRankCaptain;

  /// Achievement description (Awards screen) for "top rank". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Reach the top of the pilot career.'**
  String get achDescRankChief;

  /// Achievement description (Awards screen) for "Full Manifest (contracts = relief requests, menuReliefRequests)". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete all of a day\'s contracts.'**
  String get achDescFullManifest;

  /// Achievement description (Awards screen) for "Week on Duty". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete the daily challenge 7 days in a row.'**
  String get achDescWeekOnDuty;

  /// Achievement description (Awards screen) for "Century Hauler". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Deliver 100 cargos.'**
  String get achDescCenturyHauler;

  /// Achievement description (Awards screen) for "Fleet Qualified". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Hold a type rating for every ship.'**
  String get achDescFleetQualified;

  /// Achievement description (Awards screen) for "Off Type". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Earn 3 stars on a mission in a ship other than its own.'**
  String get achDescOffType;

  /// Achievement description (Awards screen) for "Storm Rider". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Earn 3 stars on a mission with wind.'**
  String get achDescStormRider;

  /// Achievement description (Awards screen) for "Orbital Mechanic". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Earn 3 stars on a mission with a gravity well.'**
  String get achDescOrbitalMechanic;

  /// Achievement description (Awards screen) for "Heavy Lifter". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Deliver cargo at 1.5 g or more.'**
  String get achDescHeavyLifter;

  /// Achievement description (Awards screen) for "Test Pilot ("Test Flight" is the daily modifier's name, dailyTestFlight)". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Complete a Test Flight daily challenge.'**
  String get achDescTestPilot;

  /// Achievement description (Awards screen) for "Weapons Hot". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Destroy your first defence turret.'**
  String get achDescWeaponsHot;

  /// Achievement description (Awards screen) for "Meltdown Escape". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Destroy a reactor core and deliver before it blows.'**
  String get achDescMeltdownEscape;

  /// Achievement description (Awards screen) for "Hold Fire". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Deliver on a defended mission in an armed ship without firing a shot.'**
  String get achDescHoldFire;

  /// Achievement description (Awards screen) for "Hot Refuel". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Collect 10 fuel canisters in flight.'**
  String get achDescHotRefuel;

  /// Achievement description (Awards screen) for "Opened the Box". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Open your first mystery salvage cache.'**
  String get achDescOpenedTheBox;

  /// Achievement description (Awards screen) for "Gambler". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Open 50 mystery salvage caches.'**
  String get achDescGambler;

  /// Achievement description (Awards screen) for "Ghost Protocol". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Fly through a turret\'s sights under a Stealth Field.'**
  String get achDescGhostProtocol;

  /// Achievement description (Awards screen) for "Bee-lieve It". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Deliver while still swollen from a Swarm Sting.'**
  String get achDescBeeLieveIt;

  /// Achievement description (Awards screen) for "Bad Trip, Good Landing". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Deliver during a Spore Trip.'**
  String get achDescBadTrip;

  /// Achievement description (Awards screen) for "Shake It Off". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Spin a Swarm Sting\'s bee off before it wears off.'**
  String get achDescShakeItOff;

  /// Achievement description (Awards screen) for "Four-Leaf Clover (boon as in hudSalvageBoon)". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Open three boons in a row.'**
  String get achDescClover;

  /// Achievement description (Awards screen) for "Salvage Collector (Logbook = logbookTitle)". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Find every mystery salvage effect (see the Logbook).'**
  String get achDescSalvageCollector;

  /// Achievement description (Awards screen) for "Flawless World". The title stays English. Names (ships, gear, weapons, salvage effects, ranks) stay English.
  ///
  /// In en, this message translates to:
  /// **'Fly every mission of one world flawless: 3 stars and not one scrape.'**
  String get achDescFlawlessWorld;

  /// Rank perk (rank-up card, logbook) for the first (Student Pilot) rank. Keep any Garage item name in English, exactly: none.
  ///
  /// In en, this message translates to:
  /// **'Welcome aboard'**
  String get rankPerkStudent;

  /// Rank perk (rank-up card, logbook) for the Private Pilot (new insignia: silver wings) rank. Keep any Garage item name in English, exactly: none.
  ///
  /// In en, this message translates to:
  /// **'Silver wings'**
  String get rankPerkPrivate;

  /// Rank perk (rank-up card, logbook) for the Commercial Pilot (more coins from payouts; daily contracts = menuReliefRequests) rank. Keep any Garage item name in English, exactly: none.
  ///
  /// In en, this message translates to:
  /// **'+5% currency · Daily contracts'**
  String get rankPerkCommercial;

  /// Rank perk (rank-up card, logbook) for the Second Officer rank. Keep any Garage item name in English, exactly: "Long Line" (tow gear).
  ///
  /// In en, this message translates to:
  /// **'Long Line tow gear'**
  String get rankPerkSecondOfficer;

  /// Rank perk (rank-up card, logbook) for the First Officer rank. Keep any Garage item name in English, exactly: "Carbon" (a livery).
  ///
  /// In en, this message translates to:
  /// **'+10% currency · Carbon livery'**
  String get rankPerkFirstOfficer;

  /// Rank perk (rank-up card, logbook) for the Senior First Officer rank. Keep any Garage item name in English, exactly: "Afterburner" (a plume).
  ///
  /// In en, this message translates to:
  /// **'Afterburner plume'**
  String get rankPerkSeniorFirstOfficer;

  /// Rank perk (rank-up card, logbook) for the Captain rank. Keep any Garage item name in English, exactly: "Captain's Gold Trim" (a livery).
  ///
  /// In en, this message translates to:
  /// **'+15% currency · Captain\'s Gold Trim livery'**
  String get rankPerkCaptain;

  /// Rank perk (rank-up card, logbook) for the Senior Captain (new insignia: a command star) rank. Keep any Garage item name in English, exactly: none.
  ///
  /// In en, this message translates to:
  /// **'Command star'**
  String get rankPerkSeniorCaptain;

  /// Rank perk (rank-up card, logbook) for the Training Captain (new insignia: instructor laurels) rank. Keep any Garage item name in English, exactly: none.
  ///
  /// In en, this message translates to:
  /// **'Instructor laurels'**
  String get rankPerkTrainingCaptain;

  /// Rank perk (rank-up card, logbook) for the Chief Pilot (top rank) rank. Keep any Garage item name in English, exactly: "Aurora" (a plume).
  ///
  /// In en, this message translates to:
  /// **'+20% currency · Aurora plume'**
  String get rankPerkChiefPilot;

  /// How to earn the "Dispatch Ace" livery (never sold): finish in the top 10 of a Daily dispatch leaderboard. No final full stop (it is used inside garageEarnOnlyLocked).
  ///
  /// In en, this message translates to:
  /// **'Finish top 10 on a Daily dispatch board'**
  String get looksEarnHowDispatchAce;

  /// Garage SnackBar when an earned-only item is tapped. {item} is its English name, {how} how to earn it (looksEarnHow…).
  ///
  /// In en, this message translates to:
  /// **'{item} can\'t be bought: {how} to earn it.'**
  String garageEarnOnlyLocked(String item, String how);

  /// Share text: the run's result. {time} is formatted (e.g. 0:42.3), {fuel} the fuel left in percent.
  ///
  /// In en, this message translates to:
  /// **'{time} · {fuel}% fuel left'**
  String shareResult(String time, int fuel);

  /// Share text after a daily dispatch. {tier} is the dispatch tier (English, e.g. Line), {result} is shareResult (maybe with stars), {extra} is empty or " BADGE." (leading space), {url} the website. "Narrow Haul" is the game's name.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Narrow Haul dispatch ({tier} pilots): delivered in {result}.{extra} Can you beat it? {url}'**
  String shareDailyText(String tier, String result, String extra, String url);

  /// Share text after a career mission without a named cargo. {mission} and {world} are English names; {result}, {extra}, {url} as in shareDailyText.
  ///
  /// In en, this message translates to:
  /// **'Delivered through \"{mission}\" ({world}) in Narrow Haul: {result}.{extra} {url}'**
  String shareDelivered(
    String mission,
    String world,
    String result,
    String extra,
    String url,
  );

  /// Share text after a career mission. {cargo} is the story cargo in English, lower case (e.g. "water filters"); the rest as in shareDelivered.
  ///
  /// In en, this message translates to:
  /// **'Hauled {cargo} through \"{mission}\" ({world}) in Narrow Haul: {result}.{extra} {url}'**
  String shareHauled(
    String cargo,
    String mission,
    String world,
    String result,
    String extra,
    String url,
  );

  /// Share card header after a daily (drawn in capitals). {tier} is the dispatch tier (English). Daily dispatch as in hudDailyDispatch.
  ///
  /// In en, this message translates to:
  /// **'Daily dispatch · {tier} pilots'**
  String shareCardDailyHeader(String tier);

  /// Share card stat label: flight time. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get shareCardTime;

  /// Share card stat label: fuel left in the tank. All caps, short.
  ///
  /// In en, this message translates to:
  /// **'FUEL LEFT'**
  String get shareCardFuelLeft;

  /// Share card tagline under a daily's result: a dare to friends.
  ///
  /// In en, this message translates to:
  /// **'Can you beat it?'**
  String get shareCardTagline;

  /// Share card map label where the flight started. All caps, very short.
  ///
  /// In en, this message translates to:
  /// **'START'**
  String get shareCardStart;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'ja',
    'ko',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
