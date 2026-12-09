import 'package:flutter/material.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/audio_service.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/ui/space_ui.dart';

const _guideColor = SpaceColors.cyan;

/// Game-over help for a stuck pilot: "Show route" and "Watch a demo flight".
/// Nothing at all unless [NarrowHaulGame.canShowRoute].
class RouteHelpButtons extends StatelessWidget {
  const RouteHelpButtons({super.key, required this.game});

  final NarrowHaulGame game;

  @override
  Widget build(BuildContext context) {
    if (!game.canShowRoute) return const SizedBox.shrink();
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (!game.routeGuideOn) ...[
              Expanded(
                child: HoloButton(
                  label: l.routeShowRoute,
                  icon: Icons.route_rounded,
                  height: 40,
                  fontSize: 11.5,
                  onPressed: game.showRoute,
                ),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: HoloButton(
                label: l.routeWatchDemo,
                icon: Icons.smart_display_outlined,
                height: 40,
                fontSize: 11.5,
                onPressed: game.startDemoFlight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l.routeGuidedCap,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white38, fontSize: 11),
        ),
      ],
    );
  }
}

/// 'demo' overlay: a badge over the replay and a way back to the controls.
class DemoFlightOverlay extends StatelessWidget {
  const DemoFlightOverlay({super.key, required this.game});

  final NarrowHaulGame game;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: HoloChip(
                icon: Icons.smart_display_outlined,
                label: l.routeDemoFlight,
                color: _guideColor,
                highlight: true,
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: ValueListenableBuilder<bool>(
                valueListenable: game.demoFinished,
                builder: (context, done, _) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    HoloButton(
                      label: l.commonHangar,
                      icon: Icons.home_rounded,
                      sound: UiSound.back,
                      expand: false,
                      onPressed: game.backToMenu,
                    ),
                    const SizedBox(width: 12),
                    HoloButton.primary(
                      label: done ? l.routeFlyItYourself : l.routeTakeControls,
                      icon: Icons.flight_takeoff_rounded,
                      accent: done ? SpaceColors.coral : _guideColor,
                      sound: UiSound.launch,
                      height: 46,
                      fontSize: 14,
                      expand: false,
                      onPressed: game.takeControlsFromDemo,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pause-menu switch for a level whose route was unlocked.
class RouteGuideToggle extends StatefulWidget {
  const RouteGuideToggle({super.key, required this.game});

  final NarrowHaulGame game;

  @override
  State<RouteGuideToggle> createState() => _RouteGuideToggleState();
}

class _RouteGuideToggleState extends State<RouteGuideToggle> {
  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    return HoloToggle(
      icon: Icons.route_rounded,
      title: context.l10n.routeGuide,
      subtitle: context.l10n.routeGuideBlurb,
      value: game.routeGuideOn,
      onChanged: (v) => setState(() => game.setRouteGuide(v)),
    );
  }
}

/// Pause-menu switch for the gold ghost of the pilot's own best flight.
class RaceGhostToggle extends StatefulWidget {
  const RaceGhostToggle({super.key, required this.game});

  final NarrowHaulGame game;

  @override
  State<RaceGhostToggle> createState() => _RaceGhostToggleState();
}

class _RaceGhostToggleState extends State<RaceGhostToggle> {
  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    final best = game.personalBestRoute?.seconds;
    return HoloToggle(
      icon: Icons.flag_rounded,
      title: context.l10n.routeRaceMyBest,
      subtitle: best == null
          ? context.l10n.routeRaceBlurbNone
          : context.l10n.routeRaceBlurb(formatFlightTime(best)),
      value: game.raceGhostOn,
      onChanged: (v) => setState(() => game.setRaceGhost(v)),
    );
  }
}
