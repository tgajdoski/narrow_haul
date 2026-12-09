import 'package:flutter/material.dart';

import '../game/services/monetization_service.dart';
import '../game/ship/weapons.dart';
import '../l10n/l10n.dart';
import 'armory.dart' show ammoText;

/// Buys [productId] and tells the player how it went: what was delivered,
/// pending approval, or the store unavailable. Returns true once delivered.
Future<bool> buyWithFeedback(BuildContext context, String productId) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final l = context.l10n;
  final outcome = await MonetizationService.instance.purchase(productId);
  final message = switch (outcome) {
    BuyOutcome.purchased => _deliveredMessage(l, productId),
    BuyOutcome.failed => null, // the store sheet said it (or it was cancelled)
    BuyOutcome.pending => l.storePending,
    BuyOutcome.unavailable => l.storeNeedsConnection,
  };
  if (message != null) _show(messenger, message);
  return outcome == BuyOutcome.purchased;
}

/// What a successful purchase put in the player's hands.
String _deliveredMessage(AppLocalizations l, String productId) {
  final pack = ProductIds.ammoPacks[productId];
  if (pack != null) {
    final items = [
      for (final e in pack.entries)
        if (weaponById(e.key) case final w?)
          '${ammoText(w, e.value)} ${w.name}',
    ].join(' · ');
    return l.storeAmmoDelivered(
      ProductIds.names[productId] ?? l.storeAmmoFallback,
      items,
    );
  }
  if (productId == ProductIds.fleetPass) {
    return l.storeFleetPassDelivered;
  }
  if (productId == ProductIds.supporterPack) {
    return l.storeSupporterDelivered(ProductIds.supporterCoins);
  }
  return l.storeFullGameDelivered;
}

/// Settings → Restore purchases, with a result message.
Future<void> restoreWithFeedback(BuildContext context) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final l = context.l10n;
  final restored = await MonetizationService.instance.restore();
  _show(messenger, switch (restored) {
    null => l.storeRestoreFailed,
    0 => l.storeRestoreNone,
    _ => l.storeRestored,
  });
}

void _show(ScaffoldMessengerState? messenger, String message) {
  messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
}
