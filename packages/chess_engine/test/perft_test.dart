import 'package:chess_engine/chess_engine.dart';
import 'package:test/test.dart';

int perft(Position p, int depth) {
  if (depth == 0) return 1;
  var n = 0;
  for (final m in p.allLegalMoves()) {
    n += perft(p.apply(m), depth - 1);
  }
  return n;
}

void main() {
  test('start position perft', () {
    final p = Position.initial();
    expect(perft(p, 1), 20);
    expect(perft(p, 2), 400);
    expect(perft(p, 3), 8902);
  });

  test('kiwipete perft (castling, en passant, promotions)', () {
    final p = Position.fromFen(
        'r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R w KQkq - 0 1');
    expect(perft(p, 1), 48);
    expect(perft(p, 2), 2039);
  });

  test('endgame perft (en passant pins)', () {
    final p = Position.fromFen('8/2p5/3p4/KP5r/1R3p1k/8/4P1P1/8 w - - 0 1');
    expect(perft(p, 1), 14);
    expect(perft(p, 2), 191);
    expect(perft(p, 3), 2812);
  });

  test("fool's mate is checkmate", () {
    var p = Position.initial();
    Move find(String uci) =>
        p.allLegalMoves().firstWhere((m) => m.toString() == uci);
    for (final u in ['f2f3', 'e7e5', 'g2g4', 'd8h4']) {
      p = p.apply(find(u));
    }
    expect(p.evaluate(), GameOutcome.checkmate);
  });

  test('insufficient mating material cases', () {
    expect(
      Position.fromFen('7k/8/8/8/8/8/8/K7 w - - 0 1').insufficientMaterial,
      isTrue,
    );
    expect(
      Position.fromFen('7k/8/8/8/8/8/8/K6B w - - 0 1').insufficientMaterial,
      isTrue,
    );
    expect(
      Position.fromFen('7k/8/8/8/8/8/8/K6Q w - - 0 1').insufficientMaterial,
      isFalse,
    );
  });

  test('150 half-moves is an automatic 75-move draw', () {
    final p = Position.fromFen('7k/8/8/8/8/8/8/KQ6 w - - 150 76');
    expect(p.evaluate(), GameOutcome.fiftyMove);
  });
}
