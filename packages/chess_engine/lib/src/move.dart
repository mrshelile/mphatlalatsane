import 'piece.dart';

/// Squares are indexed 0..63. Index 0 = a8 (top-left), 63 = h1 (bottom-right).
class Move {
  const Move({
    required this.from,
    required this.to,
    this.promotion,
    this.isCastle = false,
    this.isEnPassant = false,
  });

  final int from;
  final int to;
  final PieceType? promotion;
  final bool isCastle;
  final bool isEnPassant;

  @override
  bool operator ==(Object other) =>
      other is Move &&
      other.from == from &&
      other.to == to &&
      other.promotion == promotion;

  @override
  int get hashCode => Object.hash(from, to, promotion);

  @override
  String toString() => '${squareName(from)}${squareName(to)}';
}

String squareName(int sq) => '${'abcdefgh'[sq % 8]}${8 - sq ~/ 8}';
