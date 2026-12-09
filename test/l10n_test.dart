import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/l10n/l10n.dart';

/// The ARB files (menus, HUD, guidance) and the guard against new
/// hard-coded UI strings.
void main() {
  Map<String, dynamic> readArb(String path) =>
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

  final template = readArb('lib/l10n/app_en.arb');
  final keys = {
    for (final k in template.keys)
      if (!k.startsWith('@')) k,
  };
  final translations = {
    for (final f in Directory('lib/l10n').listSync())
      if (f is File &&
          f.path.endsWith('.arb') &&
          !f.path.endsWith('app_en.arb'))
        f.uri.pathSegments.last: readArb(f.path),
  };

  /// Placeholder names in an ICU message: `{name}` and `{name, plural, …}`
  /// at any depth, plus each plural/select's branch selectors (`=1`, `one`,
  /// `other`… must all have an `other`).
  Set<String> placeholders(String message) {
    final names = <String>{};
    var i = 0;
    late int Function() message_;
    int argument() {
      // At '{'.
      i++;
      final start = i;
      while (i < message.length && message[i] != ',' && message[i] != '}') {
        i++;
      }
      names.add(message.substring(start, i).trim());
      if (i >= message.length || message[i] == '}') return ++i;
      i++;
      final tStart = i;
      while (message[i] != ',' && message[i] != '}') {
        i++;
      }
      final type = message.substring(tStart, i).trim();
      if (message[i] == '}') return ++i;
      i++;
      if (type != 'plural' && type != 'select' && type != 'selectordinal') {
        var depth = 1;
        while (depth > 0) {
          if (message[i] == '{') depth++;
          if (message[i] == '}') depth--;
          i++;
        }
        return i;
      }
      var hasOther = false;
      while (true) {
        while (message[i] == ' ') {
          i++;
        }
        if (message[i] == '}') {
          if (!hasOther) names.add('!missing other');
          return ++i;
        }
        final sStart = i;
        while (message[i] != '{') {
          i++;
        }
        if (message.substring(sStart, i).trim() == 'other') hasOther = true;
        i++;
        message_();
        i++; // The branch's '}'.
      }
    }

    message_ = () {
      while (i < message.length && message[i] != '}') {
        if (message[i] == '{') {
          argument();
        } else {
          i++;
        }
      }
      return i;
    };
    message_();
    return names;
  }

  test('every language ships', () {
    expect(translations.keys.toSet(), {
      'app_de.arb',
      'app_fr.arb',
      'app_es.arb',
      'app_pt.arb',
      'app_pt_BR.arb',
      'app_ja.arb',
      'app_ko.arb',
    });
    expect(keys.length, greaterThan(300));
  });

  test('every ARB has exactly the template keys', () {
    for (final MapEntry(key: file, value: arb) in translations.entries) {
      final own = {
        for (final k in arb.keys)
          if (!k.startsWith('@')) k,
      };
      expect(keys.difference(own), isEmpty, reason: '$file is missing keys');
      expect(own.difference(keys), isEmpty, reason: '$file has extra keys');
    }
  });

  test('placeholders match the template', () {
    for (final MapEntry(key: file, value: arb) in translations.entries) {
      for (final k in keys) {
        expect(
          placeholders(arb[k] as String),
          placeholders(template[k] as String),
          reason: '$file: $k',
        );
      }
    }
  });

  test('no empty values', () {
    for (final MapEntry(key: file, value: arb) in {
      'app_en.arb': template,
      ...translations,
    }.entries) {
      for (final k in keys) {
        expect((arb[k] as String).trim(), isNotEmpty, reason: '$file: $k');
      }
    }
  });

  test('every placeholder in the template is declared', () {
    for (final k in keys) {
      final used = placeholders(template[k] as String);
      if (used.isEmpty) continue;
      final declared =
          ((template['@$k'] as Map?)?['placeholders'] as Map?)?.keys.toSet() ??
          const <String>{};
      expect(used, declared, reason: k);
    }
  });

  test('plain Portuguese reads the Brazilian strings', () {
    final pt = translations['app_pt.arb']!;
    final br = translations['app_pt_BR.arb']!;
    for (final k in keys) {
      expect(pt[k], br[k], reason: 'app_pt.arb mirrors app_pt_BR.arb: $k');
    }
  });

  test('the phone language picks the app locale', () {
    expect(resolveAppLocale(const [Locale('de', 'AT')]), const Locale('de'));
    expect(
      resolveAppLocale(const [Locale('pt', 'PT')]),
      const Locale('pt', 'BR'),
    );
    expect(
      resolveAppLocale(const [Locale('it'), Locale('fr', 'CA')]),
      const Locale('fr'),
    );
    expect(resolveAppLocale(const [Locale('ja', 'JP')]), const Locale('ja'));
    expect(resolveAppLocale(const [Locale('ko', 'KR')]), const Locale('ko'));
    expect(resolveAppLocale(const [Locale('it')]), const Locale('en'));
    expect(resolveAppLocale(null), const Locale('en'));
    expect(localeForCode(null), isNull);
    expect(localeForCode('pt_BR'), const Locale('pt', 'BR'));
    expect(localeForCode('xx'), isNull);
    for (final code in kAppLanguages) {
      final locale = localeForCode(code)!;
      expect(codeForLocale(locale), code);
      expect(
        AppLocalizations.delegate.isSupported(locale),
        isTrue,
        reason: code,
      );
      expect(kLanguageNames[code], isNotNull);
    }
  });

  test('no new hard-coded UI strings under lib/ui', () {
    // A string literal straight into a text widget or a text-ish named
    // argument, with a capitalised or all-caps word in it.
    final position = RegExp(
      r'''(?:\b(?:Text|MarqueeText|SelectableText|TextSpan)\(\s*(?:text:\s*)?|\b(?:label|title|subtitle|tooltip|message|caption|blurb|hint|hintText|semanticsLabel|trailing|confirmLabel|cancelLabel|heading|note)\s*:\s*)(?:const\s+)?(['"])((?:\\.|(?!\1).)*)\1''',
    );
    final wordy = RegExp(r'\b(?:[A-Z][a-z]{2,}|[A-Z]{3,})\b');
    final found = <String>[];
    for (final f in Directory('lib/ui').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final name = f.path.substring('lib/ui/'.length);
      if (_outOfScope.contains(name)) continue;
      final src = f
          .readAsStringSync()
          .split('\n')
          .where((l) => !l.trimLeft().startsWith('//'))
          .join('\n');
      for (final m in position.allMatches(src)) {
        final literal = m.group(2)!;
        final bare = literal.replaceAll(RegExp(r'\$\{[^}]*\}|\$\w+'), '');
        if (!wordy.hasMatch(bare)) continue;
        if (_allowedLiterals.contains(literal)) continue;
        found.add('$name: "$literal"');
      }
    }
    expect(found, isEmpty, reason: 'Move these into lib/l10n/app_en.arb');
  });

  test('GameStrings follows the app locale', () {
    final s = GameStrings();
    expect(s.s.commonBack, kEnglishStrings.commonBack);
    s.setLocale(const Locale('de'));
    expect(s.s.localeName, 'de');
    s.setLocale(const Locale('pt', 'BR'));
    expect(s.s.localeName, 'pt_BR');
  });
}

/// `lib/ui/` files that stay English in this pass (story text): see
/// CLAUDE.md → Localization.
const _outOfScope = {'story_card.dart', 'share_card.dart'};

/// Literals that are fine as they are (names, never translated).
const _allowedLiterals = <String>{
  'Narrow Haul',
  'NARROW HAUL',
  'Demolition Charge', // weapon name
  '💎 Supporter Pack', // product name
};
