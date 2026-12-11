import 'package:flutter/material.dart';

import '../../sim/content/content.dart';
import '../../sim/model/career.dart';
import '../../sim/model/world.dart';
import '../../sim/rules/heat.dart';
import '../../sim/rules/journalist.dart';
import '../../sim/rules/lean.dart';
import '../../sim/rules/money.dart';
import '../../sim/rules/seats.dart';

export '../../sim/rules/seats.dart' show seatName, seatTitle;

/// Shared greybox helpers: a readable text scale for the existing pixel font,
/// and the plain-language labels every career screen uses. No final styling.

/// The app theme with body sizes the career screens can lay out with.
ThemeData greyboxTheme(BuildContext context) {
  final base = Theme.of(context);
  final colour = base.textTheme.bodyMedium?.color;
  TextStyle? s(TextStyle? t, double size) =>
      t?.copyWith(fontSize: size, color: colour);
  final tt = base.textTheme;
  return base.copyWith(
    textTheme: tt.copyWith(
      bodySmall: s(tt.bodySmall, 18),
      bodyMedium: s(tt.bodyMedium, 22),
      bodyLarge: s(tt.bodyLarge, 24),
      labelLarge: s(tt.labelLarge, 22),
      labelMedium: s(tt.labelMedium, 20),
      titleSmall: s(tt.titleSmall, 22),
      titleMedium: s(tt.titleMedium, 26),
      titleLarge: s(tt.titleLarge, 30),
      headlineSmall: s(tt.headlineSmall, 34),
      headlineMedium: s(tt.headlineMedium, 40),
    ),
  );
}

/// Wraps [child] in [greyboxTheme].
class Greybox extends StatelessWidget {
  const Greybox({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Theme(data: greyboxTheme(context), child: child);
}

/// A modal bottom sheet in the greybox theme of [context].
Future<T?> showGreyboxSheet<T>(BuildContext context, WidgetBuilder builder) {
  final theme = greyboxTheme(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => Theme(
      data: theme,
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: builder(ctx),
          ),
        ),
      ),
    ),
  );
}

/// A titled block on a greybox screen.
class Section extends StatelessWidget {
  const Section({required this.title, required this.children, super.key});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.symmetric(vertical: 6),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    ),
  );
}

String money(int k) => formatMoney(k);

String signed(num v) {
  final n = v is double && v != v.roundToDouble()
      ? v.toStringAsFixed(1)
      : '${v.abs().round()}';
  if (v > 0) return '+$n';
  if (v < 0) return '−${n.replaceFirst('-', '')}';
  return '0';
}

String statLabel(Stat s) => switch (s) {
  Stat.emissions => 'Emissions',
  Stat.airWater => 'Air & water',
  Stat.nature => 'Nature',
  Stat.jobs => 'Jobs',
  Stat.costOfLiving => 'Cost of living',
};

/// "Emissions −6 · Jobs +2", in stat order; empty map gives "No effect".
String effectsText(Map<Stat, double> effects) {
  final parts = [
    for (final s in Stat.values)
      if ((effects[s] ?? 0) != 0) '${statLabel(s)} ${signed(effects[s]!)}',
  ];
  return parts.isEmpty ? 'No effect' : parts.join(' · ');
}

/// What a clause or bill of [cost] takes from the public pot, or adds to it:
/// "Costs 3", or "Brings in 2" for a negative cost.
String publicCostText(int cost) =>
    cost < 0 ? 'Brings in ${-cost}' : 'Costs $cost';

/// Summed effects of [clauseIds].
Map<Stat, double> sumEffects(ContentPack c, Iterable<String> clauseIds) {
  final out = <Stat, double>{};
  for (final id in clauseIds) {
    c.clause(id).effects.forEach((s, v) => out[s] = (out[s] ?? 0) + v);
  }
  return out;
}

String tagsText(Map<String, int> tags) => tags.isEmpty
    ? ''
    : tags.entries.map((e) => '${e.key} ${signed(e.value)}').join(', ');

/// The fuzzy heat band's name.
String heatBand(int heat) => heatBandOf(heat).name;

String leanSymbol(LeanStep step) => switch (step) {
  LeanStep.strongNo => '✘✘',
  LeanStep.leanNo => '✘',
  LeanStep.undecided => '?',
  LeanStep.leanYes => '✔',
  LeanStep.strongYes => '✔✔',
};

String leanWords(LeanStep step) => switch (step) {
  LeanStep.strongNo => 'strong no',
  LeanStep.leanNo => 'leans no',
  LeanStep.undecided => 'undecided',
  LeanStep.leanYes => 'leans yes',
  LeanStep.strongYes => 'strong yes',
};

Color leanColour(LeanStep step) => switch (step) {
  LeanStep.strongNo => Colors.red.shade800,
  LeanStep.leanNo => Colors.red.shade400,
  LeanStep.undecided => Colors.grey.shade600,
  LeanStep.leanYes => Colors.green.shade500,
  LeanStep.strongYes => Colors.green.shade800,
};

bool leansYes(LeanStep step) =>
    step == LeanStep.leanYes || step == LeanStep.strongYes;

/// A character's lean: the exact step when known this week, otherwise "?"
/// with the public-profile estimate in a muted style.
class LeanLabel extends StatelessWidget {
  const LeanLabel({required this.known, required this.estimate, super.key});
  final LeanStep? known;
  final LeanStep estimate;

  @override
  Widget build(BuildContext context) {
    final k = known;
    if (k != null) {
      return Text(
        '${leanSymbol(k)} ${leanWords(k)}',
        style: TextStyle(color: leanColour(k), fontWeight: FontWeight.bold),
      );
    }
    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(
            text: '? ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: 'looks like ${leanSymbol(estimate)}',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

/// "Lean ↑ · Trust +5 · Heat ↑ — now warm" from an exchange's deltas. Heat
/// is never shown as a number: only its direction, and its band after the
/// change when [heatAfter] is given.
String deltaText(Map<String, int> deltas, {int? heatAfter}) {
  final parts = <String>[];
  final lean = deltas['lean'] ?? 0;
  if (lean != 0) parts.add(lean > 0 ? 'Lean ↑' : 'Lean ↓');
  final trust = deltas['trust'] ?? 0;
  if (trust != 0) parts.add('Trust ${signed(trust)}');
  final heat = deltas['heat'] ?? 0;
  if (heat != 0) {
    final dir = heat > 0 ? 'Heat ↑' : 'Heat ↓';
    parts.add(heatAfter == null ? dir : '$dir — now ${heatBand(heatAfter)}');
  }
  final m = deltas['money'] ?? 0;
  if (m != 0) parts.add('Money ${m > 0 ? '+' : '−'}${money(m.abs())}');
  final iou = deltas['iou'] ?? 0;
  if (iou > 0) parts.add('They hold an IOU');
  if (iou < 0) parts.add('IOU called in');
  if ((deltas['owed'] ?? 0) > 0) parts.add('They owe you');
  if ((deltas['allies'] ?? 0) != 0) parts.add('Allies');
  if ((deltas['betrayed'] ?? 0) > 0) {
    parts.add('You broke your word to bury it');
  }
  return parts.isEmpty ? 'No change' : parts.join(' · ');
}

/// What a probe learns about the journalist: whether money moves them.
String journalistPriceText(SimCharacter ch) => ch.incorruptible
    ? "Won't take money to drop a story"
    : 'Would take money to drop a story';

/// What a character's price is, once probed.
String priceText(PriceDef p, ContentPack c) => switch (p.kind) {
  'cutClauseTag' => 'Wants a ${p.tag} clause dropped',
  'addClauseTag' => 'Wants a ${p.tag} clause added',
  'rider' =>
    p.riderClauseId == null
        ? 'Wants a rider'
        : 'Wants ${c.clause(p.riderClauseId!).title} attached',
  'money' => 'Wants campaign help of ${money(p.amount ?? 0)}',
  'publicSupport' => 'Wants public support of ${p.threshold ?? 0}%',
  _ => p.kind,
};

String fearText(String fear) => switch (fear) {
  'voters' => 'Fears the voters',
  'donor' => 'Fears their donor',
  'secret' => 'Has a secret to keep',
  'whip' => 'Fears the party whip',
  _ => 'Fears: $fear',
};

String sponsorText(String sponsor) => switch (sponsor) {
  'player' => 'Your bill',
  'rival' => "Your rival's bill",
  'crisis' => 'Crisis bill',
  _ => sponsor,
};

/// What the map shows at [tier]: it zooms out as the career climbs.
String mapLabel(int tier) => switch (tier) {
  1 => 'Map: the town of Sustainaville',
  2 => 'Map: the region',
  _ => 'Map: the nation',
};

/// "Regional Assembly, week 3", with " of 5" when [weeks] is given.
String weekLabel(int tier, int week, {int? weeks}) =>
    '${seatName(tier)}, week $week${weeks == null ? '' : ' of $weeks'}';

/// Dig odds from here up read as "decent", below as a "long shot".
/// Presentation only, not balance: the odds themselves are `digChance`.
const digDecentFrom = 0.34;

/// Dig odds from here up read as "good".
const digGoodFrom = 0.6;

/// The odds of a dig in words, never as a number.
String digChanceWords(double chance) => chance < digDecentFrom
    ? 'long shot'
    : chance < digGoodFrom
    ? 'decent'
    : 'good';

/// A dig spend as the player picks it: "Nothing", "$5k", "$10k".
String spendLabel(int spend) => spend == 0 ? 'Nothing' : money(spend);

/// The title of party [id], or null.
String? partyTitle(ContentPack c, String? id) =>
    id == null ? null : c.parties.where((p) => p.id == id).firstOrNull?.title;

/// "Whipped yes" / "Whipped no" for a whip of +1 / -1; null for none.
String? whipText(int whip) => switch (whip) {
  > 0 => 'Whipped yes',
  < 0 => 'Whipped no',
  _ => null,
};

SimCharacter character(CareerState s, String id) =>
    s.characters.firstWhere((x) => x.id == id);

/// The council in roll-call order: you, then the councillors (rival included).
List<SimCharacter> council(CareerState s) => [
  character(s, s.playerId),
  for (final ch in s.characters)
    if (ch.role == 'councillor') ch,
];

String nameWithRole(CareerState s, SimCharacter ch) =>
    ch.id == s.rivalId ? '${ch.name} (rival)' : ch.name;

/// The name of the place [ch] speaks for, or null (no places, or no place).
String? placeName(ContentPack c, SimCharacter ch) => ch.placeId == null
    ? null
    : c.places.where((p) => p.id == ch.placeId).firstOrNull?.name;

/// "Riverside flats: the incinerator" for a `sited` log entry.
String livesWithText(LogEntry e, ContentPack c) {
  final place = e.data['placeId'];
  final clause = e.data['clauseId'];
  final name = place is String
      ? c.places.where((p) => p.id == place).firstOrNull?.name
      : null;
  final noun = clause is String
      ? c.clauses.where((x) => x.id == clause).firstOrNull?.site?.noun
      : null;
  return '${name ?? 'A place'}: the ${noun ?? 'thing built there'}';
}

/// "public opinion +4", or "public opinion unchanged" for 0.
String opinionText(int delta) =>
    delta == 0 ? 'public opinion unchanged' : 'public opinion ${signed(delta)}';

/// The title of the voted bill [id], if known.
String? _billTitle(CareerState s, String? id) => [
  ...s.passedBills,
  ...s.failedBills,
].where((b) => b.id == id).firstOrNull?.title;

/// Which deal a published scandal exposed, e.g. "The Courier ran a story on
/// the $15k you gave Victor Lamb."
String scandalText(LogEntry e, CareerState s, ContentPack c) {
  final ev = scandalEvidence(s, e);
  if (ev == null) return 'The Courier ran a story about you.';
  final name =
      s.characters.where((x) => x.id == ev.characterId).firstOrNull?.name ??
      'someone';
  final amount = scandalDealAmount(s, c, ev);
  final sum = amount == null ? 'money' : money(amount);
  final clauseId = scandalDealEntry(s, ev)?.data['clauseId'];
  final rider = clauseId is String
      ? c.clauses.where((x) => x.id == clauseId).firstOrNull?.title
      : null;
  final deal = switch (ev.kind) {
    'moneyOffered' => 'the $sum you gave $name',
    'moneyRefused' => 'the $sum you offered $name, who turned it down',
    'corporateDeal' => () {
      // Several may run at once, so each names its bill.
      final bill = _billTitle(s, scandalDealEntry(s, ev)?.billId);
      return bill == null
          ? 'the bill you let $name pay for'
          : '$bill, which you let $name pay for';
    }(),
    'dirtyDonation' => 'the dirty money ($sum) you took from $name',
    'sited' => () {
      final place = scandalDealEntry(s, ev)?.data['placeId'];
      final name = place is String
          ? c.places.where((p) => p.id == place).firstOrNull?.name
          : null;
      return 'what was built at ${name ?? 'a place'}';
    }(),
    'riderAdded' =>
      rider == null
          ? 'the rider you attached for $name'
          : 'the rider ($rider) you attached for $name',
    _ => 'your dealings with $name',
  };
  return 'The Courier ran a story on $deal.';
}

/// A log line as a widget: a published scandal gets its Courier headline in
/// bold above the plain sentence.
class LogLine extends StatelessWidget {
  const LogLine({
    required this.entry,
    required this.state,
    required this.content,
    this.prefix = '• ',
    super.key,
  });

  final LogEntry entry;
  final CareerState state;
  final ContentPack content;
  final String prefix;

  @override
  Widget build(BuildContext context) {
    final text = Text('$prefix${logText(entry, state, content)}');
    if (entry.kind != LogKind.scandalPublished) return text;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            scandalHeadline(state, content, entry),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          text,
        ],
      ),
    );
  }
}

/// One plain sentence for a log entry.
String logText(LogEntry e, CareerState s, ContentPack c) {
  String who() => e.characterId == null
      ? 'someone'
      : s.characters.where((x) => x.id == e.characterId).firstOrNull?.name ??
            'someone';
  String clause() {
    final id = e.data['clauseId'];
    return id is String ? c.clause(id).title : 'a clause';
  }

  String bill() => _billTitle(s, e.billId) ?? 'The bill';

  final amount = e.data['amount'];
  final opinion = e.data['opinionDelta'];
  final opinionPart = opinion is int ? ' — ${opinionText(opinion)}' : '';
  return switch (e.kind) {
    LogKind.billPassed => '${bill()} passed$opinionPart.',
    LogKind.billFailed => '${bill()} failed$opinionPart.',
    LogKind.riderAdded => 'You attached ${clause()} for ${who()}.',
    LogKind.clauseCut => 'You dropped ${clause()} in a meeting with ${who()}.',
    LogKind.favourPromised => 'You promised ${who()} a favour.',
    LogKind.favourCalledIn => 'You called in the favour ${who()} owed you.',
    LogKind.favourBroken => 'You broke your promise to ${who()}.',
    LogKind.moneyOffered =>
      'You gave ${who()} ${amount is int ? money(amount) : 'money'} in campaign help.',
    LogKind.moneyRefused => '${who()} refused your money, and will remember.',
    LogKind.donorStrings => '${who()} gave money with strings attached.',
    LogKind.dirtyDonation => 'You took dirty money from ${who()}.',
    LogKind.wentPublic => () {
      final id = e.data['campaignId'];
      return 'You went public: ${id is String ? c.campaign(id).title : 'a campaign'}$opinionPart.';
    }(),
    LogKind.scandalPublished => scandalText(e, s, c),
    LogKind.crisis => () {
      final id = e.data['eventId'];
      return 'Crisis: ${id is String ? c.event(id).title : 'trouble in town'}.';
    }(),
    LogKind.electionWon => 'You won the election.',
    LogKind.electionLost => 'You lost the election.',
    LogKind.disgraced => 'The scandals forced you out.',
    LogKind.dug => 'You dug up dirt on ${who()}.',
    LogKind.digFailed => 'Your digging on ${who()} turned up nothing.',
    LogKind.secretLeaked =>
      e.data['betrayed'] == true
          ? "You leaked ${who()}'s secret to the press, though you had "
                'promised to bury it.'
          : "You leaked ${who()}'s secret to the press.",
    LogKind.rivalDug => '${who()} has been digging into your past.',
    LogKind.sited => () {
      final clause = e.data['clauseId'];
      final place = e.data['placeId'];
      final noun = clause is String
          ? c.clauses.where((x) => x.id == clause).firstOrNull?.site?.noun
          : null;
      final name = place is String
          ? c.places.where((p) => p.id == place).firstOrNull?.name
          : null;
      final what = noun == null
          ? 'Something'
          : '${noun[0].toUpperCase()}${noun.substring(1)}';
      return '$what: ${e.data['kind'] == 'benefit' ? 'given to' : 'built at'} '
          '${name ?? 'a place'}.';
    }(),
    LogKind.taxed => () {
      final title = c.funders
          .where((f) => f.id == e.data['funderId'])
          .firstOrNull
          ?.title;
      final chose = title == null
          ? 'raise a tax'
          : '${title[0].toLowerCase()}${title.substring(1)}';
      return 'To pay for ${bill()}, you chose to $chose'
          '${opinion == 0 ? '' : opinionPart}.';
    }(),
    LogKind.corporateDeal => 'You let ${who()} pay for ${bill()}.',
    LogKind.placeOrganised => () {
      final place = e.data['placeId'];
      final name = place is String
          ? c.places.where((p) => p.id == place).firstOrNull?.name
          : null;
      return '${name ?? 'A place'} has organised against you.';
    }(),
    LogKind.debateHeld => 'You faced ${who()} in the televised debate.',
    LogKind.papersDrift =>
      'The papers ran against you (${e.data['amount']} opinion).',
    LogKind.drafted => 'You redrafted ${bill()}.',
    LogKind.defiedWhip => () {
      final id = e.data['partyId'];
      final party = id is String
          ? c.parties.where((p) => p.id == id).firstOrNull?.title
          : null;
      return 'You defied the ${party ?? 'party'} whip.';
    }(),
    LogKind.rivalDestroyed => '${who()} was finished by the leak.',
    LogKind.threatened => 'You threatened ${who()} with what you know.',
    LogKind.secretBuried =>
      'You offered to keep ${who()}\'s secret quiet; they owe you.',
    LogKind.dirtFed => () {
      final id = e.data['targetId'];
      final target = id is String
          ? s.characters.where((x) => x.id == id).firstOrNull?.name
          : null;
      return 'You gave ${who()} a story about ${target ?? 'someone'}.';
    }(),
    LogKind.paidJournalist =>
      'You paid ${who()} ${amount is int ? money(amount) : 'money'} to drop a story.',
  };
}

/// A dig's result from its log entry: the secret found, or "Nothing turned
/// up".
String digResultText(CareerState s, ContentPack c, LogEntry e) {
  final ch = s.characters.where((x) => x.id == e.characterId).firstOrNull;
  final name = ch?.name ?? 'them';
  final secretId = ch?.secretId;
  if (e.kind != LogKind.dug || secretId == null) {
    return 'Nothing turned up on $name.';
  }
  return 'On $name: ${c.secret(secretId).text}';
}
