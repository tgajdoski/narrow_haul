part of 'settings_overlay.dart';

/// Remove-ads / Supporter Pack, Restore purchases and the UMP privacy entry
/// point (only shown where consent rules require it).
class _PurchasesSection extends StatelessWidget {
  const _PurchasesSection({
    required this.onChanged,
    required this.onOfferShown,
  });

  final VoidCallback onChanged;

  /// A buy row is on screen (the overlay logs it once per visit).
  final VoidCallback onOfferShown;

  @override
  Widget build(BuildContext context) {
    final m = MonetizationService.instance;
    final l = context.l10n;
    return ValueListenableBuilder<int>(
      valueListenable: m.entitlements,
      builder: (context, _, _) {
        final fullGame =
            !ProgressService.instance.hasFullGame &&
            m.canBuy(ProductIds.fullGame);
        final supporter =
            m.canBuy(ProductIds.supporterPack) &&
            !ProgressService.instance.isProductGranted(
              ProductIds.supporterPack,
            );
        final fleet =
            (m.canBuy(ProductIds.fleetPass) || kFleetPreview) &&
            !FleetService.ownsAll;
        if (fullGame || supporter || fleet) onOfferShown();
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (fullGame)
              _row(
                icon: Icons.all_inclusive_rounded,
                title: l.storeFullGame,
                subtitle: l.storeFullGameBlurb,
                trailing: m.priceOf(ProductIds.fullGame),
                onTap: () => buyWithFeedback(context, ProductIds.fullGame),
              ),
            if (supporter)
              _row(
                icon: Icons.diamond_outlined,
                title: l.storeSupporterPack,
                subtitle: ProgressService.instance.hasFullGame
                    ? l.storeSupporterBlurbOwned(ProductIds.supporterCoins)
                    : l.storeSupporterBlurb(ProductIds.supporterCoins),
                trailing: m.priceOf(ProductIds.supporterPack),
                onTap: () => buyWithFeedback(context, ProductIds.supporterPack),
              ),
            if (fleet)
              _row(
                icon: Icons.flight_rounded,
                title: l.storeFleetPass,
                subtitle: l.storeFleetPassBlurb,
                trailing: m.priceOf(ProductIds.fleetPass),
                onTap: () => buyWithFeedback(context, ProductIds.fleetPass),
              ),
            if (m.adsRemoved)
              _row(
                icon: Icons.favorite_rounded,
                title: ProgressService.instance.hasFullGame
                    ? l.storeFullGame
                    : l.storeAdsRemoved,
                subtitle: l.storeThanksSupporting,
              ),
            if (m.adFreeUntil case final until?)
              _row(
                icon: Icons.favorite_rounded,
                title: l.storeAdFreeUntil(
                  MaterialLocalizations.of(context).formatShortMonthDay(until),
                ),
                subtitle: l.storeThanksSupport,
              ),
            if (m.storeAvailable)
              _row(
                icon: Icons.restore_rounded,
                title: l.storeRestore,
                onTap: () => restoreWithFeedback(context),
              ),
            // Dev builds only: drop sandbox test purchases so ads show again.
            if (!kReleaseMode && ProgressService.instance.hasPurchased)
              _row(
                icon: Icons.bug_report_outlined,
                title: l.storeResetDev,
                subtitle: l.storeResetDevBlurb,
                onTap: () async {
                  await ProgressService.instance.debugClearPurchases();
                  m.entitlements.value++;
                  onChanged();
                },
              ),
            ValueListenableBuilder<bool>(
              valueListenable: m.privacyOptionsRequired,
              builder: (context, required, _) => !required
                  ? const SizedBox.shrink()
                  : _row(
                      icon: Icons.privacy_tip_outlined,
                      title: l.storePrivacyOptions,
                      subtitle: l.storePrivacyOptionsBlurb,
                      onTap: m.showPrivacyOptions,
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _row({
    required IconData icon,
    required String title,
    String? subtitle,
    String? trailing,
    Future<void> Function()? onTap,
  }) {
    return HoloListRow(
      icon: icon,
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap == null
          ? null
          : () async {
              await onTap();
              onChanged();
            },
    );
  }
}

/// Privacy policy, support, open-source licenses and (from the main menu
/// only, never mid-flight) Reset progress.
class _AboutSection extends StatelessWidget {
  const _AboutSection({required this.game});

  final NarrowHaulGame game;

  static final _privacyUrl = Uri.parse('https://zafrk.com/narrow-haul/privacy');
  static final _supportUrl = Uri.parse('https://zafrk.com/narrow-haul/support');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (GamesService.supported) const _GamesRows(),
        _linkRow(
          Icons.shield_outlined,
          l.settingsPrivacyPolicy,
          () => _open(_privacyUrl),
        ),
        _linkRow(
          Icons.help_outline_rounded,
          l.settingsSupport,
          () => _open(_supportUrl),
        ),
        _linkRow(
          Icons.mail_outline_rounded,
          l.settingsFeedback,
          () => openFeedbackMail(
            context,
            levelId: game.currentLevelDef.saveId,
            source: 'settings',
          ),
        ),
        if (!game.isPaused)
          _linkRow(Icons.favorite_border_rounded, l.settingsCredits, () {
            game.closeSettings();
            game.creditsVisible.value = true;
          }),
        _linkRow(
          Icons.description_outlined,
          l.settingsLicenses,
          () => openLicenses(context),
        ),
        if (!game.isPaused)
          _linkRow(
            Icons.restart_alt_rounded,
            l.settingsResetProgress,
            () => _confirmReset(context),
            color: const Color(0xFFFF6B6B),
          ),
      ],
    );
  }

  static Future<void> _open(Uri url) async {
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (_) {
      // No browser available: nothing sensible to do in a game.
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => HoloDialog(
        title: context.l10n.settingsResetTitle,
        accent: SpaceColors.red,
        maxWidth: 440,
        scrim: Colors.transparent,
        footer: Row(
          children: [
            Expanded(
              child: HoloButton(
                label: context.l10n.commonCancel,
                onPressed: () => Navigator.of(context).pop(false),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HoloButton(
                label: context.l10n.settingsResetButton,
                accent: SpaceColors.red,
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ),
          ],
        ),
        child: Text(
          context.l10n.settingsResetBody,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
            height: 1.35,
          ),
        ),
      ),
    );
    if (ok != true) return;
    await ProgressService.instance.resetProgress(
      keepCosmeticIds: {
        for (final item in CosmeticsService.all)
          if (item.supporterOnly) item.id,
      },
    );
    CosmeticsService.clearTrials();
    game.applySettings();
    game.closeSettings();
  }

  Widget _linkRow(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color color = Colors.white60,
  }) {
    return HoloListRow(icon: icon, title: title, onTap: onTap, color: color);
  }
}

/// Play Games / Game Center: achievements and the stars leaderboard once
/// signed in, else a row to sign in (cloud save comes with it).
class _GamesRows extends StatelessWidget {
  const _GamesRows();

  @override
  Widget build(BuildContext context) {
    final name = GamesService.platformName;
    final l = context.l10n;
    return ValueListenableBuilder<bool>(
      valueListenable: GamesService.signedIn,
      builder: (context, signedIn, _) => signedIn
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                HoloListRow(
                  icon: Icons.emoji_events_outlined,
                  title: l.settingsGamesAchievements(name),
                  subtitle: l.settingsGamesAchievementsBlurb,
                  onTap: GamesService.showAchievements,
                ),
                HoloListRow(
                  icon: Icons.leaderboard_outlined,
                  title: l.settingsStarLeaderboard,
                  onTap: GamesService.showLeaderboard,
                ),
              ],
            )
          : HoloListRow(
              icon: Icons.cloud_sync_outlined,
              title: l.settingsGamesSignIn(name),
              subtitle: l.settingsGamesSignInBlurb,
              onTap: () => unawaited(GamesService.signIn()),
            ),
    );
  }
}
