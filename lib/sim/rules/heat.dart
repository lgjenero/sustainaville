/// The fuzzy band the player sees in place of heat (never a number,
/// spec §4.7).
enum HeatBand { cool, warm, hot, burning }

/// The band [heat] (0..100) shows as.
HeatBand heatBandOf(int heat) {
  if (heat < 25) return HeatBand.cool;
  if (heat < 50) return HeatBand.warm;
  if (heat < 75) return HeatBand.hot;
  return HeatBand.burning;
}
