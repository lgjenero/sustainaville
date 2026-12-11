// Balance sweep: plays careers through all three tiers with scripted bots
// and prints one table row per bot, then each bot's details, for each
// background asked for (the activist by default), then how many careers
// unlocked each Codex entry.
//
//   fvm dart run tool/sim_sweep.dart --careers 2000 --bot all [--seed 1000]
//       [--max-tier 3] [--background <id>|all]
//
// `--background` takes a background id from backgrounds.json or `all`.
//
// `--max-tier 1` stops each career at its first promotion: the M1 tier-1
// sweep.
//
// `dirty` cheats recklessly; `opportunist` only when one vote short, or when
// short of public money with its heat cool and few deals made, and is the one
// that shows whether dirt pays. Each bot's details end with who paid for the
// bills it passed.
//
// `clean-deals` is the clean bot taking every deal when short: against `clean`
// it shows what deals alone bring and cost.
//
// `dirty-fair` is the dirty bot siting pollution where it does least harm:
// the same seeds as `dirty`, so the two differ only in where things go.
import 'dart:io';

import 'package:sustainaville/sim/bots.dart';
import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/content/content_loader.dart';
import 'package:sustainaville/sim/sweep.dart';

final _bots = <String, Bot Function()>{
  'clean': CleanBot.new,
  'clean-deals': HonestDealsBot.new,
  'clean-quiet': () => CleanBot(goPublic: false),
  'dirty': DirtyBot.new,
  'dirty-fair': () => DirtyBot(site: SitePolicy.leastHarm),
  'opportunist': OpportunistBot.new,
  'random': RandomBot.new,
};

void main(List<String> args) {
  var careers = 2000;
  var which = 'all';
  var seed = 1000;
  var maxTier = 3;
  var background = defaultBackgroundId;
  for (var i = 0; i < args.length; i += 2) {
    if (i + 1 >= args.length) {
      stderr.writeln('${args[i]} needs a value');
      exit(64);
    }
    switch (args[i]) {
      case '--careers':
        careers = int.parse(args[i + 1]);
      case '--bot':
        which = args[i + 1];
      case '--seed':
        seed = int.parse(args[i + 1]);
      case '--max-tier':
        maxTier = int.parse(args[i + 1]);
      case '--background':
        background = args[i + 1];
      default:
        stderr.writeln('unknown option ${args[i]}');
        exit(64);
    }
  }
  if (which != 'all' && !_bots.containsKey(which)) {
    stderr.writeln('--bot must be all or one of ${_bots.keys.join(', ')}');
    exit(64);
  }
  final pack = parseContent({
    for (final f in contentFileNames)
      '$f.json': File('assets/content/$f.json').readAsStringSync(),
  });
  final ids = [for (final b in pack.backgrounds) b.id];
  if (background != 'all' && !ids.contains(background)) {
    stderr.writeln('--background must be all or one of ${ids.join(', ')}');
    exit(64);
  }
  final codex = <String, int>{for (final e in pack.codex) e.id: 0};
  for (final bg in background == 'all' ? ids : [background]) {
    final rows = <String>[];
    final details = <String>[];
    for (final MapEntry(key: name, value: make) in _bots.entries) {
      if (which != 'all' && which != name) continue;
      final watch = Stopwatch()..start();
      final report = runSweep(
        pack,
        make,
        careers,
        seed,
        maxTier: maxTier,
        backgroundId: bg,
      );
      report.codexUnlocks.forEach((id, n) => codex[id] = codex[id]! + n);
      rows.add(report.toRow(name));
      details
        ..add(report.toTable(name))
        ..add('  (${watch.elapsedMilliseconds} ms)');
    }
    stdout
      ..writeln(
        '$bg: $careers careers per bot, seeds $seed.., max tier $maxTier',
      )
      ..writeln()
      ..writeln(SweepReport.tableHeader)
      ..writeln(rows.join('\n'))
      ..writeln()
      ..writeln(details.join('\n'))
      ..writeln();
  }
  stdout.writeln('Codex unlocks (careers), every background and bot swept:');
  for (final MapEntry(key: id, value: n) in codex.entries) {
    stdout.writeln('  $id $n');
  }
}
