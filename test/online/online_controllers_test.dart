import 'dart:async';

import 'package:chess_engine/chess_engine.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_controller_state.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_game_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_lobby_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';

import '../auth/fake_auth_repository.dart';
import 'fake_game_history_repository.dart';
import 'fake_online_game_repository.dart';

const _startingFen = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';
const _afterE4Fen =
    'rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq e3 0 1';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('OnlineLobbyController', () {
    test('loads waiting games and batches host profiles', () async {
      final auth = _auth(userId: 'player-1');
      final games = {
        'mine': _game(
          id: 'mine',
          whiteId: 'player-1',
          blackId: null,
          status: OnlineGameStatus.waiting,
          ply: 0,
          fen: _startingFen,
        ),
        'theirs': _game(
          id: 'theirs',
          whiteId: null,
          blackId: 'player-2',
          status: OnlineGameStatus.waiting,
          ply: 0,
          fen: _startingFen,
        ),
      };
      final repository = FakeOnlineGameRepository(games: games)
        ..players['player-1'] = _player('player-1', 'white_host')
        ..players['player-2'] = _player('player-2', 'black_host');
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineLobbyControllerProvider,
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });

      await _waitUntil(
        () =>
            container.read(onlineLobbyControllerProvider).openGames.length == 1,
      );
      final state = container.read(onlineLobbyControllerProvider);

      expect(state.openGames.map((game) => game.id), ['theirs']);
      expect(state.myWaitingGames.map((game) => game.id), ['mine']);
      expect(repository.getPlayersByIdsCalls, 1);
      expect(repository.lastPlayerIds.toSet(), {'player-1', 'player-2'});
      expect(state.playersById['player-1']?.username, 'white_host');

      repository.games['new'] = _game(
        id: 'new',
        whiteId: 'player-3',
        blackId: null,
        status: OnlineGameStatus.waiting,
        ply: 0,
        fen: _startingFen,
      );
      repository.emitLobbyChange();
      await _waitUntil(
        () =>
            container.read(onlineLobbyControllerProvider).openGames.length == 2,
      );
    });

    test('failed join exposes an error and refetches the lobby', () async {
      final auth = _auth();
      final repository = FakeOnlineGameRepository()
        ..joinGameFailure = const OnlineGameRepositoryFailure(
          message: 'This game is not available.',
        );
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineLobbyControllerProvider,
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            repository.gameWatchCount('missing') > 0 ||
            repository.getWaitingGamesCalls > 0,
      );
      final before = repository.getWaitingGamesCalls;

      expect(
        await container
            .read(onlineLobbyControllerProvider.notifier)
            .joinGame('missing'),
        isFalse,
      );

      expect(repository.getWaitingGamesCalls, greaterThan(before));
      expect(
        container.read(onlineLobbyControllerProvider).actionErrorMessage,
        'This game is not available.',
      );
    });

    test(
      'does not request a second waiting game for the current user',
      () async {
        final auth = _auth(userId: 'player-1');
        final repository = FakeOnlineGameRepository(
          games: {
            'waiting': _game(
              id: 'waiting',
              whiteId: 'player-1',
              blackId: null,
              status: OnlineGameStatus.waiting,
              ply: 0,
              fen: _startingFen,
            ),
          },
        );
        final container = _container(repository, auth);
        final subscription = container.listen(
          onlineLobbyControllerProvider,
          (_, _) {},
        );
        addTearDown(() async {
          subscription.close();
          container.dispose();
          await auth.dispose();
        });

        await _waitUntil(
          () => container
              .read(onlineLobbyControllerProvider)
              .myWaitingGames
              .isNotEmpty,
        );
        final gameId = await container
            .read(onlineLobbyControllerProvider.notifier)
            .createGame(
              color: OnlineGameColor.random,
              baseSeconds: 180,
              incrementSeconds: 2,
            );

        expect(gameId, isNull);
        expect(repository.createGameCalls, 0);
        expect(
          container.read(onlineLobbyControllerProvider).actionErrorMessage,
          'You already have a waiting game.',
        );
      },
    );
  });

  group('OnlineGameController', () {
    test('persists finished online games once in local history', () async {
      final auth = _auth();
      final history = FakeGameHistoryRepository();
      final repository = _activeRepository()
        ..players['user-1'] = _player('user-1', 'white_host')
        ..players['user-2'] = _player('user-2', 'black_host');
      final container = _container(repository, auth, history: history);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.active,
      );

      repository.games['game-1'] = repository.games['game-1']!.copyWith(
        status: OnlineGameStatus.finished,
        result: OnlineGameResult.draw,
        termination: 'agreement',
        finishedAt: DateTime.utc(2026, 11, 25, 12, 1),
      );
      repository.emitGameChange('game-1');
      await _waitUntil(() => history.records.length == 1);
      repository.emitGameChange('game-1');
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(history.records, hasLength(1));
      expect(history.records.single.onlineGameId, 'game-1');
      expect(history.records.single.whiteName, 'white_host');
      expect(history.records.single.blackName, 'black_host');
      expect(history.records.single.result, '1/2-1/2');
      expect(history.records.single.outcome, 'agreement');
      expect(
        history.records.single.playedAt,
        DateTime.utc(2026, 11, 25, 12, 1),
      );
    });

    test(
      'loads before subscribing and transitions waiting to active',
      () async {
        final auth = _auth();
        final game = _game(
          id: 'game-1',
          whiteId: 'user-1',
          blackId: null,
          status: OnlineGameStatus.waiting,
          ply: 0,
          fen: _startingFen,
        );
        final repository = FakeOnlineGameRepository(
          games: {'game-1': game},
          currentUserId: 'user-1',
        );
        final container = _container(repository, auth);
        final subscription = container.listen(
          onlineGameControllerProvider('game-1'),
          (_, _) {},
        );
        addTearDown(() async {
          subscription.close();
          container.dispose();
          await auth.dispose();
        });

        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.waitingForOpponent,
        );
        expect(repository.getGameCalls, 1);
        expect(repository.getMovesCalls, 1);
        expect(repository.gameWatchCount('game-1'), 1);

        repository.games['game-1'] = _game(
          id: 'game-1',
          whiteId: 'user-1',
          blackId: 'user-2',
          status: OnlineGameStatus.active,
          ply: 1,
          fen: _afterE4Fen,
          turn: OnlineGameTurn.black,
        );
        repository.moves['game-1'] = [_move(1, 'e2e4')];
        repository.emitGameChange('game-1');
        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.active,
        );
        final state = container.read(onlineGameControllerProvider('game-1'));
        expect(state.game?.ply, 1);
        expect(state.confirmedPosition?.turn, PieceColor.black);
        expect(state.displayPosition?.turn, PieceColor.black);
      },
    );

    test('ignores stale snapshots', () async {
      final auth = _auth();
      final game = _game(
        id: 'game-1',
        whiteId: 'user-1',
        blackId: 'user-2',
        status: OnlineGameStatus.active,
        ply: 2,
        fen: _afterE4Fen,
      );
      final repository = FakeOnlineGameRepository(
        games: {'game-1': game},
        moves: {
          'game-1': [_move(1, 'e2e4'), _move(2, 'e7e5')],
        },
      );
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).game?.ply ==
            2,
      );

      repository.games['game-1'] = _game(
        id: 'game-1',
        whiteId: 'user-1',
        blackId: 'user-2',
        status: OnlineGameStatus.active,
        ply: 1,
        fen: _startingFen,
      );
      repository.moves['game-1'] = [_move(1, 'e2e4')];
      repository.emitGameChange('game-1');
      await _waitUntil(() => repository.getGameCalls > 1);
      await Future<void>.delayed(const Duration(milliseconds: 5));

      expect(
        container.read(onlineGameControllerProvider('game-1')).game?.ply,
        2,
      );
    });

    test('finished games never revert to active', () async {
      final auth = _auth();
      final repository = FakeOnlineGameRepository(
        games: {
          'game-1': _game(
            id: 'game-1',
            whiteId: 'user-1',
            blackId: 'user-2',
            status: OnlineGameStatus.active,
            ply: 1,
            fen: _afterE4Fen,
          ),
        },
        moves: {
          'game-1': [_move(1, 'e2e4')],
        },
      );
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.active,
      );

      repository.games['game-1'] = _game(
        id: 'game-1',
        whiteId: 'user-1',
        blackId: 'user-2',
        status: OnlineGameStatus.finished,
        ply: 1,
        fen: _afterE4Fen,
      );
      repository.emitGameChange('game-1');
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.finished,
      );

      repository.games['game-1'] = _game(
        id: 'game-1',
        whiteId: 'user-1',
        blackId: 'user-2',
        status: OnlineGameStatus.active,
        ply: 2,
        fen: _startingFen,
      );
      repository.emitGameChange('game-1');
      await Future<void>.delayed(const Duration(milliseconds: 5));

      expect(
        container.read(onlineGameControllerProvider('game-1')).phase,
        OnlineGamePhase.finished,
      );
    });

    test('rolls back a rejected optimistic move and refetches', () async {
      final auth = _auth();
      final repository = _activeRepository()
        ..submitMoveFailure = const OnlineGameRepositoryFailure(
          message: 'That move is not legal.',
        );
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.active,
      );
      final beforeFetches = repository.getGameCalls;

      expect(
        await container
            .read(onlineGameControllerProvider('game-1').notifier)
            .submitMove(_e2e4),
        isFalse,
      );
      final state = container.read(onlineGameControllerProvider('game-1'));

      expect(repository.getGameCalls, greaterThan(beforeFetches));
      expect(state.hasUnconfirmedMove, isFalse);
      expect(state.displayPosition, same(state.confirmedPosition));
      expect(state.errorMessage, 'That move is not legal.');
    });

    test('blocks a second move while the first is in flight', () async {
      final auth = _auth();
      final repository = _activeRepository()
        ..submitMoveCompleter = Completer<OnlineGameActionResult>();
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.active,
      );

      final first = container
          .read(onlineGameControllerProvider('game-1').notifier)
          .submitMove(_e2e4);
      expect(
        await container
            .read(onlineGameControllerProvider('game-1').notifier)
            .submitMove(_e2e4),
        isFalse,
      );
      expect(repository.submitMoveCalls, 1);
      repository.submitMoveCompleter!.complete(
        const OnlineGameActionResult(
          status: OnlineGameStatus.active,
          accepted: false,
        ),
      );
      expect(await first, isFalse);
    });

    test('protects resign actions from duplicate in-flight calls', () async {
      final auth = _auth();
      final repository = _activeRepository()
        ..resignCompleter = Completer<OnlineGameActionResult>();
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.active,
      );

      final first = container
          .read(onlineGameControllerProvider('game-1').notifier)
          .resign();
      expect(
        await container
            .read(onlineGameControllerProvider('game-1').notifier)
            .resign(),
        isFalse,
      );
      expect(repository.resignCalls, 1);
      repository.resignCompleter!.complete(
        const OnlineGameActionResult(status: OnlineGameStatus.finished),
      );
      expect(await first, isTrue);
    });

    test(
      'accepted-false timeout refetches the finished server state',
      () async {
        final auth = _auth();
        final repository = _activeRepository()
          ..submitMoveCompleter = Completer<OnlineGameActionResult>();
        final container = _container(repository, auth);
        final subscription = container.listen(
          onlineGameControllerProvider('game-1'),
          (_, _) {},
        );
        addTearDown(() async {
          subscription.close();
          container.dispose();
          await auth.dispose();
        });
        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.active,
        );
        final move = container
            .read(onlineGameControllerProvider('game-1').notifier)
            .submitMove(_e2e4);

        repository.games['game-1'] = _game(
          id: 'game-1',
          whiteId: 'user-1',
          blackId: 'user-2',
          status: OnlineGameStatus.finished,
          ply: 0,
          fen: _startingFen,
        );
        repository.submitMoveCompleter!.complete(
          const OnlineGameActionResult(
            status: OnlineGameStatus.finished,
            accepted: false,
            termination: 'timeout',
          ),
        );

        expect(await move, isFalse);
        final state = container.read(onlineGameControllerProvider('game-1'));
        expect(state.phase, OnlineGamePhase.finished);
        expect(state.hasUnconfirmedMove, isFalse);
        expect(state.errorMessage, 'The game ended on time.');
      },
    );

    test(
      'reconnect status resubscribes and refetches game and moves',
      () async {
        final auth = _auth();
        final repository = _activeRepository();
        final container = _container(repository, auth);
        final subscription = container.listen(
          onlineGameControllerProvider('game-1'),
          (_, _) {},
        );
        addTearDown(() async {
          subscription.close();
          container.dispose();
          await auth.dispose();
        });
        await _waitUntil(() => repository.gameWatchCount('game-1') > 0);
        final gameCalls = repository.getGameCalls;

        repository.emitGameChange(
          'game-1',
          status: OnlineGameConnectionStatus.channelError,
        );
        await _waitUntil(() => repository.gameWatchCount('game-1') == 2);
        await _waitUntil(() => repository.getGameCalls > gameCalls);

        expect(repository.getMovesCalls, greaterThan(1));
        expect(repository.cancelledWatches, greaterThanOrEqualTo(1));
        expect(
          container.read(onlineGameControllerProvider('game-1')).phase,
          OnlineGamePhase.active,
        );
      },
    );

    test(
      'a prolonged connection loss ends the game after reconnecting',
      () async {
        final auth = _auth();
        var fakeNow = DateTime.utc(2026, 11, 25, 12);
        final repository = _activeRepository();
        final container = _container(repository, auth, now: () => fakeNow);
        final subscription = container.listen(
          onlineGameControllerProvider('game-1'),
          (_, _) {},
        );
        final countdownSubscription = container.listen(
          connectionCountdownProvider('game-1'),
          (_, _) {},
        );
        addTearDown(() async {
          subscription.close();
          countdownSubscription.close();
          container.dispose();
          await auth.dispose();
        });
        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.active,
        );

        repository.emitGameChange(
          'game-1',
          status: OnlineGameConnectionStatus.channelError,
        );
        expect(container.read(connectionCountdownProvider('game-1')), 30);
        await _waitUntil(() => repository.gameWatchCount('game-1') == 2);

        fakeNow = fakeNow.add(const Duration(seconds: 31));
        await Future<void>.delayed(const Duration(milliseconds: 1100));
        expect(container.read(connectionCountdownProvider('game-1')), 0);
        expect(repository.resignCalls, 0);

        repository.emitGameChange(
          'game-1',
          status: OnlineGameConnectionStatus.subscribed,
        );
        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.finished,
        );

        expect(repository.resignCalls, 1);
        expect(container.read(connectionCountdownProvider('game-1')), isNull);
      },
    );

    test('app resume refetches game and moves', () async {
      final auth = _auth();
      final repository = _activeRepository();
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      addTearDown(() async {
        subscription.close();
        container.dispose();
        await auth.dispose();
      });
      await _waitUntil(
        () =>
            container.read(onlineGameControllerProvider('game-1')).phase ==
            OnlineGamePhase.active,
      );
      final before = repository.getGameCalls;

      container
          .read(onlineGameControllerProvider('game-1').notifier)
          .didChangeAppLifecycleState(AppLifecycleState.resumed);
      await _waitUntil(() => repository.getGameCalls > before);

      expect(repository.getMovesCalls, greaterThan(1));
    });

    test(
      'automatically claims timeout when the opponent clock reaches zero',
      () async {
        final auth = _auth(userId: 'user-2');
        var fakeNow = DateTime.utc(2026, 11, 25, 12);
        final repository = FakeOnlineGameRepository(
          games: {
            'game-1': _game(
              id: 'game-1',
              whiteId: 'user-1',
              blackId: 'user-2',
              status: OnlineGameStatus.active,
              ply: 0,
              fen: _startingFen,
            ).copyWith(whiteMs: 1000, lastMoveAt: fakeNow),
          },
          currentUserId: 'user-2',
        );
        final container = _container(repository, auth, now: () => fakeNow);
        final subscription = container.listen(
          onlineGameControllerProvider('game-1'),
          (_, _) {},
        );
        addTearDown(() async {
          subscription.close();
          container.dispose();
          await auth.dispose();
        });
        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.active,
        );
        expect(
          container.read(onlineGameControllerProvider('game-1')).clock?.whiteMs,
          1000,
        );

        fakeNow = fakeNow.add(const Duration(seconds: 1));
        container
            .read(onlineGameControllerProvider('game-1').notifier)
            .refreshClockDisplay();
        await _waitUntil(() => repository.claimTimeoutCalls == 1);
        await _waitUntil(
          () =>
              container.read(onlineGameControllerProvider('game-1')).phase ==
              OnlineGamePhase.finished,
        );
        final state = container.read(onlineGameControllerProvider('game-1'));

        expect(state.clock?.whiteMs, 0);
        expect(state.phase, OnlineGamePhase.finished);
        expect(state.game?.termination, 'timeout');
        expect(repository.claimTimeoutCalls, 1);
        expect(repository.submitMoveCalls, 0);
      },
    );

    test('disposing cancels the game watch', () async {
      final auth = _auth();
      final repository = _activeRepository();
      final container = _container(repository, auth);
      final subscription = container.listen(
        onlineGameControllerProvider('game-1'),
        (_, _) {},
      );
      await _waitUntil(() => repository.gameWatchCount('game-1') > 0);

      subscription.close();
      container.dispose();
      await _waitUntil(() => repository.cancelledWatches == 1);
      await auth.dispose();
    });
  });
}

ProviderContainer _container(
  FakeOnlineGameRepository repository,
  FakeAuthRepository auth, {
  DateTime Function()? now,
  FakeGameHistoryRepository? history,
}) => ProviderContainer(
  overrides: [
    onlineGameRepositoryProvider.overrideWithValue(repository),
    gameRepositoryProvider.overrideWithValue(
      history ?? FakeGameHistoryRepository(),
    ),
    authRepositoryProvider.overrideWithValue(auth),
    onlineNowProvider.overrideWithValue(
      now ?? () => DateTime.utc(2026, 11, 25, 12),
    ),
  ],
);

FakeAuthRepository _auth({String userId = 'user-1'}) => FakeAuthRepository(
  currentUser: AuthUser(id: userId, email: 'user@example.com'),
);

FakeOnlineGameRepository _activeRepository() => FakeOnlineGameRepository(
  games: {
    'game-1': _game(
      id: 'game-1',
      whiteId: 'user-1',
      blackId: 'user-2',
      status: OnlineGameStatus.active,
      ply: 0,
      fen: _startingFen,
    ),
  },
  currentUserId: 'user-1',
);

OnlineGame _game({
  required String id,
  required String? whiteId,
  required String? blackId,
  required OnlineGameStatus status,
  required int ply,
  required String fen,
  OnlineGameTurn turn = OnlineGameTurn.white,
}) => OnlineGame(
  id: id,
  gameType: 'chess',
  status: status,
  whiteId: whiteId,
  blackId: blackId,
  baseSeconds: 300,
  incrementSeconds: 0,
  fen: fen,
  turn: turn,
  ply: ply,
  whiteMs: 300000,
  blackMs: 300000,
  lastMoveAt: DateTime.utc(2026, 11, 25, 11, 59, 59),
  createdAt: DateTime.utc(2026),
);

OnlineGameMove _move(int ply, String uci) => OnlineGameMove(
  gameId: 'game-1',
  ply: ply,
  uci: uci,
  san: uci == 'e2e4' ? 'e4' : 'e5',
  fenAfter: _afterE4Fen,
  whiteMs: 300000,
  blackMs: 300000,
);

OnlinePlayerSummary _player(String id, String username) =>
    OnlinePlayerSummary(id: id, username: username, displayName: username);

const _e2e4 = Move(from: 52, to: 36);

Future<void> _waitUntil(bool Function() condition) async {
  for (var attempt = 0; attempt < 1000; attempt++) {
    if (condition()) return;
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }
  fail('Timed out waiting for the expected controller state.');
}
