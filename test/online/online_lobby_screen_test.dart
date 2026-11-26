import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';
import 'package:mphatlalatsane/bl_presentation/online/views/online_lobby_screen.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

import 'fake_online_game_repository.dart';

void main() {
  testWidgets('lobby separates my waiting games from open games', (
    tester,
  ) async {
    final repository =
        FakeOnlineGameRepository(
            games: {
              'mine': _waitingGame('mine', whiteId: 'player-1'),
              'open': _waitingGame('open', blackId: 'player-2'),
            },
          )
          ..players['player-1'] = _player('player-1', 'my_host')
          ..players['player-2'] = _player('player-2', 'open_host');
    final router = _router();
    addTearDown(router.dispose);

    await _pumpLobby(tester, router, repository);
    await tester.pumpAndSettle();

    expect(find.text('open_host'), findsOneWidget);
    expect(find.text('my_host'), findsOneWidget);
    expect(find.text('Online chess'), findsOneWidget);
  });

  testWidgets('creation shows a friendly message without exposing its UUID', (
    tester,
  ) async {
    final repository = FakeOnlineGameRepository();
    final router = _router();
    addTearDown(router.dispose);

    await _pumpLobby(tester, router, repository);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(find.text('Game created! Waiting for an opponent.'), findsOneWidget);
    expect(find.text('Time control: 3+2'), findsOneWidget);
    expect(find.text('Your color: Random'), findsOneWidget);
    expect(find.text('created-game'), findsNothing);
    expect(find.text('Game room: created-game'), findsNothing);
    expect(find.text('Cancel game'), findsOneWidget);
    expect(repository.createGameCalls, 1);
  });
}

GoRouter _router() => GoRouter(
  initialLocation: '/online',
  routes: [
    GoRoute(path: '/online', builder: (_, _) => const OnlineLobbyScreen()),
    GoRoute(
      path: '/online/game/:id',
      builder: (_, state) =>
          Scaffold(body: Text('Game room: ${state.pathParameters['id']}')),
    ),
  ],
);

Future<void> _pumpLobby(
  WidgetTester tester,
  GoRouter router,
  FakeOnlineGameRepository repository,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        onlineGameRepositoryProvider.overrideWithValue(repository),
        currentUserProvider.overrideWith(
          (_) => const AuthUser(id: 'player-1', email: 'user@example.com'),
        ),
      ],
      child: MaterialApp.router(
        theme: MphTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
}

OnlineGame _waitingGame(String id, {String? whiteId, String? blackId}) =>
    OnlineGame(
      id: id,
      gameType: 'chess',
      status: OnlineGameStatus.waiting,
      whiteId: whiteId,
      blackId: blackId,
      baseSeconds: 180,
      incrementSeconds: 2,
      fen: 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
      turn: OnlineGameTurn.white,
      ply: 0,
      createdAt: DateTime.utc(2026),
    );

OnlinePlayerSummary _player(String id, String username) =>
    OnlinePlayerSummary(id: id, username: username, displayName: username);
