import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/audio_service.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/games_service.dart';
import 'package:narrow_haul/game/services/garage_notices.dart';
import 'package:narrow_haul/game/services/haptics.dart';
import 'package:narrow_haul/game/services/monetization_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/services/rank_service.dart';
import 'package:narrow_haul/game/services/review_ask.dart';
import 'package:narrow_haul/ui/career_widgets.dart';
import 'package:narrow_haul/ui/rewarded_button.dart';
import 'package:narrow_haul/ui/share_card.dart';
import 'package:narrow_haul/ui/share_run.dart';
import 'package:narrow_haul/ui/space_ui.dart';
import 'package:narrow_haul/ui/store_feedback.dart';
import 'package:narrow_haul/game/story/l10n/story_text.dart';
import 'package:narrow_haul/game/story/story.dart';
import 'package:narrow_haul/l10n/l10n.dart';

/// "New in the Garage: Tow Chain (80 💰)" when this payout made something
/// affordable (gear first).
String? _garageNote(RunReward? reward, AppLocalizations s) {
  if (reward == null || reward.currency <= 0) return null;
  final snap = GarageNotices.current();
  final items = newlyAffordable(
    CosmeticsService.all,
    before: reward.coinsBefore,
    after: reward.coinsBefore + reward.currency,
    owned: snap.owned,
    rankIndex: snap.rankIndex,
  );
  if (items.isEmpty) return null;
  final first = items.first;
  return s.resultGarageNote(first.name, first.cost, items.length - 1);
}

/// 'levelComplete' overlay: stars, flight stats, coins and the XP breakdown,
/// laid out side by side so it fits a landscape phone.
class LevelCompleteOverlay extends StatefulWidget {
  const LevelCompleteOverlay({super.key, required this.game});
  final NarrowHaulGame game;

  @override
  State<LevelCompleteOverlay> createState() => _LevelCompleteOverlayState();
}

class _LevelCompleteOverlayState extends State<LevelCompleteOverlay>
    with TickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  /// The coin chip counting up (from [_coinFrom] to the payout).
  late final AnimationController _coins = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  );
  int _coinFrom = 0;
  int _coinShown = -1;
  int _lastTickMs = 0;

  /// Result-screen beats on [_anim]'s 0–1 timeline: each earned star pops
  /// at [starAt], the jingle follows the last one, then coins and the best
  /// badge.
  static double starAt(int i) => 0.05 + i * 0.1;
  static double flourishAt(int stars) => starAt(stars.clamp(1, 3) - 1) + 0.12;
  static const double coinsAt = 0.42;
  static const double badgeAt = 0.5;
  double _lastT = 0;

  /// True while leaving (an interstitial may be showing) — blocks double taps.
  bool _leaving = false;
  late final bool _showFullGameOffer = _shouldOfferFullGame();

  /// Soft Full Game offer: once the tutorial world is done (or after the
  /// first interstitial), at most every 3 days, never to Full Game owners.
  bool _shouldOfferFullGame() {
    final p = ProgressService.instance;
    final m = MonetizationService.instance;
    if (p.hasFullGame || !m.canBuy(ProductIds.fullGame)) {
      return false;
    }
    final tutorialDone = LevelRegistry.trainingComplete;
    if (!tutorialDone && p.lastInterstitialMs == 0) return false;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - p.removeAdsOfferMs < const Duration(days: 3).inMilliseconds) {
      return false;
    }
    p.setRemoveAdsOfferMs(now);
    Analytics.offerShown('result_soft_offer');
    return true;
  }

  Future<void> _leave(Future<void> Function() then) async {
    if (_leaving) return;
    setState(() => _leaving = true);
    await widget.game.leaveResults(then);
  }

  void _onBeat() {
    final t = _anim.value;
    final prev = _lastT;
    _lastT = t;
    bool crossed(double at) => prev < at && t >= at;
    final stars = widget.game.lastLevelStars;
    for (var i = 0; i < stars && i < 3; i++) {
      if (crossed(starAt(i))) {
        AudioService.playStarPop(i);
        Haptics.light();
      }
    }
    if (stars > 0 && crossed(flourishAt(stars))) {
      AudioService.playStar(volume: stars >= 2 ? 0.8 : 0.45);
    }
    final reward = widget.game.lastRunReward;
    if (crossed(coinsAt) && (reward?.currency ?? 0) > 0) {
      unawaited(_coins.forward(from: 0));
    }
    if (crossed(badgeAt) && _badge(reward, kEnglishStrings) != null) {
      AudioService.playAchievement();
      Haptics.medium();
    }
  }

  void _onCoinTick() {
    final shown = _coinValue;
    if (shown == _coinShown) return;
    _coinShown = shown;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - _lastTickMs >= 45 || _coins.isCompleted) {
      _lastTickMs = now;
      AudioService.playCoinTick();
    }
  }

  int get _coinValue {
    final to = widget.game.lastRunReward?.currency ?? 0;
    final k = Curves.easeOut.transform(_coins.value);
    return (_coinFrom + (to - _coinFrom) * k).round();
  }

  /// One gold line for what this run beat: FLAWLESS (3★, no scrape), a new
  /// best time with the seconds saved, else a new best fuel (the share
  /// text and card use it too, in the UI language).
  String? _badge(RunReward? r, AppLocalizations s) {
    if (r == null) return null;
    final prev = r.previousBestTime;
    final saved = prev == null ? 0.0 : prev - widget.game.lastLevelTimeSeconds;
    final parts = <String>[
      if (r.newFlawless) s.resultBadgeFlawless,
      if (r.personalBest && prev != null)
        s.resultBadgeNewBest(saved.toStringAsFixed(1)),
      if (!r.personalBest && r.newBestFuel) s.resultBadgeBestFuel,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  @override
  void initState() {
    super.initState();
    _anim.addListener(_onBeat);
    _coins.addListener(_onCoinTick);
    _anim.forward().whenComplete(() {
      if (!mounted || widget.game.showStoryOutroIfDue()) return;
      final reward = widget.game.lastRunReward;
      final rankedUp = reward != null && reward.rankedUp;
      if (rankedUp) widget.game.showRankUp();
      // A 3★ with nothing else on screen is the moment to ask for a rating.
      unawaited(
        ReviewAsk.maybeAsk(
          stars: widget.game.lastLevelStars,
          otherCardShowing: rankedUp || widget.game.demoMode,
          levelId: widget.game.currentLevelDef.saveId,
        ),
      );
    });
  }

  @override
  void dispose() {
    _anim.dispose();
    _coins.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    final s = context.l10n;
    final stars = game.lastLevelStars;
    final isChallengeMode = game.isChallengeMode;
    final reward = game.lastRunReward;

    final header = Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              MarqueeText(
                isChallengeMode
                    ? s.resultChallengeComplete
                    : s.resultMissionComplete,
                style: hudLabel(20, color: SpaceColors.green, spacing: 3)
                    .copyWith(
                      shadows: const [
                        Shadow(color: Color(0x884ADE80), blurRadius: 14),
                      ],
                    ),
              ),
              const SizedBox(height: 3),
              Text(
                isChallengeMode
                    ? game.activeChallengeConfig?.descIn(s) ?? ''
                    : _debrief(s) ??
                          s.resultDelivered(game.currentLevelDef.name),
                // The story's debrief gets a second line where there's room.
                maxLines: MediaQuery.sizeOf(context).height < 400 ? 1 : 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white54, fontSize: 12.5),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _stars(stars),
            // What this run beat, popping in under the stars.
            if (_badge(reward, s) case final badge?)
              AnimatedBuilder(
                animation: _anim,
                builder: (context, child) {
                  final t = ((_anim.value - badgeAt) / 0.18).clamp(0.0, 1.0);
                  return Opacity(
                    opacity: t > 0 ? 1 : 0,
                    child: Transform.scale(
                      scale: t > 0 ? Curves.elasticOut.transform(t) : 1,
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 1, right: 4),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      badge,
                      style: hudLabel(10, color: SpaceColors.gold, spacing: 1.5)
                          .copyWith(
                            shadows: const [
                              Shadow(color: Color(0x88FFD166), blurRadius: 10),
                            ],
                          ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
    return _buildBody(context, header);
  }

  Widget _stars(int stars) {
    // Stars pop in one after another (earned ones only).
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (i) {
          final start = starAt(i);
          final t = ((_anim.value - start) / 0.18).clamp(0.0, 1.0);
          final scale = i < stars ? Curves.elasticOut.transform(t) : 1.0;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const StarIcon(filled: false, size: 30),
                if (i < stars)
                  Transform.scale(
                    scale: scale,
                    child: const StarIcon(filled: true, size: 30),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBody(BuildContext context, Widget header) {
    final game = widget.game;
    final stars = game.lastLevelStars;
    final time = game.lastLevelTimeSeconds;
    final isLastLevel = game.levelIndex >= LevelRegistry.totalLevels - 1;
    final isChallengeMode = game.isChallengeMode;
    final reward = game.lastRunReward;
    final s = context.l10n;

    // Each note with whether it's a gold (actionable) line.
    final notes = <(String, bool)>[
      if (_missedStarHint(game, stars, time, s) case final hint?) (hint, true),
      if (game.continuedThisRun) (s.resultNoteContinued, false),
      if (game.carriedWeaponUsedThisRun) (s.resultNoteCarriedWeapons, false),
      for (final id in CosmeticsService.activeTrials)
        if (CosmeticsService.byId(id) case final item?
            when !CosmeticsService.isUnlocked(item))
          (s.resultNoteTrial(item.name, item.cost), true),
      if (_garageNote(reward, s) case final note?) (note, true),
    ];

    final result = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            HoloChip(icon: Icons.timer_outlined, label: formatFlightTime(time)),
            HoloChip(
              icon: Icons.local_gas_station_outlined,
              label: s.resultFuelChip(
                (game.lastLevelFuelFraction * 100).round(),
              ),
            ),
            for (final a in reward?.newAchievements ?? const [])
              HoloChip(
                leading: Text(a.icon, style: const TextStyle(fontSize: 12)),
                label: a.title,
                color: SpaceColors.gold,
              ),
            if (reward != null && reward.currency > 0)
              AnimatedBuilder(
                animation: _coins,
                builder: (context, _) => HoloChip(
                  leading: const Text('💰', style: TextStyle(fontSize: 12)),
                  // Counts up from 0 (last in the row, so growing never
                  // pushes the other chips about).
                  label: '+$_coinValue',
                  color: SpaceColors.green,
                  highlight: true,
                ),
              ),
          ],
        ),
        for (final (n, gold) in notes) ...[
          const SizedBox(height: 6),
          Text(
            n,
            style: TextStyle(
              color: gold ? const Color(0xCCFFD166) : Colors.white38,
              fontSize: 12,
            ),
          ),
        ],
        if (isChallengeMode &&
            GamesService.dailyBoardAvailable(
              NarrowHaulGame.dispatchTier(),
            )) ...[
          const SizedBox(height: 8),
          HoloButton(
            key: const ValueKey('daily-board'),
            label: s.resultDailyBoard(NarrowHaulGame.dispatchTier().title),
            icon: Icons.leaderboard_rounded,
            variant: HoloVariant.ghost,
            height: 34,
            fontSize: 10.5,
            onPressed: () => GamesService.showDailyLeaderboard(
              NarrowHaulGame.dispatchTier(),
            ),
          ),
        ],
        if (game.canDoubleCurrency) ...[
          const SizedBox(height: 10),
          RewardedButton(
            label: s.resultDoubleCoins,
            note: s.resultWatchAd,
            icon: Icons.ondemand_video_rounded,
            placement: AdPlacement.doubleCoins,
            onReward: () async {
              final before = game.lastRunReward?.currency ?? 0;
              await game.doubleRunCurrency();
              if (!mounted) return;
              setState(() => _coinFrom = before);
              unawaited(_coins.forward(from: 0));
            },
          ),
        ],
        if (_showFullGameOffer) ...[
          const SizedBox(height: 8),
          HoloButton(
            label: s.resultFullGameOffer(
              MonetizationService.instance.priceOf(ProductIds.fullGame),
            ),
            icon: Icons.all_inclusive_rounded,
            variant: HoloVariant.ghost,
            height: 34,
            fontSize: 10.5,
            onPressed: () async {
              await buyWithFeedback(context, ProductIds.fullGame);
              if (mounted) setState(() {});
            },
          ),
        ],
      ],
    );

    final buttons = Row(
      children: [
        Expanded(
          child: HoloButton(
            label: s.commonHangar,
            icon: Icons.home_rounded,
            sound: UiSound.back,
            onPressed: _leaving
                ? null
                : () => _leave(() async => game.backToMenu()),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Builder(
            builder: (context) => HoloButton(
              key: const ValueKey('share-run'),
              label: s.resultShare,
              icon: Icons.ios_share_rounded,
              onPressed: () => shareRun(
                context,
                _shareText(),
                levelId: game.currentLevelDef.saveId,
                daily: isChallengeMode,
                card: _shareCard(),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: HoloButton.primary(
            label: isChallengeMode
                ? s.resultDone
                : isLastLevel
                ? s.resultReplay
                : s.resultNextMission,
            icon: isChallengeMode
                ? Icons.check_rounded
                : isLastLevel
                ? Icons.replay_rounded
                : Icons.arrow_forward_rounded,
            sound: UiSound.launch,
            height: 46,
            onPressed: _leaving ? null : () => _leave(game.nextLevel),
          ),
        ),
      ],
    );

    return HoloDialog(
      accent: SpaceColors.green,
      maxWidth: reward == null ? 480 : 720,
      sound: false,
      footer: buttons,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          const SizedBox(height: 10),
          const Divider(color: Color(0x224ADE80), height: 1),
          const SizedBox(height: 10),
          if (reward == null)
            result
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: result),
                const SizedBox(width: 20),
                Expanded(
                  child: XpSummary(reward: reward, anim: _anim),
                ),
              ],
            ),
        ],
      ),
    );
  }

  /// The mission's story debrief in [s]' language, if it has one.
  String? _debrief(AppLocalizations s) {
    final id = widget.game.currentLevelDef.saveId;
    final story = storyFor(id);
    return story == null ? null : storyDebrief(id, story, lang: s.localeName);
  }

  String _shareText() {
    final game = widget.game;
    final def = game.currentLevelDef;
    return shareRunText(
      mission: def.name,
      world: LevelRegistry.worldOf(game.levelIndex).$1.name,
      stars: game.lastLevelStars,
      time: formatFlightTime(game.lastLevelTimeSeconds),
      fuelPct: (game.lastLevelFuelFraction * 100).round(),
      cargo: game.isChallengeMode
          ? null
          : switch (storyFor(def.saveId)) {
              final story? => storyCargo(
                def.saveId,
                story,
                lang: context.l10n.localeName,
              ),
              null => null,
            },
      badge: _badge(game.lastRunReward, context.l10n),
      dailyTier: game.isChallengeMode
          ? NarrowHaulGame.dispatchTier().title
          : null,
      strings: context.l10n,
    );
  }

  /// The share card for this run (null outside a level).
  Future<Uint8List> Function()? _shareCard() {
    final game = widget.game;
    final level = game.currentLevel;
    if (level == null) return null;
    final def = game.currentLevelDef;
    final strings = context.l10n;
    final info = ShareCardInfo(
      mission: def.name,
      world: LevelRegistry.worldOf(game.levelIndex).$1.name,
      stars: game.lastLevelStars,
      time: formatFlightTime(game.lastLevelTimeSeconds),
      fuelPct: (game.lastLevelFuelFraction * 100).round(),
      badge: _badge(game.lastRunReward, strings),
      dailyTier: game.isChallengeMode
          ? NarrowHaulGame.dispatchTier().title
          : null,
      shipSprite: game.ship?.spec.sprite ?? 'ship.png',
    );
    final scene = ShareCardScene.fromLevel(level, route: game.lastFlightRoute);
    return () async => renderShareCard(
      info,
      scene,
      ship: await loadShareShip(info.shipSprite),
      strings: strings,
    );
  }

  /// What the next star would have taken — the actionable "why".
  String? _missedStarHint(
    NarrowHaulGame game,
    int stars,
    double time,
    AppLocalizations s,
  ) {
    if (stars >= 3) return null;
    final spec = game.currentLevelDef.stars;
    final fuelPct = (game.lastLevelFuelFraction * 100).round();
    if (stars == 2) {
      if (game.lastLevelFuelFraction < spec.star3Fuel) {
        return s.resultMissed3StarFuel((spec.star3Fuel * 100).round(), fuelPct);
      }
      // Fuel and time were enough: a cap (continue, guide, carried weapons)
      // took the third star, and its own note says so.
      if (time <= spec.star3Time) return null;
      return s.resultMissed3StarTime(spec.star3Time.round());
    }
    return s.resultMissed2StarFuel((spec.star2Fuel * 100).round(), fuelPct);
  }
}

/// XP lines ticking in one by one, then the career gauge filling (and
/// rolling over on rank-up). Long breakdowns fold their tail into one line.
class XpSummary extends StatelessWidget {
  const XpSummary({super.key, required this.reward, required this.anim});
  final RunReward reward;
  final Animation<double> anim;

  static const _maxLines = 5;

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;
    final lines = foldXpLines(reward.xp.lines, strings: s);
    return AnimatedBuilder(
      animation: anim,
      builder: (context, _) {
        final t = anim.value;
        // First 45%: reveal lines. Remainder: fill the gauge.
        final shown = (t / 0.45 * lines.length).ceil().clamp(0, lines.length);
        final barT = Curves.easeOut.transform(
          ((t - 0.45) / 0.55).clamp(0.0, 1.0),
        );
        final xpNow =
            reward.xpBefore +
            ((reward.xpAfter - reward.xpBefore) * barT).round();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(child: PanelTitle(s.rewardPilotXp)),
                Text(
                  s.rewardXpTotal(reward.xp.total),
                  style: hudLabel(13, color: SpaceColors.cyan),
                ),
              ],
            ),
            const SizedBox(height: 6),
            for (int i = 0; i < lines.length; i++)
              AnimatedOpacity(
                opacity: i < shown ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 1.5),
                  child: Row(
                    children: [
                      Expanded(
                        child: MarqueeText(
                          lines[i].label,
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Text(
                        '+${lines[i].xp}',
                        style: const TextStyle(
                          color: SpaceColors.cyan,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            CareerProgress(xp: xpNow, badgeSize: 32),
          ],
        );
      },
    );
  }

  /// Folds the per-achievement lines into one "Achievements ×N" line (the
  /// chips below name each of them), then folds anything past [_maxLines]
  /// into a single "+N more" line.
  @visibleForTesting
  static List<XpLine> foldXpLines(
    List<XpLine> lines, {
    AppLocalizations? strings,
  }) {
    final s = strings ?? kEnglishStrings;
    // The lines were labelled with `xpAchievement` in the language of the
    // delivery; match that prefix (and English, in case the language changed
    // since), never a hardcoded English one.
    final prefixes = {s.xpAchievement(''), kEnglishStrings.xpAchievement('')};
    bool isAchievement(XpLine l) => prefixes.any(l.label.startsWith);
    final achievements = lines.where(isAchievement);
    var out = lines;
    if (achievements.length >= 2) {
      final total = achievements.fold<int>(0, (sum, l) => sum + l.xp);
      out = <XpLine>[];
      var added = false;
      for (final l in lines) {
        if (!isAchievement(l)) {
          out.add(l);
        } else if (!added) {
          out.add(
            XpLine(s.rewardAchievementsFolded(achievements.length), total),
          );
          added = true;
        }
      }
    }
    if (out.length <= _maxLines) return out;
    final rest = out.sublist(_maxLines - 1);
    return [
      ...out.take(_maxLines - 1),
      XpLine(
        s.rewardMoreBonuses(rest.length),
        rest.fold<int>(0, (sum, l) => sum + l.xp),
      ),
    ];
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Crash
// ─────────────────────────────────────────────────────────────────────────────
