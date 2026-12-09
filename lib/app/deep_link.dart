// Deep links (`narrowhaul://<route>`): store In-App Events and Play
// promotional content open the game at a route. Pure Dart: parsing and the
// "hold it until the hangar is up" inbox; `deep_link_service.dart` wires the
// platform stream to the game.

/// Where a deep link takes the pilot.
enum DeepLinkTarget {
  /// `narrowhaul://hangar`, and anything unknown: just open the app.
  hangar,

  /// `narrowhaul://daily`: the Daily dispatch briefing.
  daily,

  /// `narrowhaul://event`: a store event's link, also the daily briefing
  /// (Chaos weekends and salvage seasons are flown through the daily).
  event;

  /// True when the link opens the daily briefing over the hangar.
  bool get opensDailyBriefing => this == daily || this == event;
}

/// The custom URL scheme (iOS `CFBundleURLTypes`, Android intent filter).
const String kDeepLinkScheme = 'narrowhaul';

/// The route a link names. `narrowhaul://daily`, `narrowhaul:daily` and
/// `narrowhaul:///daily` all name `daily`; case and a trailing path, query or
/// fragment don't matter. Another scheme or an unknown route is the hangar.
DeepLinkTarget parseDeepLink(Uri uri) {
  if (uri.scheme.toLowerCase() != kDeepLinkScheme) return DeepLinkTarget.hangar;
  final route = uri.host.isNotEmpty
      ? uri.host
      : uri.pathSegments.firstWhere((s) => s.isNotEmpty, orElse: () => '');
  return switch (route.toLowerCase()) {
    'daily' => DeepLinkTarget.daily,
    'event' => DeepLinkTarget.event,
    _ => DeepLinkTarget.hangar,
  };
}

/// Holds the latest link until the game can take it: loaded, the credits /
/// launch intro gone, and the hangar on screen (never mid-flight, on a result
/// screen or in a sub-screen). A link arriving during a flight waits for the
/// hangar; a newer link replaces an older one.
class DeepLinkInbox {
  DeepLinkTarget? _pending;

  /// The link waiting for the hangar, if any.
  DeepLinkTarget? get pending => _pending;

  /// A link arrived. The hangar route has nothing to open, so it only clears
  /// an older link (the newest link wins).
  void offer(DeepLinkTarget target) {
    _pending = target.opensDailyBriefing ? target : null;
  }

  /// Hands the pending link to [open] when [ready]; true if it did.
  bool tryDeliver({
    required bool ready,
    required void Function(DeepLinkTarget) open,
  }) {
    final t = _pending;
    if (t == null || !ready) return false;
    _pending = null;
    open(t);
    return true;
  }
}
