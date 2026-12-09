// The story in the player's language. The English text stays in
// story_act1.dart / story_act2.dart (the source of truth, docs/STORY.md);
// each translation is a flat key → text table in story_<code>.dart, filled
// from JSON by `dart run tool/import_story.dart`. A missing key reads English.
//
// Keys: `<saveId>.cargo`, `<saveId>.brief`, `<saveId>.beat<i>` (index in
// [LevelStory.beats]), `<saveId>.debrief`, `world.<worldId>.intro<i>`,
// `world.<worldId>.outro<i>` and `prologue<i>`. Callsigns, places and beat
// cues are never translated.
//
// Pure Dart: `lang` is a language code or a locale name (`pt_BR`, `de`,
// `AppLocalizations.localeName`); null or English reads the data as is.

import 'package:narrow_haul/game/story/l10n/story_de.dart';
import 'package:narrow_haul/game/story/l10n/story_es.dart';
import 'package:narrow_haul/game/story/l10n/story_fr.dart';
import 'package:narrow_haul/game/story/l10n/story_ja.dart';
import 'package:narrow_haul/game/story/l10n/story_ko.dart';
import 'package:narrow_haul/game/story/l10n/story_pt.dart';
import 'package:narrow_haul/game/story/story.dart';
import 'package:narrow_haul/game/story/story_act1.dart';
import 'package:narrow_haul/game/story/story_act2.dart';

/// Every translation table by language code (pt reads Brazilian).
const Map<String, Map<String, String>> kStoryTables = {
  'de': kStoryDe,
  'fr': kStoryFr,
  'es': kStoryEs,
  'pt': kStoryPt,
  'ja': kStoryJa,
  'ko': kStoryKo,
};

/// The language code of [lang] (`pt_BR` → `pt`, `de-AT` → `de`).
String? _code(String? lang) => lang?.split(RegExp('[_-]')).first.toLowerCase();

/// [languageCode]'s story table; null for English or a language without one.
Map<String, String>? storyTable(String languageCode) => kStoryTables[_code(languageCode)];

/// The story text under [key] in [lang], else [english].
String storyText(String key, String english, {String? lang}) {
  final code = _code(lang);
  if (code == null || code == 'en') return english;
  return kStoryTables[code]?[key] ?? english;
}

/// What [saveId]'s pod carries, in [lang].
String storyCargo(String saveId, LevelStory story, {String? lang}) =>
    storyText('$saveId.cargo', story.cargo, lang: lang);

/// [saveId]'s briefing line, in [lang].
String storyBrief(String saveId, LevelStory story, {String? lang}) =>
    storyText('$saveId.brief', story.brief, lang: lang);

/// [saveId]'s beat number [index] ([LevelStory.beats]), in [lang].
String storyBeatText(String saveId, int index, StoryBeat beat, {String? lang}) =>
    storyText('$saveId.beat$index', beat.text, lang: lang);

/// [saveId]'s result-screen line, in [lang] (null when it has none).
String? storyDebrief(String saveId, LevelStory story, {String? lang}) {
  final d = story.debrief;
  return d == null ? null : storyText('$saveId.debrief', d, lang: lang);
}

/// World [worldId]'s intro pages, in [lang].
List<String> worldIntro(String worldId, WorldStory story, {String? lang}) => [
  for (final (i, p) in story.intro.indexed) storyText('world.$worldId.intro$i', p, lang: lang),
];

/// World [worldId]'s outro pages, in [lang].
List<String> worldOutro(String worldId, WorldStory story, {String? lang}) => [
  for (final (i, p) in story.outro.indexed) storyText('world.$worldId.outro$i', p, lang: lang),
];

/// The prologue's pages, in [lang].
List<String> prologue({String? lang}) => [
  for (final (i, p) in kPrologue.indexed) storyText('prologue$i', p, lang: lang),
];

/// What one translatable line is: its key, English text and what limits it.
class StoryLine {
  const StoryLine(this.key, this.english, {required this.kind, this.speaker, this.owner});
  final String key;
  final String english;

  /// cargo, brief, beat, debrief, intro, outro or prologue.
  final String kind;

  /// Who says it (a callsign), if anyone.
  final String? speaker;

  /// The saveId or world id it belongs to (null for the prologue).
  final String? owner;
}

/// Every translatable story line in a stable order: the prologue, the
/// worlds' chapters, then every mission (Act I, then the Expeditions).
List<StoryLine> storyLines() => [
  for (final (i, p) in kPrologue.indexed) StoryLine('prologue$i', p, kind: 'prologue'),
  for (final (id, w) in [
    ...kWorldStories.entries,
    ...kExpeditionWorldStories.entries,
  ].map((e) => (e.key, e.value))) ...[
    for (final (i, p) in w.intro.indexed)
      StoryLine('world.$id.intro$i', p, kind: 'intro', speaker: w.contact, owner: id),
    for (final (i, p) in w.outro.indexed)
      StoryLine('world.$id.outro$i', p, kind: 'outro', speaker: w.contact, owner: id),
  ],
  for (final (id, s) in [...kLevelStories.entries, ...kExpeditionStories.entries].map((e) => (e.key, e.value))) ...[
    StoryLine('$id.cargo', s.cargo, kind: 'cargo', owner: id),
    StoryLine('$id.brief', s.brief, kind: 'brief', speaker: s.from, owner: id),
    for (final (i, b) in s.beats.indexed) StoryLine('$id.beat$i', b.text, kind: 'beat', speaker: b.callsign, owner: id),
    if (s.debrief case final d?) StoryLine('$id.debrief', d, kind: 'debrief', speaker: s.from, owner: id),
  ],
];

/// The longest a cargo name may be (a short noun phrase on the level card).
const int kMaxCargoChars = 24;

/// The length limit for a line of [kind], null when it has none (chapter
/// card paragraphs wrap).
int? storyCharLimit(String kind) => switch (kind) {
  'cargo' => kMaxCargoChars,
  'brief' => kMaxBriefChars,
  'beat' => kMaxBeatChars,
  'debrief' => kMaxDebriefChars,
  _ => null,
};
