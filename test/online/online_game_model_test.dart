import 'package:data_layer/data_layer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('waiting game with a white host has no opponent yet', () {
    final game = _game();

    expect(game.isWaiting, isTrue);
    expect(game.hasOpponent, isFalse);
    expect(game.colorOf('player-white'), OnlineGameColor.white);
    expect(game.opponentId('player-white'), isNull);
    expect(game.effectiveWhiteMs, 300000);
    expect(game.effectiveBlackMs, 300000);
  });

  test('waiting game with a black host has no white player yet', () {
    final game = _game(whiteId: null, blackId: 'player-black');

    expect(game.isWaiting, isTrue);
    expect(game.hasOpponent, isFalse);
    expect(game.colorOf('player-black'), OnlineGameColor.black);
    expect(game.opponentId('player-black'), isNull);
  });

  test('active game resolves each player color and opponent', () {
    final game = _game(blackId: 'player-black');

    expect(game.isWaiting, isFalse);
    expect(game.hasOpponent, isTrue);
    expect(game.colorOf('player-white'), OnlineGameColor.white);
    expect(game.colorOf('player-black'), OnlineGameColor.black);
    expect(game.opponentId('player-white'), 'player-black');
    expect(game.opponentId('player-black'), 'player-white');
    expect(game.colorOf('spectator'), isNull);
    expect(game.opponentId('spectator'), isNull);
  });

  test('uses stored clocks when available', () {
    final game = _game(
      blackId: 'player-black',
      whiteMs: 125000,
      blackMs: 78000,
    );

    expect(game.effectiveWhiteMs, 125000);
    expect(game.effectiveBlackMs, 78000);
  });
}

OnlineGame _game({
  String? whiteId = 'player-white',
  String? blackId,
  int? whiteMs,
  int? blackMs,
}) => OnlineGame(
  id: 'game-1',
  gameType: 'chess',
  status: blackId == null || whiteId == null
      ? OnlineGameStatus.waiting
      : OnlineGameStatus.active,
  whiteId: whiteId,
  blackId: blackId,
  baseSeconds: 300,
  incrementSeconds: 0,
  fen: 'start-fen',
  turn: OnlineGameTurn.white,
  ply: 0,
  whiteMs: whiteMs,
  blackMs: blackMs,
  createdAt: DateTime.utc(2026),
);
