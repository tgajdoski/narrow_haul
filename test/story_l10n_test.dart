import 'package:flutter_test/flutter_test.dart';
import 'package:narrow_haul/game/story/l10n/story_text.dart';
import 'package:narrow_haul/game/story/story_act1.dart';
import 'package:narrow_haul/game/story/story_act2.dart';
import 'package:narrow_haul/l10n/l10n.dart';

void main() {
  final lines = storyLines();
  final english = {for (final l in lines) l.key: l};
  final allLevels = {...kLevelStories, ...kExpeditionStories};
  final allWorlds = {...kWorldStories, ...kExpeditionWorldStories};

  test('keys are unique and cover every line', () {
    expect(english.length, lines.length, reason: 'duplicate keys');
    var count = kPrologue.length;
    for (final w in allWorlds.values) {
      count += w.intro.length + w.outro.length;
    }
    for (final s in allLevels.values) {
      count += 2 + s.beats.length + (s.debrief == null ? 0 : 1);
    }
    expect(lines.length, count);
  });

  test('English cargo names fit the cargo limit', () {
    for (final l in lines.where((l) => l.kind == 'cargo')) {
      expect(l.english.length, lessThanOrEqualTo(kMaxCargoChars), reason: l.key);
    }
  });

  test('every app language but English has a story table', () {
    for (final code in kAppLanguages.where((c) => c != 'en')) {
      expect(storyTable(code), isNotNull, reason: code);
    }
    expect(storyTable('en'), isNull);
    expect(storyTable('xx'), isNull);
    expect(storyTable('pt_BR'), same(storyTable('pt')));
  });

  test('the English path reads the data exactly', () {
    for (final lang in [null, 'en', 'en_US', 'xx']) {
      expect(prologue(lang: lang), kPrologue);
      for (final e in allWorlds.entries) {
        expect(worldIntro(e.key, e.value, lang: lang), e.value.intro);
        expect(worldOutro(e.key, e.value, lang: lang), e.value.outro);
      }
      for (final e in allLevels.entries) {
        final s = e.value;
        expect(storyCargo(e.key, s, lang: lang), same(s.cargo));
        expect(storyBrief(e.key, s, lang: lang), same(s.brief));
        expect(storyDebrief(e.key, s, lang: lang), s.debrief);
        for (final (i, b) in s.beats.indexed) {
          expect(storyBeatText(e.key, i, b, lang: lang), same(b.text));
        }
      }
    }
    for (final l in lines) {
      expect(storyText(l.key, l.english), l.english);
    }
  });

  test('a language reads its table and falls back to English', () {
    for (final code in kStoryTables.keys) {
      final table = kStoryTables[code]!;
      for (final l in lines) {
        expect(storyText(l.key, l.english, lang: code), table[l.key] ?? l.english, reason: '$code ${l.key}');
      }
    }
  });

  for (final code in kStoryTables.keys) {
    final table = kStoryTables[code]!;
    group('story_$code', () {
      final skip = table.isEmpty ? 'not translated yet' : null;

      test('covers every English key, no strays', () {
        expect(table.keys.where((k) => !english.containsKey(k)), isEmpty, reason: 'stray keys');
        expect(english.keys.where((k) => !table.containsKey(k)), isEmpty, reason: 'missing keys');
      }, skip: skip);

      test('no empty lines', () {
        for (final e in table.entries) {
          expect(e.value.trim(), isNotEmpty, reason: e.key);
        }
      }, skip: skip);

      test('every line fits its limit', () {
        for (final e in table.entries) {
          final limit = storyCharLimit(english[e.key]?.kind ?? '');
          if (limit == null) continue;
          expect(e.value.length, lessThanOrEqualTo(limit), reason: '${e.key}: ${e.value}');
        }
      }, skip: skip);
    });
  }
}
