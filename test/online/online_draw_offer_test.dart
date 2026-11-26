import 'package:data_layer/data_layer.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_online_game_repository.dart';

void main() {
  late FakeOnlineDrawBackend backend;
  late FakeOnlineGameRepository white;
  late FakeOnlineGameRepository black;

  setUp(() {
    backend = FakeOnlineDrawBackend(games: {'game-1': _activeGame()});
    white = FakeOnlineGameRepository(
      drawBackend: backend,
      currentUserId: 'white-player',
    );
    black = FakeOnlineGameRepository(
      drawBackend: backend,
      currentUserId: 'black-player',
    );
  });

  test(
    'only the other player can accept and acceptance finishes as a draw',
    () async {
      final offer = await white.offerDraw('game-1');

      expect(backend.games['game-1']?.status, OnlineGameStatus.active);
      expect(backend.games['game-1']?.result, isNull);
      expect(
        (await black.getLatestDrawOffer('game-1'))?.status,
        OnlineDrawOfferStatus.pending,
      );
      await expectLater(
        white.respondToDraw(offerId: offer.id, accept: true),
        throwsA(isA<OnlineGameRepositoryFailure>()),
      );

      final response = await black.respondToDraw(
        offerId: offer.id,
        accept: true,
      );

      expect(response.status, OnlineGameStatus.finished);
      expect(response.result, OnlineGameResult.draw);
      expect(response.termination, 'agreement');
      expect(backend.games['game-1']?.status, OnlineGameStatus.finished);
      expect(backend.games['game-1']?.result, OnlineGameResult.draw);
      expect(backend.games['game-1']?.termination, 'agreement');
      expect(
        (await white.getLatestDrawOffer('game-1'))?.status,
        OnlineDrawOfferStatus.accepted,
      );
      await expectLater(
        black.respondToDraw(offerId: offer.id, accept: true),
        throwsA(isA<OnlineGameRepositoryFailure>()),
      );
    },
  );

  test('decline notifies the offering client and leaves game active', () async {
    final offer = await white.offerDraw('game-1');
    final response = await black.respondToDraw(
      offerId: offer.id,
      accept: false,
    );

    expect(response.status, OnlineGameStatus.active);
    expect(response.result, isNull);
    expect(backend.games['game-1']?.status, OnlineGameStatus.active);
    expect(backend.games['game-1']?.result, isNull);
    expect(backend.games['game-1']?.lastMoveAt, _activeGame().lastMoveAt);
    expect(
      (await white.getLatestDrawOffer('game-1'))?.status,
      OnlineDrawOfferStatus.declined,
    );
    await expectLater(
      black.respondToDraw(offerId: offer.id, accept: true),
      throwsA(isA<OnlineGameRepositoryFailure>()),
    );
  });

  test('a move invalidates a pending offer without ending the game', () async {
    await white.offerDraw('game-1');
    final game = backend.games['game-1']!;

    backend.recordMove(
      game.copyWith(
        ply: 1,
        turn: OnlineGameTurn.black,
        lastMoveAt: DateTime.utc(2026, 11, 26, 0, 1),
      ),
      movedAt: DateTime.utc(2026, 11, 26, 0, 1),
    );

    expect(backend.games['game-1']?.status, OnlineGameStatus.active);
    expect(
      (await black.getLatestDrawOffer('game-1'))?.status,
      OnlineDrawOfferStatus.invalidated,
    );
    await expectLater(
      black.respondToDraw(
        offerId: (await white.getLatestDrawOffer('game-1'))!.id,
        accept: true,
      ),
      throwsA(isA<OnlineGameRepositoryFailure>()),
    );
  });
}

OnlineGame _activeGame() => OnlineGame(
  id: 'game-1',
  gameType: 'chess',
  status: OnlineGameStatus.active,
  whiteId: 'white-player',
  blackId: 'black-player',
  baseSeconds: 300,
  incrementSeconds: 0,
  fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
  turn: OnlineGameTurn.white,
  ply: 0,
  whiteMs: 300000,
  blackMs: 300000,
  lastMoveAt: DateTime.utc(2026, 11, 26),
  createdAt: DateTime.utc(2026, 11, 26),
  startedAt: DateTime.utc(2026, 11, 26),
);
