// Freezed factory declarations require class names despite this lint.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:data_layer/src/models/online_game.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'online_game_repository.freezed.dart';

abstract interface class OnlineGameRepository {
  Future<List<OnlineGame>> getWaitingGames();

  Future<List<OnlineGame>> getMyActiveGames();

  /// Fetches the requested profiles together so lobby rows do not cause N+1
  /// profile queries. Missing or inaccessible profiles are omitted.
  Future<Map<String, OnlinePlayerSummary>> getPlayersByIds(
    Iterable<String> userIds,
  );

  Future<OnlineGame> getGame(String gameId);

  Future<List<OnlineGameMove>> getMoves(String gameId);

  Future<OnlineDrawOffer?> getLatestDrawOffer(String gameId);

  /// Emits invalidation signals for the lobby; callers should refetch waiting
  /// games after each event.
  OnlineGameWatch watchLobby();

  /// Create this watch after loading the initial game and moves. The channel
  /// subscribes when either stream is listened to.
  OnlineGameWatch watchGame(String gameId);

  Future<String> createGame({
    required OnlineGameColor color,
    required int baseSeconds,
    required int incrementSeconds,
  });

  Future<void> joinGame(String gameId);

  Future<void> cancelGame(String gameId);

  Future<DateTime> getServerTime();

  Duration get serverTimeOffset;

  Future<OnlineGameActionResult> submitMove({
    required String gameId,
    required String uci,
    required int expectedPly,
  });

  Future<OnlineGameActionResult> resign(String gameId);

  Future<OnlineGameActionResult> claimTimeout(String gameId);

  Future<OnlineDrawOffer> offerDraw(String gameId);

  Future<OnlineGameActionResult> respondToDraw({
    required String offerId,
    required bool accept,
  });
}

enum OnlineGameConnectionStatus { subscribed, channelError, closed, timedOut }

class OnlineGameWatch {
  const OnlineGameWatch({
    required this.changes,
    required this.connectionStatus,
    required this.onCancel,
  });

  final Stream<void> changes;
  final Stream<OnlineGameConnectionStatus> connectionStatus;
  final Future<void> Function() onCancel;

  Future<void> cancel() => onCancel();
}

@freezed
abstract class OnlineGameRepositoryFailure
    with _$OnlineGameRepositoryFailure
    implements Exception {
  const factory OnlineGameRepositoryFailure({required String message}) =
      _OnlineGameRepositoryFailure;
}
