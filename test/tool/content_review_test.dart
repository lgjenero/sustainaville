import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sustainaville/sim/content/content_loader.dart';

import '../../tool/content_review.dart';

void main() {
  final pack = parseContent({
    for (final f in contentFileNames)
      '$f.json': File('assets/content/$f.json').readAsStringSync(),
  });
  final review = contentReview(pack);

  /// The lines of [review]'s section headed `## [name]`.
  List<String> section(String doc, String name) {
    final lines = doc.split('\n');
    final start = lines.indexOf('## $name');
    expect(start, isNot(-1), reason: name);
    final end = lines.indexWhere((l) => l.startsWith('## '), start + 1);
    return lines.sublist(start + 1, end == -1 ? null : end);
  }

  test('has the Codex, archetype, event and secret sections in order', () {
    final heads = [
      for (final l in review.split('\n'))
        if (l.startsWith('## ')) l,
    ];
    expect(heads, ['## Codex', '## Archetypes', '## Events', '## Secrets']);
  });

  test('lists every Codex entry once, with a reviewed box and its sources', () {
    final codex = section(review, 'Codex').join('\n');
    for (final e in pack.codex) {
      final box = e.reviewed ? '- [x]' : '- [ ]';
      expect(
        RegExp(
          '^${RegExp.escape('$box **${e.title}** (`${e.id}`)')}',
          multiLine: true,
        ).allMatches(codex),
        hasLength(1),
        reason: e.id,
      );
      expect(codex, contains(e.body), reason: e.id);
      for (final src in e.sources) {
        expect(codex, contains('<$src>'), reason: e.id);
      }
    }
  });

  test('groups Codex entries under their trigger', () {
    final lines = section(review, 'Codex');
    for (final e in pack.codex) {
      final at = lines.indexWhere((l) => l.contains('(`${e.id}`)'));
      final head = lines.sublist(0, at).lastWhere((l) => l.startsWith('### '));
      expect(head, '### Trigger: `${e.trigger}`', reason: e.id);
    }
    final heads = lines.where((l) => l.startsWith('### ')).toList();
    expect(heads.toSet(), hasLength(heads.length));
  });

  test('ticks the box of a reviewed entry', () {
    final e = pack.codex.first;
    final doc = contentReview(
      pack.copyWith(codex: [e.copyWith(reviewed: true)]),
    );
    expect(doc, contains('- [x] **${e.title}** (`${e.id}`)'));
    expect(doc, isNot(contains('- [ ]')));
  });

  test('samples 12 archetypes, 12 events and 6 secrets over the tiers', () {
    int count(String name) =>
        section(review, name).where((l) => l.startsWith('### ')).length;
    expect(count('Archetypes'), 12);
    expect(count('Events'), 12);
    expect(count('Secrets'), 6);

    Set<int> tiersOf(String name) => {
      for (final l in section(review, name))
        if (l.startsWith('Tiers: '))
          ...l.substring(7).split(', ').map(int.parse),
    };
    expect(tiersOf('Archetypes'), {1, 2, 3});
    expect(tiersOf('Events'), {1, 2, 3});
    expect(tiersOf('Secrets'), {2, 3});
  });

  test('the sample is the same for the same seed', () {
    expect(contentReview(pack), review);
    expect(contentReview(pack, seed: 7), contentReview(pack, seed: 7));
    expect(contentReview(pack, seed: 7), isNot(review));
  });

  test('an archetype shows its bios, voice style and lines', () {
    final arch = section(review, 'Archetypes').join('\n');
    final shown = [
      for (final a in pack.archetypes)
        if (arch.contains('(`${a.id}`)')) a,
    ];
    expect(shown, hasLength(12));
    for (final a in shown) {
      for (final b in a.bioPool) {
        expect(arch, contains(b), reason: a.id);
      }
      if (a.voiceStyle case final v?) expect(arch, contains(v));
      for (final x
          in pack.lines.archetypeOverrides[a.id]?.values ??
              const <List<String>>[]) {
        for (final line in x) {
          expect(arch, contains(line), reason: a.id);
        }
      }
    }
  });

  test('main writes the review to --out', () async {
    final dir = await Directory.systemTemp.createTemp('content_review');
    addTearDown(() => dir.delete(recursive: true));
    final out = '${dir.path}/review.md';
    runContentReview(['--out', out, '--seed', '3']);
    expect(File(out).readAsStringSync(), contentReview(pack, seed: 3));
  });

  test('invalid content stops the review with its problems', () async {
    final dir = await Directory.systemTemp.createTemp('content_review');
    addTearDown(() => dir.delete(recursive: true));
    final content = Directory('${dir.path}/content')..createSync();
    for (final f in contentFileNames) {
      File('assets/content/$f.json').copySync('${content.path}/$f.json');
    }
    final codex = File('${content.path}/codex.json');
    codex.writeAsStringSync(
      codex.readAsStringSync().replaceFirst('"https://', '"ftp://'),
    );
    final out = '${dir.path}/review.md';

    expect(
      () => runContentReview(['--out', out], contentDir: content.path),
      throwsA(
        isA<InvalidContent>().having((e) => e.problems, 'problems', isNotEmpty),
      ),
    );
    expect(File(out).existsSync(), isFalse);
  });
}
