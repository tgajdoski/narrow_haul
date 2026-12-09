import 'package:flutter/widgets.dart';
import 'package:narrow_haul/l10n/app_localizations.dart';

export 'package:narrow_haul/l10n/app_localizations.dart';

/// Menu languages the player can pick in Settings, as stored in
/// `ui_language` (null = follow the phone).
const kAppLanguages = ['en', 'de', 'fr', 'es', 'pt_BR', 'ja', 'ko'];

/// Each language's name in itself (never translated).
const kLanguageNames = {
  'en': 'English',
  'de': 'Deutsch',
  'fr': 'Français',
  'es': 'Español',
  'pt_BR': 'Português (BR)',
  'ja': '日本語',
  'ko': '한국어',
};

/// English strings: the default before the widget tree has a locale, in
/// pure code and in tests that pump a bare `MaterialApp`.
final AppLocalizations kEnglishStrings = lookupAppLocalizations(
  const Locale('en'),
);

/// The language picked in Settings (a [kAppLanguages] code, null = the
/// phone's). The app rebuilds with the new locale when it changes.
final ValueNotifier<String?> appLanguage = ValueNotifier(null);

/// The locale for a stored language [code] (null = follow the phone).
Locale? localeForCode(String? code) => switch (code) {
  'pt_BR' => const Locale('pt', 'BR'),
  final String c when kAppLanguages.contains(c) => Locale(c),
  _ => null,
};

/// The [kAppLanguages] code of an app [locale].
String codeForLocale(Locale locale) =>
    locale.languageCode == 'pt' ? 'pt_BR' : locale.languageCode;

/// Picks the app locale for the phone's preferred [locales]: the first
/// language we have (any Portuguese reads pt-BR), else English.
Locale resolveAppLocale(List<Locale>? locales) {
  for (final l in locales ?? const <Locale>[]) {
    switch (l.languageCode) {
      case 'en' || 'de' || 'fr' || 'es' || 'ja' || 'ko':
        return Locale(l.languageCode);
      case 'pt':
        return const Locale('pt', 'BR');
    }
  }
  return const Locale('en');
}

/// The game's strings holder: Flame components have no `BuildContext`, so
/// `NarrowHaulGame.text` holds the app's current [AppLocalizations], set
/// from the widget tree (`NarrowHaulApp`) whenever the locale changes.
class GameStrings {
  AppLocalizations _s = kEnglishStrings;
  Locale _locale = const Locale('en');

  AppLocalizations get s => _s;
  Locale get locale => _locale;

  /// Switches to [locale]'s strings (no-op when unchanged).
  void setLocale(Locale locale) {
    if (locale == _locale) return;
    _locale = locale;
    _s = lookupAppLocalizations(locale);
  }
}

extension L10nContext on BuildContext {
  /// This context's strings; English when no `Localizations` is above it
  /// (widget tests that pump a bare `MaterialApp`).
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      kEnglishStrings;
}
