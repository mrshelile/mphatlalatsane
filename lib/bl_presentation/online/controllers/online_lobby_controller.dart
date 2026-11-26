import 'dart:async';

import 'package:data_layer/data_layer.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_controller_state.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';

final AutoDisposeNotifierProvider<OnlineLobbyController, OnlineLobbyState>
onlineLobbyControllerProvider =
    NotifierProvider.autoDispose<OnlineLobbyController, OnlineLobbyState>(
      OnlineLobbyController.new,
    );

class OnlineLobbyController extends AutoDisposeNotifier<OnlineLobbyState>
    with WidgetsBindingObserver {
  Timer? _refreshTimer;
  OnlineGameWatch? _watch;
  StreamSubscription<void>? _changesSubscription;
  StreamSubscription<OnlineGameConnectionStatus>? _statusSubscription;
  bool _disposed = false;
  Future<void>? _refreshFuture;
  bool _refreshQueued = false;
  bool _preserveActionErrorQueued = false;
  bool _active = true;

  OnlineGameRepository get _repository =>
      ref.read(onlineGameRepositoryProvider);

  @override
  OnlineLobbyState build() {
    _disposed = false;
    _active = true;
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      _disposed = true;
      _stopRefreshTimer();
      WidgetsBinding.instance.removeObserver(this);
      unawaited(_cancelWatch());
    });

    _startRefreshTimer();
    unawaited(Future<void>.microtask(_initialize));
    return const OnlineLobbyState(isLoading: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _active = true;
      _startRefreshTimer();
      unawaited(refresh());
    } else if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _active = false;
      _stopRefreshTimer();
    }
  }

  void _startRefreshTimer() {
    if (!_active || _disposed || _refreshTimer != null) return;
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => unawaited(refresh()),
    );
  }

  void _stopRefreshTimer() {
    _refreshTimer?.cancel();
    _refreshTimer = null;
  }

  Future<void> _initialize() async {
    await refresh();
    if (_disposed) return;

    _watch = _repository.watchLobby();
    _changesSubscription = _watch!.changes.listen((_) {
      unawaited(refresh());
    });
    _statusSubscription = _watch!.connectionStatus.listen((status) {
      if (status != OnlineGameConnectionStatus.subscribed) {
        unawaited(refresh());
      }
    });
  }

  Future<void> refresh({bool preserveActionError = false}) async {
    if (_disposed) return;
    final runningRefresh = _refreshFuture;
    if (runningRefresh != null) {
      _refreshQueued = true;
      _preserveActionErrorQueued |= preserveActionError;
      return await runningRefresh;
    }

    final completer = Completer<void>();
    _refreshFuture = completer.future;
    unawaited(_runRefreshLoop(completer, preserveActionError));
    return await completer.future;
  }

  Future<void> _runRefreshLoop(
    Completer<void> completer,
    bool preserveActionError,
  ) async {
    var shouldPreserveActionError = preserveActionError;
    do {
      _refreshQueued = false;
      await _refreshOnce(shouldPreserveActionError);
      shouldPreserveActionError = _preserveActionErrorQueued;
      _preserveActionErrorQueued = false;
    } while (_refreshQueued && !_disposed);
    _refreshFuture = null;
    completer.complete();
  }

  Future<void> _refreshOnce(bool preserveActionError) async {
    if (_disposed) return;
    state = state.copyWith(
      isLoading: state.openGames.isEmpty && state.myWaitingGames.isEmpty,
      errorMessage: null,
      actionErrorMessage: preserveActionError ? state.actionErrorMessage : null,
    );
    try {
      final games = await _repository.getWaitingGames();
      final myActiveGames = await _repository.getMyActiveGames();
      final userId = ref.read(currentUserProvider)?.id;
      final hostIds = games
          .map((game) => game.whiteId ?? game.blackId)
          .whereType<String>()
          .toSet();
      final players = await _repository.getPlayersByIds(hostIds);
      if (_disposed) return;
      final myWaitingGames = userId == null
          ? const <OnlineGame>[]
          : games
                .where(
                  (game) =>
                      game.isWaiting &&
                      (game.whiteId == userId || game.blackId == userId),
                )
                .toList();
      final openGames = userId == null
          ? games
          : games
                .where(
                  (game) => game.whiteId != userId && game.blackId != userId,
                )
                .toList();

      state = state.copyWith(
        isLoading: false,
        openGames: openGames,
        myWaitingGames: myWaitingGames,
        myActiveGames: myActiveGames,
        playersById: players,
      );
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) {
        state = state.copyWith(isLoading: false, errorMessage: failure.message);
      }
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'The lobby could not be loaded. Please retry.',
        );
      }
    }
  }

  Future<String?> createGame({
    required OnlineGameColor color,
    required int baseSeconds,
    required int incrementSeconds,
  }) async {
    if (state.isActionLoading) return null;
    if (state.myWaitingGames.isNotEmpty) {
      state = state.copyWith(
        actionErrorMessage: 'You already have a waiting game.',
      );
      return null;
    }
    state = state.copyWith(isActionLoading: true, actionErrorMessage: null);
    try {
      final gameId = await _repository.createGame(
        color: color,
        baseSeconds: baseSeconds,
        incrementSeconds: incrementSeconds,
      );
      await refresh();
      return gameId;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) {
        state = state.copyWith(actionErrorMessage: failure.message);
      }
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          actionErrorMessage: 'The game could not be created. Please retry.',
        );
      }
    } finally {
      if (!_disposed) state = state.copyWith(isActionLoading: false);
    }
    return null;
  }

  Future<bool> joinGame(String gameId) async {
    if (state.isActionLoading) return false;
    state = state.copyWith(isActionLoading: true, actionErrorMessage: null);
    var succeeded = false;
    try {
      await _repository.joinGame(gameId);
      final joinedGame = await _repository.getGame(gameId);
      if (!joinedGame.hasOpponent ||
          joinedGame.status != OnlineGameStatus.active) {
        throw const OnlineGameRepositoryFailure(
          message: 'This game is not available.',
        );
      }
      succeeded = true;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) {
        state = state.copyWith(actionErrorMessage: failure.message);
      }
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          actionErrorMessage: 'This game is not available. Please retry.',
        );
      }
    } finally {
      await refresh(preserveActionError: !succeeded);
      if (!_disposed) state = state.copyWith(isActionLoading: false);
    }
    return succeeded;
  }

  Future<bool> cancelGame(String gameId) async {
    if (state.isActionLoading) return false;
    state = state.copyWith(isActionLoading: true, actionErrorMessage: null);
    try {
      await _repository.cancelGame(gameId);
      await refresh();
      return true;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed) {
        state = state.copyWith(actionErrorMessage: failure.message);
      }
    } on Exception {
      if (!_disposed) {
        state = state.copyWith(
          actionErrorMessage: 'The game could not be cancelled. Please retry.',
        );
      }
    } finally {
      if (!_disposed) state = state.copyWith(isActionLoading: false);
    }
    return false;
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
