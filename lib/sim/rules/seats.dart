/// The seat the player holds at each tier, as players and characters say
/// it. The tier number itself is never shown.
library;

/// The chamber the player sits in at [tier].
String seatName(int tier) => switch (tier) {
  1 => 'Sustainaville Town Council',
  2 => 'Regional Assembly',
  _ => 'Climate Committee',
};

/// How characters address the player at [tier]: "Councillor", "Assembly
/// Member", "Committee Member".
String seatTitle(int tier) => switch (tier) {
  1 => 'Councillor',
  2 => 'Assembly Member',
  _ => 'Committee Member',
};
