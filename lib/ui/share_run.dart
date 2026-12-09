import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/l10n/l10n.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// The game's site: one link for both stores (the iPhone smart banner and
/// the store badges take it from there), with a preview image for chats.
const kShareUrl = 'https://zafrk.com/narrow-haul/';

/// What the pilot sends a friend after a delivery. A daily names the tier's
/// shared board ("every Line pilot flies this one today"), so it reads as a
/// challenge; a career run names the mission and what it carried. In
/// [strings]' language (English by default); the names stay English.
String shareRunText({
  required String mission,
  required String world,
  required int stars,
  required String time,
  required int fuelPct,
  String? cargo,
  String? badge,
  String? dailyTier,
  AppLocalizations? strings,
}) {
  final s = strings ?? kEnglishStrings;
  final starText = stars > 0 ? '${'★' * stars}${'☆' * (3 - stars)} · ' : '';
  final result = '$starText${s.shareResult(time, fuelPct)}';
  final extra = badge == null ? '' : ' $badge.';
  if (dailyTier != null) {
    return s.shareDailyText(dailyTier, result, extra, kShareUrl);
  }
  if (cargo == null) {
    return s.shareDelivered(mission, world, result, extra, kShareUrl);
  }
  return s.shareHauled(cargo.toLowerCase(), mission, world, result, extra, kShareUrl);
}

/// How long the card may take before the share goes out as text only.
const kShareCardBudget = Duration(seconds: 1);

/// Test seam: replaces the system share sheet.
@visibleForTesting
Future<void> Function(ShareParams params)? debugShareSink;

/// Renders [card] (PNG bytes) and writes it to the temp dir; null when it
/// fails or takes longer than [kShareCardBudget].
Future<XFile?> shareCardFile(
  Future<Uint8List> Function() card, {
  required String levelId,
  Future<Directory> Function() tempDir = getTemporaryDirectory,
}) async {
  try {
    return await () async {
      final bytes = await card();
      final dir = await tempDir();
      final safe = levelId.replaceAll(RegExp(r'[^A-Za-z0-9_]'), '_');
      final file = File('${dir.path}/narrow_haul_$safe.png');
      await file.writeAsBytes(bytes, flush: true);
      return XFile(file.path, mimeType: 'image/png');
    }().timeout(kShareCardBudget);
  } catch (_) {
    return null;
  }
}

/// Opens the system share sheet with [text] and, when [card] renders in
/// time, the share card image. [origin] is the tapped button's box, which
/// the iPad's popover needs. Without a share sheet the text goes to the
/// clipboard and a SnackBar says so.
Future<void> shareRun(
  BuildContext context,
  String text, {
  required String levelId,
  required bool daily,
  Future<Uint8List> Function()? card,
  Future<Directory> Function() tempDir = getTemporaryDirectory,
}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final copied = context.l10n.miscCopiedToClipboard;
  final box = context.findRenderObject() as RenderBox?;
  final origin = box == null || !box.hasSize
      ? null
      : box.localToGlobal(Offset.zero) & box.size;
  final file = card == null
      ? null
      : await shareCardFile(card, levelId: levelId, tempDir: tempDir);
  Analytics.runShared(levelId, daily: daily, image: file != null);
  final params = ShareParams(
    text: text,
    subject: 'Narrow Haul',
    files: file == null ? null : [file],
    sharePositionOrigin: origin,
  );
  try {
    final sink = debugShareSink;
    if (sink != null) {
      await sink(params);
    } else {
      await SharePlus.instance.share(params);
    }
  } catch (_) {
    await Clipboard.setData(ClipboardData(text: text));
    messenger?.showSnackBar(SnackBar(content: Text(copied)));
  }
}
