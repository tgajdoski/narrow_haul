// Exports the English story for translators (docs/STORY.md; keys in
// lib/game/story/l10n/story_text.dart).
//
//   dart run tool/export_story.dart [outDir]
//
// Writes `<outDir>/story_en.json` ({key: English text}, in the game's
// order) and `<outDir>/story_context.json` ({key: {speaker, kind, limit,
// mission | world, note}}). Without outDir it prints story_en.json.
// Translate story_en.json into story_<code>.json with the same keys, then
// run tool/import_story.dart.

import 'dart:convert';
import 'dart:io';

import 'package:narrow_haul/game/level/level_def.dart';
import 'package:narrow_haul/game/level/specs/expeditions.dart';
import 'package:narrow_haul/game/level/specs/world_alien.dart';
import 'package:narrow_haul/game/level/specs/world_ice.dart';
import 'package:narrow_haul/game/level/specs/world_lava.dart';
import 'package:narrow_haul/game/level/specs/world_mine.dart';
import 'package:narrow_haul/game/level/specs/world_orbit.dart';
import 'package:narrow_haul/game/level/specs/world_redoubt.dart';
import 'package:narrow_haul/game/story/l10n/story_text.dart';

const _notes = {
  'prologue': 'Chapter card page before the first chapter (Training Grounds). One paragraph, wraps.',
  'intro': "Chapter card page when the world opens. One paragraph, wraps.",
  'outro': 'Chapter card page after the world\'s last mission. One paragraph, wraps.',
  'cargo': 'What the pod carries: a short noun phrase, shown in caps on the briefing and level card.',
  'brief': "The dispatcher's one-line briefing (one line on a landscape phone).",
  'beat': 'A radio line heard in flight (comms band).',
  'debrief': 'The line on the result screen after the delivery.',
};

void main(List<String> args) {
  // LevelRegistry pulls in Flutter, so names come from the spec lists and
  // the registry's source (TMX missions and worlds).
  final src = File('lib/game/level/level_registry.dart').readAsStringSync();
  final missions = <String, String>{
    for (final m in RegExp(r"saveId: '(\w+)', name: '([^']+)'").allMatches(src)) m[1]!: m[2]!,
    for (final LevelDef d in [
      ...alienLevels,
      ...mineLevels,
      ...iceLevels,
      ...lavaLevels,
      ...orbitLevels,
      ...redoubtLevels,
      ...expeditionLevels,
    ])
      d.saveId: d.name,
  };
  final worlds = <String, String>{
    for (final m in RegExp(r"id: '(\w+)',\s*name: '([^']+)'").allMatches(src)) m[1]!: m[2]!,
  };

  final lines = storyLines();
  final en = {for (final l in lines) l.key: l.english};
  final context = {
    for (final l in lines)
      l.key: {
        'kind': l.kind,
        'speaker': ?l.speaker,
        'limit': ?storyCharLimit(l.kind),
        if (l.kind == 'intro' || l.kind == 'outro') 'world': worlds[l.owner] ?? l.owner,
        if (l.owner != null && l.kind != 'intro' && l.kind != 'outro') 'mission': missions[l.owner] ?? l.owner,
        'note': _notes[l.kind],
      },
  };

  const enc = JsonEncoder.withIndent('  ');
  if (args.isEmpty) {
    stdout.writeln(enc.convert(en));
    return;
  }
  final dir = Directory(args.first)..createSync(recursive: true);
  File('${dir.path}/story_en.json').writeAsStringSync('${enc.convert(en)}\n');
  File('${dir.path}/story_context.json').writeAsStringSync('${enc.convert(context)}\n');
  stdout.writeln('${en.length} lines → ${dir.path}/story_en.json, story_context.json');
}
