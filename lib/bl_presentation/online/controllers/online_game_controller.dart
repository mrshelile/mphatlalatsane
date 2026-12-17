import 'dart:async';

import 'package:chess_engine/chess_engine.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_clock.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_controller_state.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/online_game_reconciliation.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/uci.dart';

final AutoDisposeNotifierProviderFamily<
  OnlineGameController,
  OnlineGameState,
  String
>
onlineGameControllerProvider = NotifierProvider.autoDispose
    .family<OnlineGameController, OnlineGameState, String>(
      OnlineGameController.new,
    );

class OnlineGameController
    extends AutoDisposeFamilyNotifier<OnlineGameState, String>
    with WidgetsBindingObserver {
  static const _connectionGracePeriod = Duration(seconds: 30);

  late String _gameId;
  Timer? _clockTimer;
  Timer? _connectionTimer;
  DateTime? _connectionDeadline;
  OnlineGameWatch? _watch;
  StreamSubscription<void>? _changesSubscription;
  StreamSubscription<OnlineGameConnectionStatus>? _statusSubscription;
  bool _disposed = false;
  bool _actionInFlight = false;
  bool _reconnecting = false;
  bool _connectionAvailable = true;
  bool _automaticResignationPending = false;
  bool _automaticResignationInFlight = false;
  Future<bool>? _refreshFuture;
  bool _refreshQueued = false;
  bool _preserveErrorQueued = false;

  OnlineGameRepository get _repository =>
      ref.read(onlineGameRepositoryProvider);

  @override
  OnlineGameState build(String gameId) {
    _gameId = gameId;
    _disposed = false;
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      _disposed = true;
      _clockTimer?.cancel();
      _connectionTimer?.cancel();
      WidgetsBinding.instance.removeObserver(this);
      unawaited(_cancelWatch());
    });
    unawaited(Future<void>.microtask(_initialize));
    return const OnlineGameState();
  }

  Future<void> _initialize() async {
    await refresh();
  }

  void _subscribe() {
    if (_disposed || _watch != null) return;
    final watch = _repository.watchGame(_gameId);
    _watch = watch;
    _statusSubscription = watch.connectionStatus.listen(_onConnectionStatus);
    _changesSubscription = watch.changes.listen((_) {
      unawaited(_refreshFromServer());
    });
  }

  void _onConnectionStatus(OnlineGameConnectionStatus status) {
    if (_disposed) {
      return;
    }
    if (status == OnlineGameConnectionStatus.subscribed) {
      _connectionAvailable = true;
      if (!_automaticResignationPending) _clearConnectionCountdown();
      if (!_reconnecting && _automaticResignationPending) {
        unawaited(_attemptAutomaticResignation());
      }
      return;
    }
    _connectionAvailable = false;
    _startConnectionCountdown();
    if (_reconnecting) return;
    unawaited(_reconnect());
  }

  Future<void> _reconnect() async {
    if (_disposed || _reconnecting) return;
    _reconnecting = true;
    state = state.copyWith(
      phase: OnlineGamePhase.reconnecting,
      errorMessage: null,
    );
    await _cancelWatch();
    _subscribe();
    final loaded = await _refreshFromServer();
    if (!loaded && !_disposed) {
      state = state.copyWith(phase: OnlineGamePhase.error);
    } else if (!_disposed &&
        state.phase == OnlineGamePhase.reconnecting &&
        state.game != null) {
      state = state.copyWith(phase: _phaseFor(state.game!.status));
    }
    _reconnecting = false;
    if (_connectionAvailable && _automaticResignationPending) {
      unawaited(_attemptAutomaticResignation());
    }
  }

  void _startConnectionCountdown() {
    if (state.game?.status != OnlineGameStatus.active ||
        _connectionDeadline != null) {
      return;
    }
    _connectionDeadline = ref
        .read(onlineNowProvider)()
        .add(_connectionGracePeriod);
    _setConnectionCountdown(_connectionGracePeriod.inSeconds);
    _connectionTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_disposed || _connectionAvailable) return;
      final remaining = _connectionDeadline!
          .difference(ref.read(onlineNowProvider)())
          .inSeconds;
      _setConnectionCountdown(remaining < 0 ? 0 : remaining);
      if (remaining <= 0) {
        _connectionTimer?.cancel();
        _connectionTimer = null;
        _automaticResignationPending = true;
        unawaited(_attemptAutomaticResignation());
      }
    });
  }

  void _setConnectionCountdown(int? seconds) {
    if (_disposed) return;
    ref.read(connectionCountdownProvider(_gameId).notifier).state = seconds;
  }

  void _clearConnectionCountdown() {
    _connectionTimer?.cancel();
    _connectionTimer = null;
    _connectionDeadline = null;
    _setConnectionCountdown(null);
  }

  Future<void> _attemptAutomaticResignation() async {
    if (_disposed ||
        !_automaticResignationPending ||
        _automaticResignationInFlight ||
        _reconnecting ||
        !_connectionAvailable ||
        state.game?.status != OnlineGameStatus.active) {
      return;
    }
    _automaticResignationInFlight = true;
    final resigned = await _runGameAction(_repository.resign);
    _automaticResignationInFlight = false;
    if (_disposed) return;
    if (resigned || state.game?.status != OnlineGameStatus.active) {
      _automaticResignationPending = false;
      _clearConnectionCountdown();
    }
  }

  Future<bool> refresh() async {
    final loaded = await _refreshFromServer();
    if (loaded && !_disposed && _watch == null) _subscribe();
    return loaded;
  }

  Future<bool> _refreshFromServer({bool preserveError = false}) {
    if (_disposed) return Future.value(false);
    final runningRefresh = _refreshFuture;
    if (runningRefresh != null) {
      _refreshQueued = true;
      _preserveErrorQueued |= preserveError;
      return runningRefresh;
    }

    final completer = Completer<bool>();
    _refreshFuture = completer.future;
    unawaited(_runRefreshLoop(completer, preserveError));
    return completer.future;
  }

  Future<void> _runRefreshLoop(
    Completer<bool> completer,
    bool preserveError,
  ) async {
    var loaded = false;
    var shouldPreserveError = preserveError;
    do {
      _refreshQueued = false;
      loaded = await _fetchAndApply(preserveError: shouldPreserveError);
      shouldPreserveError = _preserveErrorQueued;
      _preserveErrorQueued = false;
    } while (_refreshQueued && !_disposed);
    _refreshFuture = null;
    completer.complete(loaded);
  }

  Future<bool> _fetchAndApply({bool preserveError = false}) async {
    if (_disposed) return false;
    final repository = _repository;
    try {
      final game = await repository.getGame(_gameId);
      final incomingMoves = await repository.getMoves(_gameId);
      await repository.getServerTime();
      final drawOffer = await repository.getLatestDrawOffer(_gameId);
      if (_disposed) return false;

      final currentGame = state.game;
      state = state.copyWith(drawOffer: drawOffer);
      if (currentGame != null && !shouldApplyGameUpdate(currentGame, game)) {
        return true;
      }

      var merged = mergeMoves(state.moves, incomingMoves);
      if (merged.shouldRefetchAll || merged.moves.length != game.ply) {
        final allMoves = await repository.getMoves(_gameId);
        merged = mergeMoves(const [], allMoves);
      }
      if (merged.shouldRefetchAll || merged.moves.length != game.ply) {
        throw const OnlineGameRepositoryFailure(
          message: 'The move history is incomplete. Please retry.',
        );
      }

      final position = Position.fromFen(game.fen);
      final clock = calculateOnlineClock(
        game: game,
        serverTimeOffset: repository.serverTimeOffset,
        localNow: ref.read(onlineNowProvider)(),
        userId: ref.read(currentUserProvider)?.id,
      );
      state = state.copyWith(
        phase: _phaseFor(game.status),
        game: game,
        moves: merged.moves,
        confirmedPosition: position,
        displayPosition: position,
        clock: clock,
        hasUnconfirmedMove: false,
        errorMessage: preserveError ? state.errorMessage : null,
      );
      _syncClockTicker(game.status);
      if (game.status == OnlineGameStatus.finished) {
        _automaticResignationPending = false;
        _clearConnectionCountdown();
        await _persistFinishedGame(game, merged.moves, repository);
      }
      return true;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) {
        state = state.copyWith(
          phase: OnlineGamePhase.error,
          errorMessage: failure.message,
        );
      }
      return false;
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          phase: OnlineGamePhase.error,
          errorMessage: 'The game could not be loaded. Please retry.',
        );
      }
      return false;
    }
  }

  Future<void> _persistFinishedGame(
    OnlineGame game,
    List<OnlineGameMove> moves,
    OnlineGameRepository onlineRepository,
  ) async {
    try {
      final historyRepository = ref.read(gameRepositoryProvider);
      final result = switch (game.result) {
        OnlineGameResult.white => '1-0',
        OnlineGameResult.black => '0-1',
        OnlineGameResult.draw => '1/2-1/2',
        null => throw const OnlineGameRepositoryFailure(
          message: 'The finished game has no result.',
        ),
      };
      final playerIds = <String>{
        if (game.whiteId != null) game.whiteId!,
        if (game.blackId != null) game.blackId!,
      };
      final players = await onlineRepository.getPlayersByIds(playerIds);
      await historyRepository.saveGame(
        GameRecord(
          onlineGameId: game.id,
          whiteName:
              players[game.whiteId]?.displayName ??
              players[game.whiteId]?.username ??
              'White',
          blackName:
              players[game.blackId]?.displayName ??
              players[game.blackId]?.username ??
              'Black',
          result: result,
          outcome: game.termination ?? 'finished',
          moves: moves.map((move) => move.san).toList(),
          playedAt: game.finishedAt ?? game.startedAt ?? game.createdAt,
          timeControlSeconds: game.baseSeconds,
        ),
      );
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          errorMessage:
              state.errorMessage ??
              'The game finished, but could not be saved to local history.',
        );
      }
    }
  }

  Future<bool> submitMove(Move move) async {
    if (_actionInFlight || state.phase != OnlineGamePhase.active) return false;
    final game = state.game;
    final position = state.confirmedPosition;
    if (game == null || position == null) return false;

    final uci = onlineMoveToUci(move);
    Move? legalMove;
    for (final candidate in position.legalMovesFrom(move.from)) {
      if (onlineMoveToUci(candidate) == uci) {
        legalMove = candidate;
        break;
      }
    }
    if (legalMove == null) {
      state = state.copyWith(errorMessage: 'That move is not legal.');
      return false;
    }

    _actionInFlight = true;
    state = state.copyWith(
      isActionInFlight: true,
      hasUnconfirmedMove: true,
      displayPosition: position.apply(legalMove),
      errorMessage: null,
    );
    try {
      final result = await _repository.submitMove(
        gameId: _gameId,
        uci: uci,
        expectedPly: game.ply,
      );
      if (result.accepted == false) {
        final timedOut = result.termination == 'timeout';
        _rollbackMove(
          timedOut
              ? 'The game ended on time.'
              : 'The move was not accepted. The game has been refreshed.',
        );
        await _refreshFromServer(preserveError: true);
        return false;
      }

      await _refreshFromServer();
      return true;
    } on OnlineGameRepositoryFailure catch (failure) {
      _rollbackMove(failure.message);
      await _refreshFromServer(preserveError: true);
      return false;
    } on Exception {
      _rollbackMove('Connection problem. The move was not accepted.');
      await _refreshFromServer(preserveError: true);
      return false;
    } finally {
      _actionInFlight = false;
      if (!_disposed) state = state.copyWith(isActionInFlight: false);
      if (_automaticResignationPending && !_automaticResignationInFlight) {
        unawaited(_attemptAutomaticResignation());
      }
    }
  }

  Future<bool> resign() {
    if (state.phase != OnlineGamePhase.active) return Future.value(false);
    return _runGameAction(_repository.resign);
  }

  Future<bool> claimTimeout() {
    if (state.clock?.canClaimTimeout != true) return Future.value(false);
    return _runGameAction(_repository.claimTimeout);
  }

  Future<bool> offerDraw() async {
    if (_actionInFlight || state.phase != OnlineGamePhase.active) return false;
    final game = state.game;
    final userId = ref.read(currentUserProvider)?.id;
    final existing = state.drawOffer;
    if (game == null ||
        userId == null ||
        game.colorOf(userId) == null ||
        existing?.status == OnlineDrawOfferStatus.pending) {
      return false;
    }

    _actionInFlight = true;
    state = state.copyWith(isActionInFlight: true, errorMessage: null);
    try {
      await _repository.offerDraw(_gameId);
      await _refreshFromServer();
      return true;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) state = state.copyWith(errorMessage: failure.message);
      await _refreshFromServer(preserveError: true);
      return false;
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          errorMessage: 'The draw offer could not be sent. Please retry.',
        );
      }
      await _refreshFromServer(preserveError: true);
      return false;
    } finally {
      _actionInFlight = false;
      if (!_disposed) state = state.copyWith(isActionInFlight: false);
    }
  }

  Future<bool> respondToDraw({required bool accept}) {
    final offer = state.drawOffer;
    final userId = ref.read(currentUserProvider)?.id;
    if (state.phase != OnlineGamePhase.active ||
        offer == null ||
        offer.status != OnlineDrawOfferStatus.pending ||
        userId == null ||
        offer.offeredBy == userId) {
      return Future.value(false);
    }
    return _runGameAction(
      (_) => _repository.respondToDraw(offerId: offer.id, accept: accept),
    );
  }

  Future<bool> _runGameAction(
    Future<OnlineGameActionResult> Function(String) action,
  ) async {
    if (_actionInFlight || state.game == null) return false;
    _actionInFlight = true;
    state = state.copyWith(isActionInFlight: true, errorMessage: null);
    try {
      final result = await action(_gameId);
      if (result.accepted == false) {
        if (!_disposed) {
          state = state.copyWith(
            errorMessage:
                'The action was not accepted. The game has been refreshed.',
          );
        }
        await _refreshFromServer(preserveError: true);
        return false;
      }
      await _refreshFromServer();
      return true;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) state = state.copyWith(errorMessage: failure.message);
      await _refreshFromServer(preserveError: true);
      return false;
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          errorMessage: 'Connection problem. The action was not accepted.',
        );
      }
      await _refreshFromServer(preserveError: true);
      return false;
    } finally {
      _actionInFlight = false;
      if (!_disposed) state = state.copyWith(isActionInFlight: false);
    }
  }

  void _rollbackMove(String message) {
    if (_disposed) return;
    state = state.copyWith(
      displayPosition: state.confirmedPosition,
      hasUnconfirmedMove: false,
      errorMessage: message,
    );
  }

  void _syncClockTicker(OnlineGameStatus status) {
    _clockTimer?.cancel();
    _clockTimer = null;
    if (status != OnlineGameStatus.active) return;
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      refreshClockDisplay();
    });
  }

  void refreshClockDisplay() {
    if (_disposed) return;
    final game = state.game;
    if (game == null || game.status != OnlineGameStatus.active) return;
    final clock = calculateOnlineClock(
      game: game,
      serverTimeOffset: _repository.serverTimeOffset,
      localNow: ref.read(onlineNowProvider)(),
      userId: ref.read(currentUserProvider)?.id,
    );
    state = state.copyWith(clock: clock);
    if (clock.canClaimTimeout && !_actionInFlight) {
      unawaited(claimTimeout());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(refresh());
    }
  }

  Future<void> _cancelWatch() async {
    await _changesSubscription?.cancel();
    await _statusSubscription?.cancel();
    _changesSubscription = null;
    _statusSubscription = null;
    final watch = _watch;
    _watch = null;
    await watch?.cancel();
  }
}

OnlineGamePhase _phaseFor(OnlineGameStatus status) => switch (status) {
  OnlineGameStatus.waiting => OnlineGamePhase.waitingForOpponent,
  OnlineGameStatus.active => OnlineGamePhase.active,
  OnlineGameStatus.finished => OnlineGamePhase.finished,
  OnlineGameStatus.aborted => OnlineGamePhase.aborted,
};
