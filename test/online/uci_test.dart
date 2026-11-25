import 'package:chess_engine/chess_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/uci.dart';

void main() {
  test('encodes normal moves and captures as from-to UCI', () {
    expect(onlineMoveToUci(_move('e2', 'e4')), 'e2e4');
    expect(onlineMoveToUci(_move('d4', 'e5')), 'd4e5');
  });

  test('encodes each promotion suffix', () {
    final from = _square('e7');
    final to = _square('e8');
    expect(
      onlineMoveToUci(Move(from: from, to: to, promotion: PieceType.queen)),
      'e7e8q',
    );
    expect(
      onlineMoveToUci(Move(from: from, to: to, promotion: PieceType.rook)),
      'e7e8r',
    );
    expect(
      onlineMoveToUci(Move(from: from, to: to, promotion: PieceType.bishop)),
      'e7e8b',
    );
    expect(
      onlineMoveToUci(Move(from: from, to: to, promotion: PieceType.knight)),
      'e7e8n',
    );
  });

  test('uses king-from to king-to squares for castling on either side', () {
    final white = Position.fromFen('r3k2r/8/8/8/8/8/8/R3K2R w KQkq - 0 1');
    final black = Position.fromFen('r3k2r/8/8/8/8/8/8/R3K2R b KQkq - 0 1');

    expect(
      white
          .legalMovesFrom(_square('e1'))
          .where((move) => move.isCastle)
          .map(onlineMoveToUci),
      containsAll(['e1g1', 'e1c1']),
    );
    expect(
      black
          .legalMovesFrom(_square('e8'))
          .where((move) => move.isCastle)
          .map(onlineMoveToUci),
      containsAll(['e8g8', 'e8c8']),
    );
  });

  test('encodes en passant as the pawn from-to move', () {
    final position = Position.fromFen('4k3/8/8/8/3Pp3/8/8/4K3 b - d3 0 1');
    final enPassant = position
        .legalMovesFrom(_square('e4'))
        .singleWhere((move) => move.isEnPassant);

    expect(onlineMoveToUci(enPassant), 'e4d3');
  });
}

Move _move(String from, String to) =>
    Move(from: _square(from), to: _square(to));

int _square(String value) =>
    (8 - int.parse(value[1])) * 8 + 'abcdefgh'.indexOf(value[0]);
