import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/fleet_service.dart';
import 'package:narrow_haul/game/services/games_service.dart';
import 'package:narrow_haul/game/services/monetization_service.dart';
import 'package:narrow_haul/game/services/motion_input.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/services/reminder_service.dart';
import 'package:narrow_haul/game/ship/flight_tuning.dart';
import 'package:narrow_haul/game/ship/tilt_steer.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/l10n/tuning_labels.dart';
import 'package:narrow_haul/ui/feedback_mail.dart';
import 'package:narrow_haul/ui/licenses_screen.dart';
import 'package:narrow_haul/game/services/audio_service.dart';
import 'package:narrow_haul/ui/space_ui.dart';
import 'package:narrow_haul/ui/store_feedback.dart';
import 'package:url_launcher/url_launcher.dart';

part 'settings_sections.dart';

/// Settings ('settings' overlay) — opened from the hangar or the pause menu,
/// and returns to whichever opened it. Switches on the left, purchases and
/// links on the right (the only part that may scroll).
class SettingsOverlay extends StatefulWidget {
  const SettingsOverlay({super.key, required this.game});

  final NarrowHaulGame game;

  @override
  State<SettingsOverlay> createState() => _SettingsOverlayState();
}

class _SettingsOverlayState extends State<SettingsOverlay> {
  ProgressService get _p => ProgressService.instance;

  Future<void> _set(Future<void> Function(bool) setter, bool v) async {
    await setter(v);
    widget.game.applySettings();
    if (mounted) setState(() {});
  }

  Future<void> _setReminders(bool v) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final blocked = context.l10n.settingsRemindersBlocked;
    if (!v) {
      await ReminderService.disable();
    } else if (!await ReminderService.enable(where: 'settings')) {
      messenger
        ?..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(blocked), behavior: SnackBarBehavior.floating),
        );
    }
    if (mounted) setState(() {});
  }

  /// `offer_shown` once per Settings visit, when a buy row is on screen.
  bool _offerLogged = false;
  void _offerShown() {
    if (_offerLogged) return;
    _offerLogged = true;
    Analytics.offerShown('settings_buy');
  }

  void _back() {
    widget.game.closeSettings();
  }

  /// Language row: System, then each language in its own name.
  Widget _languageRow(BuildContext context) {
    final l = context.l10n;
    return _PresetRow<String?>(
      icon: Icons.translate_rounded,
      title: l.settingsLanguage,
      values: const [null, ...kAppLanguages],
      value: _p.uiLanguage,
      label: (c) => c == null ? l.settingsLanguageSystem : kLanguageNames[c]!,
      blurb: (c) => c == null
          ? l.settingsLanguageBlurbSystem(
              kLanguageNames[codeForLocale(
                    Localizations.maybeLocaleOf(context) ?? const Locale('en'),
                  )] ??
                  kLanguageNames['en']!,
            )
          : l.settingsLanguageBlurb,
      onChanged: (c) async {
        await _p.setUiLanguage(c);
        appLanguage.value = c;
        if (mounted) setState(() {});
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final toggles = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _languageRow(context),
        HoloToggle(
          icon: Icons.volume_up_rounded,
          title: l.settingsSoundEffects,
          value: _p.soundEnabled,
          onChanged: (v) => _set(_p.setSoundEnabled, v),
        ),
        HoloToggle(
          icon: Icons.music_note_rounded,
          title: l.settingsMusic,
          value: _p.musicEnabled,
          onChanged: (v) => _set(_p.setMusicEnabled, v),
        ),
        HoloToggle(
          icon: Icons.vibration_rounded,
          title: l.settingsVibration,
          subtitle: l.settingsVibrationBlurb,
          value: _p.hapticsEnabled,
          onChanged: (v) => _set(_p.setHapticsEnabled, v),
        ),
        if (ReminderService.supported)
          HoloToggle(
            icon: Icons.notifications_none_rounded,
            title: l.settingsReminders,
            subtitle: l.settingsRemindersBlurb,
            value: _p.remindersEnabled ?? false,
            onChanged: _setReminders,
          ),
        HoloToggle(
          icon: Icons.swap_horiz_rounded,
          title: l.settingsLeftHanded,
          subtitle: l.settingsLeftHandedBlurb,
          value: _p.leftHanded,
          onChanged: (v) => _set(_p.setLeftHanded, v),
        ),
        HoloToggle(
          icon: Icons.map_outlined,
          title: l.settingsMinimap,
          value: _p.minimapEnabled,
          onChanged: (v) => _set(_p.setMinimapEnabled, v),
        ),
        if (MotionInput.available)
          _PresetRow<bool>(
            icon: Icons.screen_rotation_alt_rounded,
            title: l.settingsSteerWith,
            values: const [true, false],
            value: FlightTuning.tilt,
            label: (tilt) => tilt ? l.settingsSteerTilt : l.settingsJoystick,
            blurb: (tilt) =>
                tilt ? l.settingsSteerTiltBlurb : l.settingsSteerJoystickBlurb,
            onChanged: (v) {
              setState(() => FlightTuning.tilt = v);
              _p.setTiltSteer(v);
              widget.game.applySettings();
            },
          ),
        if (!FlightTuning.tilt || !MotionInput.available)
          _PresetRow<SteerMode>(
            icon: Icons.rotate_right_rounded,
            title: l.settingsJoystick,
            values: SteerMode.values,
            value: FlightTuning.steer,
            label: (m) => steerLabel(l, m),
            blurb: (m) => steerBlurb(l, m),
            onChanged: (m) {
              setState(() => FlightTuning.steer = m);
              _p.setSteerMode(m.name);
              widget.game.applySettings();
            },
          ),
        if (FlightTuning.tilt && MotionInput.available) ...[
          _PresetRow<TiltMode>(
            icon: Icons.screen_rotation_rounded,
            title: l.settingsTiltMode,
            values: TiltMode.values,
            value: FlightTuning.tiltMode,
            label: (m) => tiltModeLabel(l, m),
            blurb: (m) => tiltModeBlurb(l, m),
            onChanged: (m) {
              setState(() => FlightTuning.tiltMode = m);
              _p.setTiltMode(m.name);
              widget.game.applySettings();
            },
          ),
          _PresetRow<TiltSensitivity>(
            icon: Icons.tune_rounded,
            title: l.settingsTiltSensitivity,
            values: TiltSensitivity.values,
            value: FlightTuning.tiltSensitivity,
            label: (m) => tiltSensitivityLabel(l, m),
            blurb: (m) => tiltSensitivityBlurb(l, m),
            onChanged: (m) {
              setState(() => FlightTuning.tiltSensitivity = m);
              _p.setTiltSensitivity(m.name);
              widget.game.applySettings();
            },
          ),
        ],
        _PresetRow<CameraMode>(
          icon: Icons.videocam_outlined,
          title: l.settingsCamera,
          values: CameraMode.values,
          value: FlightTuning.camera,
          label: (m) => cameraLabel(l, m),
          blurb: (m) => cameraBlurb(l, m),
          onChanged: (m) {
            setState(() => FlightTuning.camera = m);
            _p.setCameraMode(m.name);
            widget.game.applySettings();
          },
        ),
        HoloListRow(
          icon: Icons.zoom_in_rounded,
          title: l.settingsZoom,
          subtitle: FlightTuning.cameraZoom == 1
              ? l.settingsZoomBlurb
              : l.settingsZoomBlurbReset,
          trailing: '${FlightTuning.cameraZoom.toStringAsFixed(1)}×',
          onTap: FlightTuning.cameraZoom == 1
              ? null
              : () {
                  setState(() => FlightTuning.cameraZoom = 1);
                  _p.setCameraZoom(1);
                },
        ),
      ],
    );

    final panel = SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: PanelEntrance(
              child: HoloPanel(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        HoloBackButton(
                          onPressed: _back,
                          label: widget.game.isPaused
                              ? l.commonPause
                              : l.commonHangar,
                        ),
                        const SizedBox(width: 14),
                        Text(
                          l.settingsTitle,
                          style: hudLabel(
                            18,
                            color: SpaceColors.cyan,
                            spacing: 3.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Flexible(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                PanelTitle(l.settingsCockpit),
                                const SizedBox(height: 4),
                                Flexible(
                                  child: SingleChildScrollView(child: toggles),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 1,
                            margin: const EdgeInsets.symmetric(horizontal: 14),
                            height: 200,
                            color: const Color(0x2200B4D8),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                PanelTitle(l.settingsAccountInfo),
                                const SizedBox(height: 4),
                                Flexible(
                                  child: SingleChildScrollView(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        _PurchasesSection(
                                          onChanged: () => setState(() {}),
                                          onOfferShown: _offerShown,
                                        ),
                                        _AboutSection(game: widget.game),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.game.isPaused) {
      return ColoredBox(color: const Color(0xB3020510), child: panel);
    }
    return Stack(
      children: [
        const Positioned.fill(child: SpaceBackdrop()),
        Positioned.fill(child: panel),
      ],
    );
  }
}

/// Cockpit preset row: tap cycles through [values]; the chip shows the
/// current one, the subtitle says what it does.
class _PresetRow<T> extends StatelessWidget {
  const _PresetRow({
    required this.icon,
    required this.title,
    required this.values,
    required this.value,
    required this.label,
    required this.blurb,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final List<T> values;
  final T value;
  final String Function(T) label;
  final String Function(T) blurb;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.settingsPresetSemantics(title, label(value)),
      child: InkWell(
        onTap: () {
          onChanged(values[(values.indexOf(value) + 1) % values.length]);
          AudioService.playUi(UiSound.select);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 4),
          child: Row(
            children: [
              Icon(icon, size: 20, color: SpaceColors.cyan),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 14)),
                    MarqueeText(
                      blurb(value),
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: HoloChip(label: '${label(value)}  ›', highlight: true),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
