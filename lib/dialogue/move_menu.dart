import 'package:sustainaville/sim/content/content.dart';
import 'package:sustainaville/sim/model/career.dart';
import 'package:sustainaville/sim/model/move.dart';
import 'package:sustainaville/sim/rules/meeting.dart';
import 'package:sustainaville/sim/rules/move_labels.dart';

/// One numbered entry of the meeting's move menu: a chip and a classifier
/// option.
class MenuItem {
  const MenuItem({required this.n, required this.move, required this.label});

  /// 1-based; 0 is reserved for "none of these".
  final int n;
  final Move move;
  final String label;
}

/// The legal moves of the open meeting, numbered from 1, without `leave`
/// (its own chip and a code-matched phrase) and `outOfLine` (classifier
/// fallback only).
List<MenuItem> buildMoveMenu(CareerState s, ContentPack c) {
  final moves = [
    for (final m in legalMoves(s, c))
      if (m is! MoveLeave && m is! MoveOutOfLine) m,
  ];
  return [
    for (var i = 0; i < moves.length; i++)
      MenuItem(n: i + 1, move: moves[i], label: moveLabel(moves[i], s, c)),
  ];
}
