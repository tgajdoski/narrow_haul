import 'dart:async';

import 'package:flutter/material.dart';
import 'package:narrow_haul/game/services/achievement_service.dart';
import 'package:narrow_haul/game/services/audio_service.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/game/services/dispatch_ace.dart';
import 'package:narrow_haul/ui/space_ui.dart';

/// Slides a banner in from the top when an achievement is announced
/// mid-flight, or the Dispatch Ace livery is won (any screen).
class AchievementToastHost extends StatefulWidget {
  const AchievementToastHost({super.key});

  @override
  State<AchievementToastHost> createState() => _AchievementToastHostState();
}

/// What the banner says.
typedef _Toast = ({String icon, String kicker, String line});

class _AchievementToastHostState extends State<AchievementToastHost> {
  _Toast? _shown;
  bool _visible = false;
  int _token = 0;

  @override
  void initState() {
    super.initState();
    AchievementService.announced.addListener(_onAnnounced);
    DispatchAce.awarded.addListener(_onAce);
  }

  @override
  void dispose() {
    AchievementService.announced.removeListener(_onAnnounced);
    DispatchAce.awarded.removeListener(_onAce);
    super.dispose();
  }

  void _onAnnounced() {
    final a = AchievementService.announced.value;
    if (a == null) return;
    final t = context.l10n;
    _show((
      icon: a.icon,
      kicker: t.miscAchievementUnlocked,
      line: t.miscAchievementToastLine(a.title, 100),
    ));
  }

  void _onAce() {
    final a = DispatchAce.awarded.value;
    if (a == null) return;
    _show((
      icon: '🏅',
      kicker: context.l10n.toastAceKicker,
      line: context.l10n.toastAceLine(a.rank, a.tier.title),
    ));
  }

  void _show(_Toast t) {
    final token = ++_token;
    AudioService.playAchievement();
    setState(() {
      _shown = t;
      _visible = true;
    });
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted && token == _token) setState(() => _visible = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final a = _shown;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: IgnorePointer(
        child: SafeArea(
          child: AnimatedSlide(
            offset: _visible ? Offset.zero : const Offset(0, -1.5),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutBack,
            child: Center(
              child: a == null
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: HoloPanel(
                        accent: SpaceColors.gold,
                        cut: 12,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(a.icon, style: const TextStyle(fontSize: 20)),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  a.kicker,
                                  style: const TextStyle(
                                    color: Color(0xFFFFD166),
                                    fontSize: 9,
                                    letterSpacing: 2,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  a.line,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
