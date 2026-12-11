import 'bots.dart';
import 'content/content.dart';
import 'engine.dart';
import 'model/action.dart';
import 'model/career.dart';
import 'rng.dart';
import 'rules/ending.dart';
import 'rules/run_generator.dart';

/// Outcome of [runSweep] for one bot.
class SweepReport {
  SweepReport({
    required this.endings,
    required this.scores,
    required this.actions,
    required this.tierReached,
    required this.titles,
    required this.disgracedAtTier,
    required this.won,
    required this.codexUnlocks,
    required this.organised,
    required this.careerEndings,
    required this.funders,
    required this.dealStories,
    required this.dealsExposed,
  });

  final Map<Ending, int> endings;

  /// Final scores in seed order, like [careerEndings]: two sweeps of the
  /// same seeds can be compared career by career.
  final List<double> scores;

  /// How each career ended, in seed order.
  final List<Ending> careerEndings;

  /// Careers in which at least one place organised.
  final int organised;

  /// Action-spending choices made (meet, fundraise, goPublic, dig, leak,
  /// draft) by kind.
  final Map<String, int> actions;

  /// Careers by the highest tier they reached (1..3); a career stopped at a
  /// promotion by `maxTier` counts as reaching the next tier.
  final Map<int, int> tierReached;

  /// Careers by [careerEndingTitle].
  final Map<EndingTitle, int> titles;

  /// Disgraced careers by the tier they fell at.
  final Map<int, int> disgracedAtTier;

  /// Careers won ([careerWon]).
  final int won;

  /// Careers by each Codex id they unlocked; ids no career unlocked are
  /// absent.
  final Map<String, int> codexUnlocks;

  /// The player's passed bills by who paid for them: a tax's id, `deal` for
  /// any donor, `nobody` for a bill the pot covered alone.
  final Map<String, int> funders;

  /// Stories published about a deal the player made, by the tier they broke
  /// at.
  final Map<int, int> dealStories;

  /// Careers in which at least one such story broke.
  final int dealsExposed;

  /// Share of the action-spending choices that were goPublic.
  double get goPublicShare {
    final total = actions.values.fold<int>(0, (a, b) => a + b);
    return total == 0 ? 0 : (actions['goPublic'] ?? 0) / total;
  }

  int get careers => scores.length;
  double _share(int n) => careers == 0 ? 0 : n / careers;
  double rate(Ending e) => _share(endings[e] ?? 0);

  /// Share of careers that reached [tier] or beyond.
  double reachedRate(int tier) => _share(
    tierReached.entries
        .where((e) => e.key >= tier)
        .fold<int>(0, (a, e) => a + e.value),
  );

  /// Share of careers promoted out of tier 1 (the M1 "promoted" column).
  double get promotionRate => reachedRate(2);
  double get completedRate => rate(Ending.completed);
  double get careerWonRate => _share(won);
  double get disgraceRate => rate(Ending.disgraced);
  double get organisedRate => _share(organised);
  double disgraceRateAt(int tier) => _share(disgracedAtTier[tier] ?? 0);
  double titleRate(EndingTitle t) => _share(titles[t] ?? 0);
  double get meanScore =>
      careers == 0 ? 0 : scores.reduce((a, b) => a + b) / careers;
  double get medianScore {
    if (careers == 0) return 0;
    final sorted = [...scores]..sort();
    final mid = careers ~/ 2;
    return careers.isOdd ? sorted[mid] : (sorted[mid - 1] + sorted[mid]) / 2;
  }

  static String _pct(double x) => '${(x * 100).toStringAsFixed(1)}%';

  /// Markdown header for [toRow].
  static const tableHeader =
      '| bot | to tier 2 | to tier 3 | completed | won | disgraced '
      '| organised | mean final score |\n|---|---|---|---|---|---|---|---|';

  /// One markdown row: promoted to tier 2, to tier 3, completed, won,
  /// disgraced, a place organised, mean final score.
  String toRow(String name) =>
      '| $name | ${_pct(reachedRate(2))} | ${_pct(reachedRate(3))} '
      '| ${_pct(completedRate)} | ${_pct(careerWonRate)} '
      '| ${_pct(disgraceRate)} | ${_pct(organisedRate)} '
      '| ${meanScore.toStringAsFixed(1)} |';

  /// Each payer's share of the player's passed bills, the largest first.
  String _paid() {
    final total = funders.values.fold<int>(0, (a, b) => a + b);
    final ids = funders.keys.toList()
      ..sort((a, b) => funders[b]!.compareTo(funders[a]!));
    return [for (final id in ids) '$id ${_pct(funders[id]! / total)}']
        .join(', ');
  }

  /// Everything, one item a line.
  String toTable(String name) {
    return [
      '$name ($careers careers)',
      '  to tier 2 ${_pct(reachedRate(2))}  to tier 3 ${_pct(reachedRate(3))}'
          '  completed ${_pct(completedRate)}  won ${_pct(careerWonRate)}',
      '  votedOut  ${_pct(rate(Ending.votedOut))}',
      '  disgraced ${_pct(disgraceRate)} (by tier: '
          '${[for (var t = 1; t <= 3; t++) _pct(disgraceRateAt(t))].join(' / ')})',
      '  titles    ${[for (final t in EndingTitle.values) '${t.name} ${_pct(titleRate(t))}'].join(', ')}',
      '  finalScore mean ${meanScore.toStringAsFixed(1)}'
          ' median ${medianScore.toStringAsFixed(1)}',
      '  organised ${_pct(organisedRate)}',
      '  goPublic  ${_pct(goPublicShare)} of actions',
      '  paid      ${_paid()}',
      '  exposed   ${_pct(_share(dealsExposed))} of careers; deal stories by '
          'tier ${[for (var t = 1; t <= 3; t++) dealStories[t] ?? 0].join(' / ')}',
    ].join('\n');
  }
}

/// Plays [careers] careers (seeds `seedBase` onward) with a fresh bot from
/// [bot] each, through every tier up to [maxTier], and tallies endings,
/// tiers reached, titles and final scores. A career that wins the election
/// of [maxTier] below tier 3 stops at the promotion and counts as
/// `Ending.promoted`, scored by that tier's score: `maxTier: 1` is the M1
/// tier-1 sweep. Every career plays as [backgroundId].
SweepReport runSweep(
  ContentPack c,
  Bot Function() bot,
  int careers,
  int seedBase, {
  int maxTier = 3,
  String backgroundId = defaultBackgroundId,
}) {
  final endings = <Ending, int>{};
  final scores = <double>[];
  final actions = <String, int>{};
  final reached = <int, int>{};
  final titles = <EndingTitle, int>{};
  final disgraced = <int, int>{};
  final codex = <String, int>{};
  final careerEndings = <Ending>[];
  final funders = <String, int>{};
  var won = 0;
  var organised = 0;
  final dealStories = <int, int>{};
  var dealsExposed = 0;
  for (var i = 0; i < careers; i++) {
    final seed = seedBase + i;
    var s = generateCareer(content: c, seed: seed, backgroundId: backgroundId);
    final b = bot();
    final rng = SimRng(seed ^ 0x5DEECE66D);
    while (s.phase != WeekPhase.ended &&
        !(s.phase == WeekPhase.promotion && s.tier >= maxTier)) {
      final a = b.choose(s, c, rng);
      final kind = switch (a) {
        Meet() => 'meet',
        Fundraise() => 'fundraise',
        GoPublic() => 'goPublic',
        Dig() => 'dig',
        Leak() => 'leak',
        Draft() => 'draft',
        _ => null,
      };
      if (kind != null) actions[kind] = (actions[kind] ?? 0) + 1;
      s = reduce(s, c, a);
    }
    if (s.phase == WeekPhase.promotion) {
      s = s.copyWith(ending: Ending.promoted, finalScore: s.tierScores.last);
    }
    final ending = s.ending!;
    careerEndings.add(ending);
    endings[ending] = (endings[ending] ?? 0) + 1;
    final tier = s.phase == WeekPhase.promotion ? s.tier + 1 : s.tier;
    reached[tier] = (reached[tier] ?? 0) + 1;
    if (ending == Ending.disgraced) {
      disgraced[s.tier] = (disgraced[s.tier] ?? 0) + 1;
    }
    final title = careerEndingTitle(s, c)!;
    titles[title] = (titles[title] ?? 0) + 1;
    if (careerWon(s, c)) won++;
    if (s.log.any((e) => e.kind == LogKind.placeOrganised)) organised++;
    for (final id in s.codexUnlocked) {
      codex[id] = (codex[id] ?? 0) + 1;
    }
    _countFunders(s, funders);
    final deals = {
      for (final e in s.evidence)
        if (e.kind == LogKind.corporateDeal.name) e.id,
    };
    final broke = s.scandals.where((x) => deals.contains(x.evidenceId));
    if (broke.isNotEmpty) dealsExposed++;
    for (final x in broke) {
      dealStories[x.tier] = (dealStories[x.tier] ?? 0) + 1;
    }
    scores.add(s.finalScore!);
  }
  return SweepReport(
    endings: endings,
    scores: scores,
    actions: actions,
    tierReached: reached,
    titles: titles,
    disgracedAtTier: disgraced,
    won: won,
    codexUnlocks: codex,
    organised: organised,
    careerEndings: careerEndings,
    funders: funders,
    dealStories: dealStories,
    dealsExposed: dealsExposed,
  );
}

/// Adds who paid for each bill the player passed in [s] to [funders].
void _countFunders(CareerState s, Map<String, int> funders) {
  void count(String id) => funders[id] = (funders[id] ?? 0) + 1;
  final paid = <String>{};
  for (final e in s.log) {
    if (e.kind == LogKind.taxed) {
      count(e.data['funderId'] as String);
    } else if (e.kind == LogKind.corporateDeal) {
      count('deal');
    } else {
      continue;
    }
    paid.add(e.billId!);
  }
  for (final bill in s.passedBills) {
    if (bill.sponsor == 'player' && !paid.contains(bill.id)) count('nobody');
  }
}
