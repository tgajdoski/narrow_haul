import 'package:flutter/material.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/fleet_service.dart';
import 'package:narrow_haul/game/services/monetization_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/ship/fleet.dart';
import 'package:narrow_haul/game/ship/ship_spec.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/ui/garage_stats.dart';
import 'package:narrow_haul/ui/ship_showcase.dart';
import 'package:narrow_haul/ui/space_ui.dart';
import 'package:narrow_haul/ui/store_feedback.dart';
import 'package:narrow_haul/l10n/data_labels.dart';

/// A ship's defining trait in [l]'s language (mirrors `shipTrait` in
/// `fleet.dart`, which stays English for tools and tests).
String localizedShipTrait(ShipSpec s, AppLocalizations l) {
  if (s.armed) return l.shipsTraitCannon;
  if (s.hoverAssist) return l.shipsTraitHoverAssist;
  if (s.autoLevel) return l.shipsTraitAutoLevels;
  if (s.ropeLengthMul > 1) return l.shipsTraitLongWinch;
  if (s.hullScale < 1) return l.shipsTraitCompactHull;
  return l.shipsTraitAllRounder;
}

/// Why a ship can't fly a level, in [l]'s language (mirrors
/// [ShipFit.reason]).
String localizedFitReason(ShipFit fit, AppLocalizations l) => switch (fit) {
  ShipFit.ok => '',
  ShipFit.tooBig => l.shipsFitTooBig,
  ShipFit.lowLift => l.shipsFitLowLift,
  ShipFit.lowFuel => l.shipsFitLowFuel,
  ShipFit.needsCannon => l.shipsFitNeedsCannon,
  ShipFit.parOnly => l.shipsFitParOnly,
};

/// Garage → Ships: the whole fleet, what each flies like, and how to get the
/// ones not in the hangar yet (type rating, coins or the store). Owned ships
/// can be set to fly by default wherever they fit.
class ShipHangar extends StatefulWidget {
  const ShipHangar({
    super.key,
    required this.accent,
    required this.onOffer,
    required this.onChanged,
    this.news = const {},
  });

  final Color accent;

  /// Ship ids to flag NEW / AFFORDABLE (news when the tab opened).
  final Set<String> news;

  /// A locked ship was tapped: the Garage shows [ShipOfferDialog].
  final void Function(ShipSpec ship) onOffer;

  /// Coins or the default ship changed (the Garage header refreshes).
  final VoidCallback onChanged;

  @override
  State<ShipHangar> createState() => _ShipHangarState();
}

class _ShipHangarState extends State<ShipHangar> {
  late ShipSpec _shown =
      kShips[FleetService.preferred] ??
      LevelRegistry.shipFor(LevelRegistry.nextLevelIndex());

  Future<void> _setDefault(String? id) async {
    await FleetService.setPreferred(id);
    widget.onChanged();
    if (mounted) setState(() {});
  }

  void _tap(ShipSpec? ship) {
    if (ship != null) setState(() => _shown = ship);
    if (ship == null) {
      _setDefault(null);
    } else if (FleetService.owns(ship.id)) {
      _setDefault(ship.id);
    } else {
      widget.onOffer(ship);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Rebuild when a store purchase lands.
    return ValueListenableBuilder<int>(
      valueListenable: MonetizationService.instance.entitlements,
      builder: (context, _, _) => LayoutBuilder(
        builder: (context, box) {
          final preferred = FleetService.preferred;
          final list = ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            children: [
              _MissionShipRow(
                selected: preferred == null,
                accent: widget.accent,
                onTap: () => _tap(null),
              ),
              for (final s in FleetService.fleet)
                ShipTile(
                  ship: s,
                  accent: widget.accent,
                  isDefault: preferred == s.id,
                  compareTo: kShips[preferred],
                  news: widget.news.contains(s.id),
                  onTap: () => _tap(s),
                ),
            ],
          );
          if (box.maxWidth < 600) return list;
          return Row(
            children: [
              SizedBox(
                width: (box.maxWidth * 0.36).clamp(200.0, 360.0),
                child: _turntable(),
              ),
              Expanded(child: list),
            ],
          );
        },
      ),
    );
  }

  Widget _turntable() {
    final owned = FleetService.owns(_shown.id);
    final trait = localizedShipTrait(_shown, context.l10n);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 0, 6),
      child: Column(
        children: [
          Expanded(
            child: Opacity(
              opacity: owned ? 1 : 0.45,
              child: ShipShowcase(
                key: const ValueKey('ships-turntable'),
                ship: _shown,
                livery: CosmeticsService.getEquippedId(
                  CosmeticsService.catShip,
                ),
                plume: CosmeticsService.getEquippedId(
                  CosmeticsService.catPlume,
                ),
                accent: widget.accent,
              ),
            ),
          ),
          Text(_shown.name.toUpperCase(), style: hudLabel(13, spacing: 2)),
          Text(
            owned ? trait : '🔒 $trait',
            style: TextStyle(
              color: owned ? Colors.white60 : SpaceColors.gold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

/// "Mission ship": no default, each mission flies the ship it's built for.
class _MissionShipRow extends StatelessWidget {
  const _MissionShipRow({
    required this.selected,
    required this.accent,
    required this.onTap,
  });
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: HoloPanel(
          accent: selected ? accent : const Color(0xFF3A5068),
          glow: selected ? 0.6 : 0,
          brackets: selected,
          cut: 12,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: Colors.white70,
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.shipsMissionShip,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      l.shipsMissionShipBlurb,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                HoloChip(
                  icon: Icons.check_rounded,
                  label: l.shipsDefault,
                  color: accent,
                  highlight: true,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The name of the world whose type rating earns [ship].
String _earnedInWorld(ShipSpec ship) {
  final id = kShipEarnedIn[ship.id];
  for (final w in LevelRegistry.worlds) {
    if (w.id == id) return w.name;
  }
  return id ?? '';
}

/// One ship in the Garage: trait, blurb, stat bars and how to get it.
class ShipTile extends StatelessWidget {
  const ShipTile({
    super.key,
    required this.ship,
    required this.accent,
    required this.isDefault,
    required this.onTap,
    this.compareTo,
    this.news = false,
  });
  final ShipSpec ship;

  /// Flag it: NEW once rated, AFFORDABLE while locked.
  final bool news;
  final Color accent;
  final bool isDefault;
  final VoidCallback onTap;

  /// The default ship, for ▲▼ deltas (null: none).
  final ShipSpec? compareTo;

  @override
  Widget build(BuildContext context) {
    final source = FleetService.sourceOf(ship.id);
    final owned = source != ShipSource.locked;
    final coins = ProgressService.instance.getCosmeticCurrency();
    final price = FleetService.coinPrice(ship.id);
    final l = context.l10n;
    final Widget status;
    if (isDefault) {
      status = HoloChip(
        icon: Icons.check_rounded,
        label: l.shipsDefault,
        color: accent,
        highlight: true,
      );
    } else if (owned) {
      status = Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          HoloChip(
            icon: Icons.add_rounded,
            label: l.shipsFly,
            color: SpaceColors.cyan,
          ),
          _small(switch (source) {
            ShipSource.rated => l.shipsTypeRated,
            ShipSource.coins || ShipSource.iap => l.garageOwned,
            _ => l.shipsStock,
          }, Colors.white54),
        ],
      );
    } else {
      status = Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (price != null)
            HoloChip(
              leading: const Text('💰', style: TextStyle(fontSize: 12)),
              label: '$price',
              color: coins >= price ? SpaceColors.green : Colors.white38,
            ),
          _small(l.shipsOrEarn(_earnedInWorld(ship)), Colors.white54),
        ],
      );
    }
    final cmp = compareTo == null || compareTo!.id == ship.id
        ? null
        : compareTo;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: HoloPanel(
          accent: isDefault ? accent : const Color(0xFF3A5068),
          glow: isDefault ? 0.6 : 0,
          brackets: isDefault,
          cut: 12,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Icon(
                owned
                    ? Icons.rocket_launch_rounded
                    : Icons.lock_outline_rounded,
                size: 22,
                color: owned
                    ? Color(ship.tint ?? 0xFFFFFFFF).withValues(alpha: 1)
                    : Colors.white38,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          ship.name,
                          style: TextStyle(
                            color: owned ? Colors.white : Colors.white60,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          localizedShipTrait(ship, l).toUpperCase(),
                          style: hudLabel(9.5, color: SpaceColors.gold),
                        ),
                        if (news && !isDefault)
                          _ribbon(
                            owned
                                ? l.garageRibbonNew
                                : l.garageRibbonAffordable,
                            owned ? SpaceColors.gold : SpaceColors.green,
                          ),
                      ],
                    ),
                    ShipStatsView(ship: ship, compareTo: cmp),
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        l.shipsFliesMissions(
                          FleetService.missionsFor(ship),
                          LevelRegistry.totalLevels,
                        ),
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 10.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              status,
            ],
          ),
        ),
      ),
    );
  }

  static Widget _ribbon(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
    decoration: ShapeDecoration(color: color, shape: ChamferBorder(cut: 4)),
    child: Text(
      text,
      style: const TextStyle(
        color: SpaceColors.bg,
        fontSize: 9,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.8,
      ),
    ),
  );

  static Widget _small(String text, Color color) => Padding(
    padding: const EdgeInsets.only(top: 3),
    child: Text(
      text,
      textAlign: TextAlign.right,
      style: TextStyle(
        color: color,
        fontSize: 10.5,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

/// A ship's blurb and five bars (▲▼ against [compareTo]).
class ShipStatsView extends StatelessWidget {
  const ShipStatsView({super.key, required this.ship, this.compareTo});
  final ShipSpec ship;
  final ShipSpec? compareTo;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final st = ShipStats.of(ship);
    final cmp = compareTo == null ? null : ShipStats.of(compareTo!);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            shipBlurb(l, ship),
            style: const TextStyle(color: Colors.white60, fontSize: 11),
          ),
          const SizedBox(height: 5),
          Wrap(
            spacing: 12,
            runSpacing: 4,
            children: [
              StatBar(label: l.statsLift, value: st.lift, was: cmp?.lift),
              StatBar(label: l.statsTurn, value: st.turn, was: cmp?.turn),
              StatBar(label: l.statsRange, value: st.range, was: cmp?.range),
              StatBar(label: l.statsSteady, value: st.steady, was: cmp?.steady),
              StatBar(
                label: l.statsSmall,
                value: st.compact,
                was: cmp?.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// How to get a ship that isn't in the hangar: its type rating (free), coins,
/// or the Fleet Pass (every ship). The Fleet Pass row shows only when the
/// store has it (offline: coins and the rating only).
class ShipOfferDialog extends StatelessWidget {
  const ShipOfferDialog({
    super.key,
    required this.ship,
    required this.accent,
    required this.onDone,
  });
  final ShipSpec ship;
  final Color accent;

  /// Closed; [bought] when the ship is now owned.
  final void Function(bool bought) onDone;

  @override
  Widget build(BuildContext context) {
    final m = MonetizationService.instance;
    final coins = ProgressService.instance.getCosmeticCurrency();
    final price = FleetService.coinPrice(ship.id);
    final canCoins = price != null && coins >= price;
    final l = context.l10n;
    Future<void> store(String id) async {
      final ok = await buyWithFeedback(context, id);
      onDone(ok && FleetService.owns(ship.id));
    }

    return HoloDialog(
      accent: accent,
      maxWidth: 460,
      title: l.shipsGetTitle(ship.name),
      footer: HoloButton(
        label: l.shipsNotNow,
        variant: HoloVariant.ghost,
        height: 40,
        onPressed: () => onDone(false),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShipStatsView(ship: ship),
          const SizedBox(height: 8),
          Text(
            l.shipsFreeRating(_earnedInWorld(ship)),
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 10),
          if (price != null)
            HoloButton.primary(
              label: canCoins
                  ? l.garageBuyPrice(price)
                  : l.shipsNeedMore(price - coins),
              height: 40,
              onPressed: canCoins
                  ? () async {
                      final ok = await FleetService.buyWithCoins(ship.id);
                      onDone(ok);
                    }
                  : null,
            ),
          if (m.canBuy(ProductIds.fleetPass) || kFleetPreview) ...[
            const SizedBox(height: 8),
            HoloButton(
              label: l.shipsFleetPass(m.priceOf(ProductIds.fleetPass)),
              accent: SpaceColors.gold,
              height: 40,
              onPressed: () => store(ProductIds.fleetPass),
            ),
          ],
        ],
      ),
    );
  }
}
