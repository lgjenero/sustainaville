import 'package:freezed_annotation/freezed_annotation.dart';

part 'world.freezed.dart';
part 'world.g.dart';

enum Stat { emissions, airWater, nature, jobs, costOfLiving }

const sustainabilityStats = [Stat.emissions, Stat.airWater, Stat.nature];
const lowerIsBetter = {Stat.emissions, Stat.costOfLiving};

@freezed
abstract class WorldStats with _$WorldStats {
  const WorldStats._();

  const factory WorldStats({
    required double emissions,
    required double airWater,
    required double nature,
    required double jobs,
    required double costOfLiving,
  }) = _WorldStats;

  factory WorldStats.fromJson(Map<String, dynamic> json) =>
      _$WorldStatsFromJson(json);

  double operator [](Stat s) => switch (s) {
        Stat.emissions => emissions,
        Stat.airWater => airWater,
        Stat.nature => nature,
        Stat.jobs => jobs,
        Stat.costOfLiving => costOfLiving,
      };

  /// Adds [deltas] to the stats, clamping each to 0..100.
  WorldStats apply(Map<Stat, double> deltas) {
    double v(Stat s) => (this[s] + (deltas[s] ?? 0)).clamp(0.0, 100.0);
    return WorldStats(
      emissions: v(Stat.emissions),
      airWater: v(Stat.airWater),
      nature: v(Stat.nature),
      jobs: v(Stat.jobs),
      costOfLiving: v(Stat.costOfLiving),
    );
  }
}
