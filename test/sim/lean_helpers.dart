import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/rules/run_generator.dart';

/// Pack whose first two clauses have known tags / crisis tags.
ContentPack packWith(
  ContentPack base, {
  Map<String, int> tagsA = const {'jobs': 1},
  String? crisisA,
}) {
  final a = base.clauses[0].copyWith(tags: tagsA, crisisTag: crisisA);
  final b = base.clauses[1].copyWith(tags: const {}, crisisTag: null);
  return base.copyWith(clauses: [a, b, ...base.clauses.skip(2)]);
}

/// Career with a one-clause bill, and every voter neutral: empty agenda, zero
/// trust, a fear that is not 'voters'.
CareerState neutralState(ContentPack pack, {int publicSupport = 50}) {
  final s = generateCareer(content: pack, seed: 1);
  return s.copyWith(
    crisisTag: null,
    characters: [
      for (final c in s.characters)
        c.copyWith(agenda: {}, trust: 0, fear: 'money'),
    ],
    currentBill: Bill(
      id: 'b',
      templateId: 't',
      title: 'T',
      sponsor: 'player',
      clauseIds: [pack.clauses[0].id],
      publicSupport: publicSupport,
    ),
  );
}

List<String> voterIds(CareerState s) => [
  for (final c in s.characters)
    if (c.role == 'councillor' || c.id == s.rivalId) c.id,
];

CareerState editChar(
  CareerState s,
  String id,
  SimCharacter Function(SimCharacter) f,
) => s.copyWith(
  characters: [for (final c in s.characters) c.id == id ? f(c) : c],
);
