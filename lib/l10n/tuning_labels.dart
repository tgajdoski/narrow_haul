import 'package:narrow_haul/game/ship/flight_tuning.dart';
import 'package:narrow_haul/game/ship/tilt_steer.dart';
import 'package:narrow_haul/l10n/app_localizations.dart';

// Names and blurbs of the steering, tilt and camera presets in the app's
// language (the enums in `flight_tuning.dart` / `tilt_steer.dart` keep their
// English `label` / `blurb` for tools and tests). Used by Settings and by
// TOWER's camera tip.

String steerLabel(AppLocalizations l, SteerMode m) => switch (m) {
  SteerMode.classic => l.settingsSteerClassic,
  SteerMode.twoSpeed => l.settingsSteerTwoSpeed,
  SteerMode.smooth => l.settingsSteerSmooth,
  SteerMode.agile => l.settingsSteerAgile,
  SteerMode.pointer => l.settingsSteerPoint,
};

String steerBlurb(AppLocalizations l, SteerMode m) => switch (m) {
  SteerMode.classic => l.settingsSteerClassicBlurb,
  SteerMode.twoSpeed => l.settingsSteerTwoSpeedBlurb,
  SteerMode.smooth => l.settingsSteerSmoothBlurb,
  SteerMode.agile => l.settingsSteerAgileBlurb,
  SteerMode.pointer => l.settingsSteerPointBlurb,
};

String tiltModeLabel(AppLocalizations l, TiltMode m) => switch (m) {
  TiltMode.heading => l.settingsTiltAngle,
  TiltMode.rate => l.settingsTiltSpeed,
};

String tiltModeBlurb(AppLocalizations l, TiltMode m) => switch (m) {
  TiltMode.heading => l.settingsTiltAngleBlurb,
  TiltMode.rate => l.settingsTiltSpeedBlurb,
};

String tiltSensitivityLabel(AppLocalizations l, TiltSensitivity m) =>
    switch (m) {
      TiltSensitivity.low => l.settingsTiltLow,
      TiltSensitivity.normal => l.settingsTiltNormal,
      TiltSensitivity.high => l.settingsTiltHigh,
    };

String tiltSensitivityBlurb(AppLocalizations l, TiltSensitivity m) =>
    switch (m) {
      TiltSensitivity.low => l.settingsTiltLowBlurb,
      TiltSensitivity.normal => l.settingsTiltNormalBlurb,
      TiltSensitivity.high => l.settingsTiltHighBlurb,
    };

String cameraLabel(AppLocalizations l, CameraMode m) => switch (m) {
  CameraMode.dynamicZoom => l.settingsCameraDynamic,
  CameraMode.lookAhead => l.settingsCameraLookAhead,
  CameraMode.centered => l.settingsCameraCentred,
  CameraMode.wide => l.settingsCameraWide,
  CameraMode.classic => l.settingsCameraClassic,
};

String cameraBlurb(AppLocalizations l, CameraMode m) => switch (m) {
  CameraMode.dynamicZoom => l.settingsCameraDynamicBlurb,
  CameraMode.lookAhead => l.settingsCameraLookAheadBlurb,
  CameraMode.centered => l.settingsCameraCentredBlurb,
  CameraMode.wide => l.settingsCameraWideBlurb,
  CameraMode.classic => l.settingsCameraClassicBlurb,
};
