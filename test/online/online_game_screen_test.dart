import 'dart:async';

import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';
import 'package:mphatlalatsane/bl_presentation/online/views/online_game_screen.dart';

import 'fake_game_history_repository.dart';
import 'fake_online_game_repository.dart';

void main() {
  testWidgets('back during loading waits for game and confirms resignation', (
    tester,
  ) async {
    final game = _activeGame();
    final repository = FakeOnlineGameRepository(
      games: {'game-1': game},
      currentUserId: 'white-player',
    )..getGameCompleter = Completer<OnlineGame>();
    final router = _router();
    addTearDown(router.dispose);

    await _pumpGame(tester, router, repository, userId: 'white-player');
    expect(find.text('Connecting to your game...'), findsNothing);
    expect(find.text('Checking for available games...'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pump();
    repository.getGameCompleter!.complete(game);
    await _pumpUntil(
      tester,
      () => find.text('Resign game?').evaluate().isNotEmpty,
    );

    expect(find.text('Resign game?'), findsOneWidget);
    await tester.tap(find.text('Continue playing'));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('Online chess'), findsOneWidget);
  });

  testWidgets('white can offer a draw and resign when black has the turn', (
    tester,
  ) async {
    final repository = FakeOnlineGameRepository(
      games: {'game-1': _activeGame(turn: OnlineGameTurn.black)},
      currentUserId: 'white-player',
    );
    final router = _router();
    addTearDown(router.dispose);

    await _pumpGame(tester, router, repository, userId: 'white-player');
    await _pumpUntil(
      tester,
      () => find.text('Offer draw').evaluate().isNotEmpty,
    );

    expect(_buttonFor(tester, 'Offer draw').onPressed, isNotNull);
    expect(_buttonFor(tester, 'Resign').onPressed, isNotNull);
  });

  testWidgets('black can offer a draw and resign when white has the turn', (
    tester,
  ) async {
    final repository = FakeOnlineGameRepository(
      games: {'game-1': _activeGame()},
      currentUserId: 'black-player',
    );
    final router = _router();
    addTearDown(router.dispose);
    await _pumpGame(tester, router, repository, userId: 'black-player');
    await _pumpUntil(
      tester,
      () => find.text('Offer draw').evaluate().isNotEmpty,
    );

    expect(_buttonFor(tester, 'Offer draw').onPressed, isNotNull);
    expect(_buttonFor(tester, 'Resign').onPressed, isNotNull);
  });

  testWidgets('successful resignation navigates to Home', (tester) async {
    final repository = FakeOnlineGameRepository(
      games: {'game-1': _activeGame()},
      currentUserId: 'white-player',
    );
    final router = _router();
    addTearDown(router.dispose);

    await _pumpGame(tester, router, repository, userId: 'white-player');
    await _pumpUntil(tester, () => find.text('Resign').evaluate().isNotEmpty);
    await tester.tap(find.text('Resign'));
    await tester.pump();
    await tester.tap(find.text('Resign and leave'));
    await _pumpUntil(
      tester,
      () => find.text('Home screen').evaluate().isNotEmpty,
    );

    expect(find.text('Home screen'), findsOneWidget);
    expect(repository.resignCalls, 1);
  });
}

OutlinedButton _buttonFor(WidgetTester tester, String label) =>
    tester.widget<OutlinedButton>(
      find.ancestor(
        of: find.text(label),
        matching: find.byType(OutlinedButton),
      ),
    );

GoRouter _router() => GoRouter(
  initialLocation: '/online/game/game-1',
  routes: [
    GoRoute(
      path: '/home',
      builder: (_, _) => const Scaffold(body: Text('Home screen')),
    ),
    GoRoute(
      path: '/online',
      builder: (_, _) => const Scaffold(body: Text('Online lobby')),
    ),
    GoRoute(
      path: '/online/game/:id',
      builder: (_, state) =>
          OnlineGameScreen(gameId: state.pathParameters['id']!),
    ),
  ],
);

Future<void> _pumpGame(
  WidgetTester tester,
  GoRouter router,
  FakeOnlineGameRepository repository, {
  required String userId,
}) => tester.pumpWidget(
  ProviderScope(
    overrides: [
      onlineGameRepositoryProvider.overrideWithValue(repository),
      gameRepositoryProvider.overrideWithValue(FakeGameHistoryRepository()),
      currentUserProvider.overrideWith(
        (_) => AuthUser(id: userId, email: '$userId@example.com'),
      ),
      onlineNowProvider.overrideWithValue(() => DateTime.utc(2026, 11, 26, 12)),
    ],
    child: MaterialApp.router(theme: MphTheme.light(), routerConfig: router),
  ),
);

Future<void> _pumpUntil(WidgetTester tester, bool Function() condition) async {
  for (var attempt = 0; attempt < 100; attempt++) {
    if (condition()) return;
    await tester.pump(const Duration(milliseconds: 20));
  }
  fail('Timed out waiting for the expected online game UI.');
}

OnlineGame _activeGame({OnlineGameTurn turn = OnlineGameTurn.white}) =>
    OnlineGame(
      id: 'game-1',
      gameType: 'chess',
      status: OnlineGameStatus.active,
      whiteId: 'white-player',
      blackId: 'black-player',
      baseSeconds: 300,
      incrementSeconds: 0,
      fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
      turn: turn,
      ply: 0,
      whiteMs: 300000,
      blackMs: 300000,
      lastMoveAt: DateTime.utc(2026, 11, 26, 11, 59, 59),
      createdAt: DateTime.utc(2026, 11, 26),
      startedAt: DateTime.utc(2026, 11, 26),
    );
