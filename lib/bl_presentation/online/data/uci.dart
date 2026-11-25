import 'package:chess_engine/chess_engine.dart';

String onlineMoveToUci(Move move) {
  final promotion = switch (move.promotion) {
    PieceType.queen => 'q',
    PieceType.rook => 'r',
    PieceType.bishop => 'b',
    PieceType.knight => 'n',
    null => '',
    PieceType.king || PieceType.pawn => throw ArgumentError.value(
      move.promotion,
      'move.promotion',
      'A promotion must be to a queen, rook, bishop, or knight.',
    ),
  };
  return '${squareName(move.from)}${squareName(move.to)}$promotion';
}
