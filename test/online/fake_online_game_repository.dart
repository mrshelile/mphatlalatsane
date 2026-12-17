import 'dart:async';

import 'package:data_layer/data_layer.dart';

class FakeOnlineGameRepository implements OnlineGameRepository {
  // Keep the explicit type name in this fixture constructor.
  // ignore: unnecessary_type_name_in_constructor
  FakeOnlineGameRepository({
    Map<String, OnlineGame> games = const {},
    Map<String, List<OnlineGameMove>> moves = const {},
    this.currentUserId,
    FakeOnlineDrawBackend? drawBackend,
  }) : _drawBackend = drawBackend ?? FakeOnlineDrawBackend(games: games),
       moves = {
         for (final entry in moves.entries)
           entry.key: List<OnlineGameMove>.of(entry.value),
       };

  final FakeOnlineDrawBackend _drawBackend;
  Map<String, OnlineGame> get games => _drawBackend.games;
  Map<String, OnlineDrawOffer> get drawOffers => _drawBackend.offers;
  final Map<String, List<OnlineGameMove>> moves;
  final String? currentUserId;
  final Map<String, OnlinePlayerSummary> players = {};
  final Map<String, List<_FakeWatch>> _gameWatches = {};
  final List<_FakeWatch> _lobbyWatches = [];

  int getWaitingGamesCalls = 0;
  int getPlayersByIdsCalls = 0;
  int getGameCalls = 0;
  int getMovesCalls = 0;
  int getServerTimeCalls = 0;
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
  Completer<OnlineGameActionResult>? resignCompleter;
  Completer<OnlineGameActionResult>? claimTimeoutCompleter;
  Completer<OnlineGame>? getGameCompleter;
  String nextCreatedGameId = 'created-game';

  int gameWatchCount(String gameId) => _gameWatches[gameId]?.length ?? 0;

  @override
  Future<OnlineDrawOffer?> getLatestDrawOffer(String gameId) async {
    final offer = drawOffers[gameId];
    return offer;
  }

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
  Future<List<OnlineGame>> getMyActiveGames() async => games.values
      .where(
        (game) =>
            game.status == OnlineGameStatus.active &&
            (game.whiteId == currentUserId || game.blackId == currentUserId),
      )
      .toList();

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
    final completer = getGameCompleter;
    if (completer != null) return await completer.future;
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
    _lobbyWatches.add(watch);
    return watch.value;
  }

  @override
  OnlineGameWatch watchGame(String gameId) {
    final watch = _FakeWatch(_onWatchCancelled);
    _gameWatches.putIfAbsent(gameId, () => []).add(watch);
    return watch.value;
  }

  void emitLobbyChange() {
    for (final watch in _lobbyWatches) {
      watch.emitChange();
    }
  }

  void emitGameChange(String gameId, {OnlineGameConnectionStatus? status}) {
    final watches = _gameWatches[gameId] ?? const [];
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
    final game = games[gameId];
    if (game == null) {
      throw const OnlineGameRepositoryFailure(message: 'Missing game.');
    }
    if (!game.hasOpponent && currentUserId != null) {
      final active = game.whiteId == null
          ? game.copyWith(
              whiteId: currentUserId,
              status: OnlineGameStatus.active,
              startedAt: DateTime.utc(2026),
              whiteMs: game.baseSeconds * 1000,
              blackMs: game.baseSeconds * 1000,
              lastMoveAt: DateTime.utc(2026),
            )
          : game.copyWith(
              blackId: currentUserId,
              status: OnlineGameStatus.active,
              startedAt: DateTime.utc(2026),
              whiteMs: game.baseSeconds * 1000,
              blackMs: game.baseSeconds * 1000,
              lastMoveAt: DateTime.utc(2026),
            );
      games[gameId] = active;
    }
  }

  @override
  Future<void> cancelGame(String gameId) async {
    cancelGameCalls++;
  }

  @override
  Future<DateTime> getServerTime() async {
    getServerTimeCalls++;
    return DateTime.utc(2026);
  }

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
        : await submitMoveCompleter!.future;
  }

  @override
  Future<OnlineGameActionResult> resign(String gameId) async {
    resignCalls++;
    final completer = resignCompleter;
    if (completer != null) return await completer.future;
    final game = games[gameId];
    final color = currentUserId == null ? null : game?.colorOf(currentUserId!);
    final result = color == OnlineGameColor.black
        ? OnlineGameResult.white
        : OnlineGameResult.black;
    if (game != null) {
      games[gameId] = game.copyWith(
        status: OnlineGameStatus.finished,
        result: result,
        termination: 'resignation',
        finishedAt: DateTime.utc(2026),
      );
    }
    return OnlineGameActionResult(
      status: OnlineGameStatus.finished,
      result: result,
      termination: 'resignation',
    );
  }

  @override
  Future<OnlineGameActionResult> claimTimeout(String gameId) async {
    claimTimeoutCalls++;
    final completer = claimTimeoutCompleter;
    if (completer != null) return await completer.future;
    final game = games[gameId];
    final result = game?.turn == OnlineGameTurn.white
        ? OnlineGameResult.black
        : OnlineGameResult.white;
    if (game != null) {
      games[gameId] = game.copyWith(
        status: OnlineGameStatus.finished,
        result: result,
        termination: 'timeout',
        finishedAt: DateTime.utc(2026),
        whiteMs: game.turn == OnlineGameTurn.white ? 0 : game.whiteMs,
        blackMs: game.turn == OnlineGameTurn.black ? 0 : game.blackMs,
      );
    }
    return OnlineGameActionResult(
      status: OnlineGameStatus.finished,
      result: result,
      termination: 'timeout',
    );
  }

  @override
  Future<OnlineDrawOffer> offerDraw(String gameId) async {
    final game = games[gameId];
    if (game == null ||
        game.status != OnlineGameStatus.active ||
        currentUserId == null ||
        game.colorOf(currentUserId!) == null ||
        drawOffers[gameId]?.status == OnlineDrawOfferStatus.pending) {
      throw const OnlineGameRepositoryFailure(
        message: 'Draw offer could not be sent.',
      );
    }
    final offer = OnlineDrawOffer(
      id: 'draw-offer-${_drawBackend.nextOfferId++}',
      gameId: gameId,
      offeredBy: currentUserId!,
      status: OnlineDrawOfferStatus.pending,
      createdAt: DateTime.utc(2026),
    );
    drawOffers[gameId] = offer;
    return offer;
  }

  @override
  Future<OnlineGameActionResult> respondToDraw({
    required String offerId,
    required bool accept,
  }) async {
    OnlineDrawOffer? offer;
    for (final candidate in drawOffers.values) {
      if (candidate.id == offerId) {
        offer = candidate;
        break;
      }
    }
    if (offer == null ||
        offer.status != OnlineDrawOfferStatus.pending ||
        currentUserId == null ||
        offer.offeredBy == currentUserId) {
      throw const OnlineGameRepositoryFailure(
        message: 'Draw offer is no longer available.',
      );
    }
    final game = games[offer.gameId];
    if (game == null ||
        game.status != OnlineGameStatus.active ||
        game.colorOf(currentUserId!) == null) {
      throw const OnlineGameRepositoryFailure(
        message: 'You cannot respond to this draw offer.',
      );
    }
    final resolved = OnlineDrawOffer(
      id: offer.id,
      gameId: offer.gameId,
      offeredBy: offer.offeredBy,
      status: accept
          ? OnlineDrawOfferStatus.accepted
          : OnlineDrawOfferStatus.declined,
      createdAt: offer.createdAt,
      resolvedAt: DateTime.utc(2026),
    );
    drawOffers[offer.gameId] = resolved;
    if (accept) {
      games[offer.gameId] = game.copyWith(
        status: OnlineGameStatus.finished,
        result: OnlineGameResult.draw,
        termination: 'agreement',
        finishedAt: DateTime.utc(2026),
      );
    }
    return OnlineGameActionResult(
      accepted: true,
      status: accept ? OnlineGameStatus.finished : OnlineGameStatus.active,
      result: accept ? OnlineGameResult.draw : null,
      termination: accept ? 'agreement' : null,
    );
  }
}

class FakeOnlineDrawBackend {
  // Keep the explicit type name in this fixture constructor.
  // ignore: unnecessary_type_name_in_constructor
  FakeOnlineDrawBackend({Map<String, OnlineGame> games = const {}})
    : games = Map.of(games);

  final Map<String, OnlineGame> games;
  final Map<String, OnlineDrawOffer> offers = {};
  int nextOfferId = 1;

  void recordMove(OnlineGame updatedGame, {required DateTime movedAt}) {
    games[updatedGame.id] = updatedGame;
    final offer = offers[updatedGame.id];
    if (offer?.status == OnlineDrawOfferStatus.pending) {
      offers[updatedGame.id] = OnlineDrawOffer(
        id: offer!.id,
        gameId: offer.gameId,
        offeredBy: offer.offeredBy,
        status: OnlineDrawOfferStatus.invalidated,
        createdAt: offer.createdAt,
        resolvedAt: movedAt,
      );
    }
  }
}

class _FakeWatch {
  // Keep the explicit type name in this fixture constructor.
  // ignore: unnecessary_type_name_in_constructor
  _FakeWatch(this.onCancel) {
    value = OnlineGameWatch(
      changes: changes.stream,
      connectionStatus: statuses.stream,
      onCancel: () async {
        isCancelled = true;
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
  bool isCancelled = false;

  void emitChange() {
    if (!isCancelled) changes.add(null);
  }

  void emitStatus(OnlineGameConnectionStatus status) {
    if (!isCancelled) statuses.add(status);
  }
}
