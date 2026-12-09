import 'dart:async';
import 'dart:io' show Platform;

import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:narrow_haul/app/deep_link.dart';
import 'package:narrow_haul/game/narrow_haul_game.dart';
import 'package:narrow_haul/game/services/analytics_service.dart';
import 'package:narrow_haul/game/services/error_reporter.dart';

/// Wires `app_links` to the game. Its stream carries the cold-start link
/// first, then every link that arrives while the app runs or sits in the
/// background. Each goes into a [DeepLinkInbox], and a light poll hands it to
/// the game once [NarrowHaulGame.readyForDeepLink] (the engine is paused in
/// the hangar, so the game's own update can't do it).
class DeepLinkService {
  DeepLinkService._(this._game);

  final NarrowHaulGame _game;
  final _inbox = DeepLinkInbox();
  Timer? _poll;

  static DeepLinkService? _instance;

  /// Android / iOS only (the scheme is registered there).
  static void start(NarrowHaulGame game) {
    if (_instance != null || kIsWeb || !(Platform.isAndroid || Platform.isIOS)) {
      return;
    }
    final service = _instance = DeepLinkService._(game);
    try {
      AppLinks().uriLinkStream.listen(
        service._onLink,
        onError: (Object e, StackTrace st) =>
            ErrorReporter.report(e, st, context: 'deep link'),
      );
    } catch (e, st) {
      ErrorReporter.report(e, st, context: 'deep link init');
    }
  }

  void _onLink(Uri uri) {
    final target = parseDeepLink(uri);
    Analytics.deepLinkOpened(target.name);
    _inbox.offer(target);
    _deliver();
  }

  void _deliver() {
    if (_inbox.tryDeliver(ready: _game.readyForDeepLink, open: _game.openDeepLink) ||
        _inbox.pending == null) {
      _poll?.cancel();
      _poll = null;
      return;
    }
    _poll ??= Timer.periodic(const Duration(milliseconds: 400), (_) => _deliver());
  }
}
