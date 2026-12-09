// The owner's content review: one markdown document with every Codex entry
// (grouped by trigger, each with a "reviewed" box) and a seeded sample of
// archetypes, events and secrets spread over the tiers.
//
//   fvm dart run tool/content_review.dart --out review.md [--seed 1]
//
// Without --out the document goes to stdout. The same content and seed give
// the same document. Content that fails validation writes nothing: the
// problems go to stderr and the exit code is 65.
import 'dart:io';

import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/content/validate.dart';
import 'package:sustainaville/sim/rng.dart';
import 'package:sustainaville/sim/rules/seats.dart';

/// How many archetypes, events and secrets the review samples.
const reviewArchetypes = 12;
const reviewEvents = 12;
const reviewSecrets = 6;

void main(List<String> args) {
  try {
    runContentReview(args);
  } on FormatException catch (e) {
    stderr.writeln(e.message);
    exit(64);
  } on InvalidContent catch (e) {
    stderr
      ..writeln('Content validation failed:')
      ..writeln(e.problems.join('\n'));
    exit(65);
  }
}

/// The content failed validation: no review is written.
class InvalidContent implements Exception {
  InvalidContent(this.problems);
  final List<String> problems;
}

/// Reads [contentDir] and writes the review for `--seed` (default 1) to
/// `--out`, or to stdout without it. Content that fails `validateContent`, as
/// the app checks it, throws [InvalidContent] instead.
void runContentReview(
  List<String> args, {
  String contentDir = 'assets/content',
}) {
  String? out;
  var seed = 1;
  for (var i = 0; i < args.length; i += 2) {
    if (i + 1 >= args.length) {
      throw FormatException('${args[i]} needs a value');
    }
    switch (args[i]) {
      case '--out':
        out = args[i + 1];
      case '--seed':
        seed = int.parse(args[i + 1]);
      default:
        throw FormatException('unknown option ${args[i]}');
    }
  }
  final pack = parseContent({
    for (final f in contentFileNames)
      '$f.json': File('$contentDir/$f.json').readAsStringSync(),
  });
  final problems = validateContent(pack);
  if (problems.isNotEmpty) throw InvalidContent(problems);
  final doc = contentReview(pack, seed: seed);
  if (out == null) {
    stdout.write(doc);
  } else {
    File(out).writeAsStringSync(doc);
  }
}

/// The review document for [pack], sampled with `SimRng(seed)`.
String contentReview(ContentPack pack, {int seed = 1}) {
  final rng = SimRng(seed);
  final b = StringBuffer()
    ..writeln('# Content review (seed $seed)')
    ..writeln()
    ..writeln(
      'Tick a Codex box once the entry and its sources are checked, then '
      'set its `reviewed` to true in assets/content/codex.json.',
    );
  _codex(b, pack);
  _archetypes(
    b,
    pack,
    spread(rng, pack.archetypes, (a) => a.tiers, reviewArchetypes),
  );
  _events(b, spread(rng, pack.events, (e) => e.tiers, reviewEvents));
  _secrets(b, spread(rng, pack.secrets, (s) => s.tiers, reviewSecrets));
  return b.toString();
}

/// Up to [n] distinct [items] drawn with [rng], shared as evenly as can be
/// over the tiers any item is in (lower tiers take the remainder), in tier
/// order.
List<T> spread<T>(
  SimRng rng,
  List<T> items,
  List<int> Function(T) tiersOf,
  int n,
) {
  final tiers = {for (final x in items) ...tiersOf(x)}.toList()..sort();
  final picked = <T>[];
  for (final (i, tier) in tiers.indexed) {
    final quota = n ~/ tiers.length + (i < n % tiers.length ? 1 : 0);
    final pool = [
      for (final x in items)
        if (tiersOf(x).contains(tier) && !picked.contains(x)) x,
    ];
    picked.addAll(rng.sample(pool, quota));
  }
  return picked;
}

String _tiers(List<int> tiers) => 'Tiers: ${tiers.join(', ')}';

/// The heading order of Codex triggers: log kinds, then ending titles, then
/// anything else as found.
int _triggerRank(String trigger) {
  final order = [
    ...logKindNames,
    for (final t in endingTitleNames) '$codexEndingTrigger$t',
  ];
  final i = order.indexOf(trigger);
  return i == -1 ? order.length : i;
}

void _codex(StringBuffer b, ContentPack pack) {
  final byTrigger = <String, List<CodexEntry>>{};
  for (final e in pack.codex) {
    (byTrigger[e.trigger] ??= []).add(e);
  }
  final triggers = byTrigger.keys.toList()
    ..sort((a, x) => _triggerRank(a).compareTo(_triggerRank(x)));
  final reviewed = pack.codex.where((e) => e.reviewed).length;
  b
    ..writeln()
    ..writeln('## Codex')
    ..writeln()
    ..writeln('${pack.codex.length} entries, $reviewed reviewed.');
  for (final t in triggers) {
    b
      ..writeln()
      ..writeln('### Trigger: `$t`');
    for (final e in byTrigger[t]!) {
      final conditions = [
        if (e.triggerClauseId case final id?) 'on clause `$id`',
        if (e.triggerTier case final tier?) 'only in the ${seatName(tier)}',
      ];
      b
        ..writeln()
        ..writeln('- [${e.reviewed ? 'x' : ' '}] **${e.title}** (`${e.id}`)');
      if (conditions.isNotEmpty) {
        b
          ..writeln()
          ..writeln('  Unlocks ${conditions.join(', ')}.');
      }
      b
        ..writeln()
        ..writeln('  ${e.body}')
        ..writeln()
        ..writeln('  Sources:')
        ..writeln();
      for (final src in e.sources) {
        b.writeln('  - <$src>');
      }
    }
  }
}

void _archetypes(StringBuffer b, ContentPack pack, List<Archetype> sample) {
  b
    ..writeln()
    ..writeln('## Archetypes')
    ..writeln()
    ..writeln('${sample.length} of ${pack.archetypes.length}, sampled.');
  for (final a in sample) {
    b
      ..writeln()
      ..writeln('### ${a.title} (`${a.id}`)')
      ..writeln()
      ..writeln(_tiers(a.tiers))
      ..writeln()
      ..writeln('Role: ${a.role}')
      ..writeln()
      ..writeln('Voice style: ${a.voiceStyle ?? '(none; the title stands in)'}')
      ..writeln()
      ..writeln(
        'Names: ${[for (final n in a.namePool) '${n.name} (${n.voice})'].join(', ')}',
      )
      ..writeln()
      ..writeln('Bios:')
      ..writeln();
    for (final bio in a.bioPool) {
      b.writeln('- $bio');
    }
    final lines = pack.lines.archetypeOverrides[a.id] ?? const {};
    if (lines.isEmpty) continue;
    b
      ..writeln()
      ..writeln('Lines:')
      ..writeln();
    for (final MapEntry(key: key, value: templates) in lines.entries) {
      b.writeln('- `$key`');
      for (final line in templates) {
        b.writeln('  - $line');
      }
    }
  }
}

void _events(StringBuffer b, List<EventDef> sample) {
  b
    ..writeln()
    ..writeln('## Events');
  for (final e in sample) {
    b
      ..writeln()
      ..writeln('### ${e.title} (`${e.id}`)')
      ..writeln()
      ..writeln(_tiers(e.tiers))
      ..writeln()
      ..writeln(e.text);
  }
}

void _secrets(StringBuffer b, List<SecretDef> sample) {
  b
    ..writeln()
    ..writeln('## Secrets');
  for (final s in sample) {
    b
      ..writeln()
      ..writeln('### `${s.id}` (severity ${s.severity})')
      ..writeln()
      ..writeln(_tiers(s.tiers))
      ..writeln()
      ..writeln(s.text);
  }
}
