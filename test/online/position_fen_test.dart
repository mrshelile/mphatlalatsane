import 'package:chess_engine/chess_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses all, partial, and absent castling rights', () {
    final all = Position.fromFen('r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1');
    final partial = Position.fromFen('r3k2r/8/8/8/8/8/8/R3K2R w Kq - 0 1');
    final none = Position.fromFen('r3k2r/8/8/8/8/8/8/R3K2R w - - 0 1');

    expect([
      all.whiteKingSide,
      all.whiteQueenSide,
      all.blackKingSide,
      all.blackQueenSide,
    ], everyElement(isTrue));
    expect(partial.whiteKingSide, isTrue);
    expect(partial.whiteQueenSide, isFalse);
    expect(partial.blackKingSide, isFalse);
    expect(partial.blackQueenSide, isTrue);
    expect([
      none.whiteKingSide,
      none.whiteQueenSide,
      none.blackKingSide,
      none.blackQueenSide,
    ], everyElement(isFalse));
  });

  test('parses en-passant coordinates and the absent marker', () {
    final available = Position.fromFen('4k3/8/8/8/3Pp3/8/8/4K3 b - d3 0 1');
    final absent = Position.fromFen('4k3/8/8/8/3Pp3/8/8/4K3 b - - 0 1');

    expect(available.enPassant, _square('d3'));
    expect(absent.enPassant, isNull);
  });

  test('parses halfmove and fullmove counters', () {
    final position = Position.fromFen('r3k2r/8/8/8/8/8/8/R3K2R b KQkq - 17 42');

    expect(position.halfmove, 17);
    expect(position.fullmove, 42);
  });

  test('parses FEN positions immediately after queen and underpromotion', () {
    final queenPromotion = Position.fromFen('Q3k3/8/8/8/8/8/8/4K3 b - - 0 1');
    final knightPromotion = Position.fromFen('N3k3/8/8/8/8/8/8/4K3 b - - 0 1');

    expect(queenPromotion.board[_square('a8')]?.type, PieceType.queen);
    expect(queenPromotion.turn, PieceColor.black);
    expect(queenPromotion.halfmove, 0);
    expect(queenPromotion.fullmove, 1);
    expect(knightPromotion.board[_square('a8')]?.type, PieceType.knight);
    expect(knightPromotion.turn, PieceColor.black);
    expect(knightPromotion.halfmove, 0);
    expect(knightPromotion.fullmove, 1);
  });
}

int _square(String value) =>
    (8 - int.parse(value[1])) * 8 + 'abcdefgh'.indexOf(value[0]);
