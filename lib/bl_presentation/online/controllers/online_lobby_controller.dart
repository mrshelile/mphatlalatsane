import 'dart:async';

import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_controller_state.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';

final onlineLobbyControllerProvider =
    NotifierProvider.autoDispose<OnlineLobbyController, OnlineLobbyState>(
      OnlineLobbyController.new,
    );

class OnlineLobbyController extends AutoDisposeNotifier<OnlineLobbyState> {
  Timer? _refreshTimer;
  OnlineGameWatch? _watch;
  StreamSubscription<void>? _changesSubscription;
  StreamSubscription<OnlineGameConnectionStatus>? _statusSubscription;
  bool _disposed = false;
  bool _loading = false;

  OnlineGameRepository get _repository =>
      ref.read(onlineGameRepositoryProvider);

  @override
  OnlineLobbyState build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
      _refreshTimer?.cancel();
      unawaited(_cancelWatch());
    });

    _refreshTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => unawaited(refresh()),
    );
    unawaited(Future<void>.microtask(_initialize));
    return const OnlineLobbyState(isLoading: true);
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
    if (_disposed || _loading) return;
    _loading = true;
    state = state.copyWith(
      isLoading: state.openGames.isEmpty && state.myWaitingGames.isEmpty,
      errorMessage: null,
      actionErrorMessage: preserveActionError ? state.actionErrorMessage : null,
    );
    try {
      final games = await _repository.getWaitingGames();
      final userId = ref.read(currentUserProvider)?.id;
      final hostIds = games
          .map((game) => game.whiteId ?? game.blackId)
          .whereType<String>()
          .toSet();
      final players = await _repository.getPlayersByIds(hostIds);
      if (_disposed) return;

      state = state.copyWith(
        isLoading: false,
        openGames: games,
        myWaitingGames: userId == null
            ? const []
            : games
                  .where(
                    (game) =>
                        game.isWaiting &&
                        (game.whiteId == userId || game.blackId == userId),
                  )
                  .toList(),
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
    } finally {
      _loading = false;
    }
  }

  Future<String?> createGame({
    required OnlineGameColor color,
    required int baseSeconds,
    required int incrementSeconds,
  }) async {
    if (state.isActionLoading) return null;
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
      state = state.copyWith(actionErrorMessage: failure.message);
    } on Exception {
      state = state.copyWith(
        actionErrorMessage: 'The game could not be created. Please retry.',
      );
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
      succeeded = true;
    } on OnlineGameRepositoryFailure catch (failure) {
      if (!_disposed)
        state = state.copyWith(actionErrorMessage: failure.message);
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
      if (!_disposed)
        state = state.copyWith(actionErrorMessage: failure.message);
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
