import 'dart:async';

import 'package:flutter/material.dart';
import 'package:narrow_haul/game/level/level_registry.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/audio_service.dart';
import 'package:narrow_haul/game/services/cosmetics_service.dart';
import 'package:narrow_haul/game/services/fleet_service.dart';
import 'package:narrow_haul/game/services/garage_notices.dart';
import 'package:narrow_haul/game/services/rank_service.dart';
import 'package:narrow_haul/game/services/monetization_service.dart';
import 'package:narrow_haul/game/services/progress_service.dart';
import 'package:narrow_haul/game/ship/loadout.dart';
import 'package:narrow_haul/game/ship/ship_spec.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:narrow_haul/ui/armory.dart';
import 'package:narrow_haul/ui/garage_ships.dart';
import 'package:narrow_haul/ui/garage_stats.dart';
import 'package:narrow_haul/ui/ship_showcase.dart';
import 'package:narrow_haul/ui/space_ui.dart';
import 'package:narrow_haul/ui/store_feedback.dart';
import 'package:narrow_haul/game/overlay_ids.dart';
import 'package:narrow_haul/ui/rewarded_button.dart';
import 'package:narrow_haul/l10n/data_labels.dart';

part 'cosmetic_tile.dart';

const _garageAccent = SpaceColors.coral;

/// 'cosmetics' overlay — the Garage: ships, liveries, tow gear, plumes and
/// the Armory, behind a segmented cockpit tab bar.
class GarageOverlay extends StatefulWidget {
  const GarageOverlay({super.key, required this.game, this.initialTab});

  final NarrowHaulGame game;

  /// Tab to open on (null: what's new). [GarageOverlay.shipsTab] opens the
  /// fleet, e.g. from a briefing's "Get it".
  final String? initialTab;

  static const shipsTab = 'ships';

  @override
  State<GarageOverlay> createState() => _GarageOverlayState();
}

class _GarageOverlayState extends State<GarageOverlay> {
  /// The weapons tab (not a cosmetics category).
  static const _armory = 'armory';

  /// The fleet tab (not a cosmetics category either).
  static const _ships = GarageOverlay.shipsTab;

  /// A locked ship waiting on [ShipOfferDialog].
  ShipSpec? _shipOffer;
  late String _selectedCategory;

  /// Items that were news when their tab was opened this visit: they keep
  /// their ribbon until the Garage closes, though they're marked seen.
  final Map<String, GarageMark> _shownMarks = {};

  /// A paid item waiting for "Buy & fit".
  CosmeticItem? _confirm;

  /// The livery / plume last tapped (owned or not), shown on the turntable.
  final Map<String, String> _preview = {};

  /// The ships on the turntable: the next mission's, then every ship the
  /// player is type-rated on. [_shipAt] picks one.
  late final List<ShipSpec> _fleet = garageFleet();
  int _shipAt = 0;

  static const _tabs = [
    (_ships, Icons.flight_rounded),
    (CosmeticsService.catShip, Icons.rocket_rounded),
    (CosmeticsService.catRope, Icons.link_rounded),
    (CosmeticsService.catKit, Icons.tune_rounded),
    (CosmeticsService.catPlume, Icons.local_fire_department_outlined),
    (_armory, Icons.gps_fixed_rounded),
  ];

  static String _tabLabel(String id, AppLocalizations l) => switch (id) {
    _ships => l.garageTabShips,
    CosmeticsService.catShip => l.garageTabLiveries,
    CosmeticsService.catRope => l.garageTabTowGear,
    CosmeticsService.catKit => l.garageTabHandling,
    CosmeticsService.catPlume => l.garageTabPlumes,
    _ => l.garageTabArmory,
  };

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialTab ?? _firstTab(GarageNotices.current());
    _view(_selectedCategory);
  }

  /// Open on what's new; else on gear the player owns but never flew.
  static String _firstTab(GarageSnapshot snap) {
    if (FleetService.fresh.isNotEmpty) return _ships;
    for (final (id, _) in _tabs) {
      if (snap.fresh.any((i) => i.category == id)) return id;
    }
    final unused = snap.unusedGear;
    if (unused.isNotEmpty) return unused.first.category;
    return CosmeticsService.catShip;
  }

  /// Ships with news when the Ships tab opened: ribbons until the Garage
  /// closes, though they're marked seen.
  Set<String> _shipNews = const {};

  void _view(String category) {
    if (category == _ships) {
      _shipNews = {..._shipNews, ...FleetService.fresh};
      unawaited(FleetService.markSeen());
      return;
    }
    if (category == _armory) return;
    final snap = GarageNotices.current();
    final fresh = [
      for (final i in snap.fresh)
        if (i.category == category) i,
    ];
    for (final i in fresh) {
      _shownMarks[i.id] = snap.markFor(i);
    }
    if (fresh.isNotEmpty) unawaited(GarageNotices.markSeen(fresh));
  }

  void _select(String category) {
    setState(() {
      _selectedCategory = category;
      _view(category);
    });
  }

  Future<void> _onItemTap(
    CosmeticItem item,
    bool unlocked,
    bool equipped,
  ) async {
    _showOnTurntable(item);
    if (equipped) return;
    if (unlocked) {
      await CosmeticsService.equip(item);
      if (mounted) setState(() {});
    } else if (item.supporterOnly) {
      final bought = await buyWithFeedback(context, ProductIds.supporterPack);
      if (bought) {
        await CosmeticsService.equip(item);
        if (mounted) setState(() {});
      }
    } else {
      // Coins are spent only after a confirm that shows what they buy.
      setState(() => _confirm = item);
    }
  }

  Future<void> _buy(CosmeticItem item) async {
    setState(() => _confirm = null);
    final success = await CosmeticsService.unlock(item);
    if (success) {
      await CosmeticsService.equip(item);
      if (mounted) setState(() {});
    }
  }

  /// Liveries and plumes go on the turntable when tapped, even before
  /// they're bought.
  void _showOnTurntable(CosmeticItem item) {
    if (!_hasTurntable(item.category)) return;
    setState(() => _preview[item.category] = item.id);
  }

  static bool _hasTurntable(String category) =>
      category == CosmeticsService.catShip ||
      category == CosmeticsService.catPlume;

  /// Why a locked tile can't be had yet, as a SnackBar.
  void _explainLocked(CosmeticItem item, int coins) {
    _showOnTurntable(item);
    final l = context.l10n;
    final String message;
    if (earnHow(l, item) case final how?) {
      message = l.garageEarnOnlyLocked(item.name, how);
    } else if (CosmeticsService.isRankLocked(item)) {
      final xp = (item.requiredRank.minXp - CareerService.xp).clamp(0, 1 << 30);
      message = l.garageRankLocked(item.name, item.requiredRank.title, xp);
    } else {
      message = l.garageNeedCoins(item.cost - coins, item.name);
    }
    ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  /// Sort: stock first, then owned, then for sale by price, then rank items.
  static int _order(CosmeticItem i) {
    if (i.cost == 0 && i.rankRequired == 0 && !i.notForSale) return 0;
    if (CosmeticsService.isUnlocked(i)) return 1;
    if (CosmeticsService.isRankLocked(i)) return 3;
    return 2;
  }

  static String? _caption(String category, AppLocalizations l) =>
      switch (category) {
        _ships => l.garageCaptionShips,
        CosmeticsService.catShip ||
        CosmeticsService.catPlume => l.garageCaptionLooks,
        CosmeticsService.catRope => l.garageCaptionRopes,
        CosmeticsService.catKit => l.garageCaptionKits,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final currency = ProgressService.instance.getCosmeticCurrency();
    final snap = GarageNotices.current();
    final items =
        CosmeticsService.all
            .where((e) => e.category == _selectedCategory)
            .toList()
          ..sort((a, b) {
            final o = _order(a).compareTo(_order(b));
            if (o != 0) return o;
            final r = a.rankRequired.compareTo(b.rankRequired);
            return r != 0 ? r : a.cost.compareTo(b.cost);
          });
    final l = context.l10n;
    final caption = _caption(_selectedCategory, l);
    final confirm = _confirm;

    return Stack(
      children: [
        Positioned.fill(
          child: SpaceScreen(
            title: l.garageTitle,
            accent: _garageAccent,
            onBack: () => widget.game.closeScreen(OverlayIds.cosmetics),
            trailing: [
              HoloChip(
                leading: const Text('💰', style: TextStyle(fontSize: 12)),
                label: '$currency',
                color: SpaceColors.green,
              ),
            ],
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Row(
                    children: [
                      for (final (id, icon) in _tabs) ...[
                        Expanded(
                          child: _SegmentTab(
                            label: _tabLabel(id, l),
                            icon: icon,
                            selected: _selectedCategory == id,
                            dot:
                                id != _selectedCategory &&
                                id != _armory &&
                                (id == _ships
                                    ? FleetService.fresh.isNotEmpty
                                    : snap.tabHasNews(id)),
                            onTap: () => _select(id),
                          ),
                        ),
                        if (id != _armory) const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),
                if (caption != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 2, 20, 0),
                    child: Text(
                      caption,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                  ),
                Expanded(
                  child: _selectedCategory == _armory
                      ? ArmoryList(onCoinsChanged: () => setState(() {}))
                      : _selectedCategory == _ships
                      ? ShipHangar(
                          accent: _garageAccent,
                          news: _shipNews,
                          onOffer: (s) {
                            if (_shipOffer == null) {
                              Analytics.offerShown('ship_offer');
                            }
                            setState(() => _shipOffer = s);
                          },
                          onChanged: () => setState(() {}),
                        )
                      : LayoutBuilder(
                          builder: (context, box) {
                            final list = ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              itemCount: items.length,
                              itemBuilder: (context, i) =>
                                  _tile(items[i], snap, currency),
                            );
                            // Looks tabs: the ship on its stand beside the
                            // list, where the screen is wide enough.
                            if (!_hasTurntable(_selectedCategory) ||
                                box.maxWidth < 600) {
                              return list;
                            }
                            return Row(
                              children: [
                                SizedBox(
                                  width: (box.maxWidth * 0.36).clamp(
                                    200.0,
                                    360.0,
                                  ),
                                  child: _turntable(),
                                ),
                                Expanded(child: list),
                              ],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
        if (_shipOffer case final offer?)
          Positioned.fill(
            child: ShipOfferDialog(
              ship: offer,
              accent: _garageAccent,
              onDone: (bought) {
                if (!mounted) return;
                setState(() => _shipOffer = null);
                if (bought) unawaited(FleetService.setPreferred(offer.id));
              },
            ),
          ),
        if (confirm != null)
          Positioned.fill(
            child: _BuyConfirm(
              item: confirm,
              coins: currency,
              onBuy: () => _buy(confirm),
              onCancel: () => setState(() => _confirm = null),
            ),
          ),
      ],
    );
  }

  Widget _turntable() {
    final ship = _fleet[_shipAt % _fleet.length];
    String look(String cat) =>
        _preview[cat] ?? CosmeticsService.getEquippedId(cat);
    final livery = look(CosmeticsService.catShip);
    final plume = look(CosmeticsService.catPlume);
    final shown = CosmeticsService.all.where(
      (i) =>
          i.id ==
          (_selectedCategory == CosmeticsService.catPlume ? plume : livery),
    );
    final item = shown.isEmpty ? null : shown.first;
    final owned = item == null || CosmeticsService.isUnlocked(item);
    Widget arrow(IconData icon, int step) => _fleet.length < 2
        ? const SizedBox(width: 28)
        : IconButton(
            visualDensity: VisualDensity.compact,
            iconSize: 20,
            color: Colors.white70,
            icon: Icon(icon),
            onPressed: () =>
                setState(() => _shipAt = (_shipAt + step) % _fleet.length),
          );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 0, 6),
      child: Column(
        children: [
          Expanded(
            child: ShipShowcase(
              key: const ValueKey('garage-turntable'),
              ship: ship,
              livery: livery,
              plume: plume,
              accent: _garageAccent,
            ),
          ),
          Row(
            children: [
              arrow(Icons.chevron_left_rounded, _fleet.length - 1),
              Expanded(
                child: Column(
                  children: [
                    MarqueeText(
                      ship.name.toUpperCase(),
                      style: hudLabel(13, spacing: 2),
                    ),
                    if (item != null)
                      MarqueeText(
                        owned
                            ? item.name
                            : context.l10n.garageTurntablePreview(item.name),
                        style: TextStyle(
                          color: owned ? Colors.white60 : SpaceColors.gold,
                          fontSize: 11,
                        ),
                      ),
                  ],
                ),
              ),
              arrow(Icons.chevron_right_rounded, 1),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tile(CosmeticItem item, GarageSnapshot snap, int currency) {
    final unlocked = CosmeticsService.isUnlocked(item);
    final equipped =
        CosmeticsService.getSavedEquippedId(item.category) == item.id;
    final trying = CosmeticsService.trialOverride[item.category] == item.id;
    final rankLocked = CosmeticsService.isRankLocked(item);
    final affordable = item.cost <= currency;
    // Coin items can be test-flown for one level via an ad.
    final canTry = !unlocked && !trying && !item.notForSale && !rankLocked;
    // Earned-only items say how to earn them on tap.
    final locked = !unlocked &&
        !item.supporterOnly &&
        (item.earnedOnly || rankLocked || !affordable);
    var mark = _shownMarks[item.id] ?? snap.markFor(item);
    // Bought or fitted since the tab opened: the news is spent.
    if (mark == GarageMark.affordable && unlocked) mark = GarageMark.none;
    if (equipped) mark = GarageMark.none;
    return CosmeticTile(
      item: item,
      unlocked: unlocked,
      equipped: equipped,
      trying: trying,
      locked: locked,
      mark: mark,
      coins: currency,
      compareTo: equipped
          ? null
          : CosmeticsService.getSavedEquippedId(item.category),
      tryButton: canTry
          ? _TryButton(
              onReward: () => setState(() => CosmeticsService.startTrial(item)),
            )
          : null,
      onLocked: () => _explainLocked(item, currency),
      onTap: () => _onItemTap(item, unlocked, equipped),
    );
  }
}

/// The Garage turntable's ships: the next mission's first, then each ship
/// the player holds a type rating on.
List<ShipSpec> garageFleet() {
  final next = LevelRegistry.shipFor(LevelRegistry.nextLevelIndex());
  return [
    next,
    for (final s in kShips.values)
      if (s.id != next.id && LevelRegistry.hasTypeRating(s.id)) s,
  ];
}

/// "Buy & fit" confirm: what the coins buy and what's left after.
class _BuyConfirm extends StatelessWidget {
  const _BuyConfirm({
    required this.item,
    required this.coins,
    required this.onBuy,
    required this.onCancel,
  });
  final CosmeticItem item;
  final int coins;
  final VoidCallback onBuy;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final equippedId = CosmeticsService.getSavedEquippedId(item.category);
    final gear = isGear(item);
    final l = context.l10n;
    return HoloDialog(
      accent: _garageAccent,
      maxWidth: 440,
      title: gear ? l.garageBuyFit : l.garageBuyWear,
      footer: Row(
        children: [
          Expanded(
            child: HoloButton(
              label: l.commonCancel,
              variant: HoloVariant.ghost,
              height: 40,
              onPressed: onCancel,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: HoloButton.primary(
              label: l.garageBuyPrice(item.cost),
              height: 40,
              onPressed: onBuy,
            ),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(item.icon, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (item.category == CosmeticsService.catRope)
            RopeStatsView(
              rope: ropeById(item.id),
              compareTo: ropeById(equippedId),
            ),
          if (item.category == CosmeticsService.catKit)
            KitStatsView(kit: kitById(item.id), compareTo: kitById(equippedId)),
          if (!gear)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                l.garageLookNote,
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            gear
                ? l.garageBalanceGear(coins, coins - item.cost)
                : l.garageBalanceLook(coins, coins - item.cost),
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _SegmentTab extends StatelessWidget {
  const _SegmentTab({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.dot = false,
  });
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  /// Something new in this tab.
  final bool dot;

  @override
  Widget build(BuildContext context) {
    final color = selected ? _garageAccent : Colors.white54;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (selected) return;
        AudioService.playUi(UiSound.select);
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 34,
        decoration: ShapeDecoration(
          color: selected
              ? _garageAccent.withValues(alpha: 0.2)
              : const Color(0x880B1626),
          shape: ChamferBorder(cut: 9),
          shadows: selected
              ? [
                  BoxShadow(
                    color: _garageAccent.withValues(alpha: 0.35),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        foregroundDecoration: ShapeDecoration(
          shape: const ChamferBorder(cut: 9).copyWithSide(
            BorderSide(
              color: selected ? _garageAccent : Colors.white12,
              width: 1.2,
            ),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 15, color: color),
                const SizedBox(width: 6),
                Text(label.toUpperCase(), style: hudLabel(11.5, color: color)),
                if (dot) ...[
                  const SizedBox(width: 5),
                  Container(
                    key: const ValueKey('tab-dot'),
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: SpaceColors.gold,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
