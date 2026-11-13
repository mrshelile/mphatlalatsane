enum PieceColor {
  white,
  black;

  PieceColor get opposite => this == white ? black : white;
}

enum PieceType { king, queen, rook, bishop, knight, pawn }

class Piece {
  const Piece(this.type, this.color);

  final PieceType type;
  final PieceColor color;

  /// SAN letter (empty for pawns).
  String get letter => switch (type) {
        PieceType.king => 'K',
        PieceType.queen => 'Q',
        PieceType.rook => 'R',
        PieceType.bishop => 'B',
        PieceType.knight => 'N',
        PieceType.pawn => '',
      };

  /// Material value, used to sort captured pieces.
  int get value => switch (type) {
        PieceType.king => 0,
        PieceType.queen => 9,
        PieceType.rook => 5,
        PieceType.bishop => 3,
        PieceType.knight => 3,
        PieceType.pawn => 1,
      };

  @override
  bool operator ==(Object other) =>
      other is Piece && other.type == type && other.color == color;

  @override
  int get hashCode => Object.hash(type, color);

  @override
  String toString() => '${color.name} ${type.name}';
}
