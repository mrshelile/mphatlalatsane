import 'dart:async';

import 'package:data_layer/data_layer.dart';

class FakeOnlineGameRepository implements OnlineGameRepository {
  FakeOnlineGameRepository({
    Map<String, OnlineGame> games = const {},
    Map<String, List<OnlineGameMove>> moves = const {},
    this.currentUserId,
  }) : games = Map.of(games),
       moves = {
         for (final entry in moves.entries)
           entry.key: List<OnlineGameMove>.of(entry.value),
       };

  final Map<String, OnlineGame> games;
  final Map<String, List<OnlineGameMove>> moves;
  final String? currentUserId;
  final Map<String, OnlinePlayerSummary> players = {};
  final Map<String, List<_FakeWatch>> gameWatches = {};
  final List<_FakeWatch> lobbyWatches = [];

  int getWaitingGamesCalls = 0;
  int getPlayersByIdsCalls = 0;
  int getGameCalls = 0;
  int getMovesCalls = 0;
  int createGameCalls = 0;
  int joinGameCalls = 0;
  int cancelGameCalls = 0;
  int submitMoveCalls = 0;
  int resignCalls = 0;
  int claimTimeoutCalls = 0;
  int cancelledWatches = 0;
  Iterable<String> lastPlayerIds = const [];

  OnlineGameRepositoryFailure? getWaitingGamesFailure;
  OnlineGameRepositoryFailure? joinGameFailure;
  OnlineGameRepositoryFailure? submitMoveFailure;
  OnlineGameActionResult submitMoveResult = const OnlineGameActionResult(
    status: OnlineGameStatus.active,
    accepted: true,
  );
  Completer<OnlineGameActionResult>? submitMoveCompleter;
  String nextCreatedGameId = 'created-game';

  @override
  Duration serverTimeOffset = Duration.zero;

  @override
  Future<List<OnlineGame>> getWaitingGames() async {
    getWaitingGamesCalls++;
    final failure = getWaitingGamesFailure;
    if (failure != null) throw failure;
    return games.values
        .where((game) => game.status == OnlineGameStatus.waiting)
        .toList();
  }

  @override
  Future<Map<String, OnlinePlayerSummary>> getPlayersByIds(
    Iterable<String> userIds,
  ) async {
    getPlayersByIdsCalls++;
    lastPlayerIds = userIds.toList();
    return {
      for (final id in userIds)
        if (players.containsKey(id)) id: players[id]!,
    };
  }

  @override
  Future<OnlineGame> getGame(String gameId) async {
    getGameCalls++;
    final game = games[gameId];
    if (game == null) {
      throw const OnlineGameRepositoryFailure(message: 'Missing game.');
    }
    return game;
  }

  @override
  Future<List<OnlineGameMove>> getMoves(String gameId) async {
    getMovesCalls++;
    return List.of(moves[gameId] ?? const []);
  }

  @override
  OnlineGameWatch watchLobby() {
    final watch = _FakeWatch(_onWatchCancelled);
    lobbyWatches.add(watch);
    return watch.value;
  }

  @override
  OnlineGameWatch watchGame(String gameId) {
    final watch = _FakeWatch(_onWatchCancelled);
    gameWatches.putIfAbsent(gameId, () => []).add(watch);
    return watch.value;
  }

  void emitLobbyChange() {
    for (final watch in lobbyWatches) {
      watch.emitChange();
    }
  }

  void emitGameChange(String gameId, {OnlineGameConnectionStatus? status}) {
    final watches = gameWatches[gameId] ?? const [];
    if (status != null) {
      for (final watch in watches) {
        watch.emitStatus(status);
      }
      return;
    }
    for (final watch in watches) {
      watch.emitChange();
    }
  }

  void _onWatchCancelled() {
    cancelledWatches++;
  }

  @override
  Future<String> createGame({
    required OnlineGameColor color,
    required int baseSeconds,
    required int incrementSeconds,
  }) async {
    createGameCalls++;
    return nextCreatedGameId;
  }

  @override
  Future<void> joinGame(String gameId) async {
    joinGameCalls++;
    final failure = joinGameFailure;
    if (failure != null) throw failure;
  }

  @override
  Future<void> cancelGame(String gameId) async {
    cancelGameCalls++;
  }

  @override
  Future<DateTime> getServerTime() async => DateTime.utc(2026);

  @override
  Future<OnlineGameActionResult> submitMove({
    required String gameId,
    required String uci,
    required int expectedPly,
  }) async {
    submitMoveCalls++;
    final failure = submitMoveFailure;
    if (failure != null) throw failure;
    return submitMoveCompleter == null
        ? submitMoveResult
        : submitMoveCompleter!.future;
  }

  @override
  Future<OnlineGameActionResult> resign(String gameId) async {
    resignCalls++;
    return const OnlineGameActionResult(
      status: OnlineGameStatus.finished,
      result: OnlineGameResult.black,
      termination: 'resignation',
    );
  }

  @override
  Future<OnlineGameActionResult> claimTimeout(String gameId) async {
    claimTimeoutCalls++;
    return const OnlineGameActionResult(
      status: OnlineGameStatus.finished,
      result: OnlineGameResult.black,
      termination: 'timeout',
    );
  }
}

class _FakeWatch {
  _FakeWatch(this.onCancel) {
    value = OnlineGameWatch(
      changes: changes.stream,
      connectionStatus: statuses.stream,
      onCancel: () async {
        await changes.close();
        await statuses.close();
        onCancel();
      },
    );
  }

  final void Function() onCancel;
  final StreamController<void> changes = StreamController<void>.broadcast(
    sync: true,
  );
  final StreamController<OnlineGameConnectionStatus> statuses =
      StreamController<OnlineGameConnectionStatus>.broadcast(sync: true);
  late final OnlineGameWatch value;

  void emitChange() => changes.add(null);

  void emitStatus(OnlineGameConnectionStatus status) => statuses.add(status);
}
