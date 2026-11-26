import 'package:chess_engine/chess_engine.dart';
import 'package:data_layer/data_layer.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_clock.dart';

// Freezed requires explicit type names for generated factory constructors.
// ignore_for_file: unnecessary_type_name_in_constructor

part 'online_controller_state.freezed.dart';

enum OnlineGamePhase {
  loading,
  waitingForOpponent,
  active,
  finished,
  aborted,
  reconnecting,
  error,
}

@freezed
abstract class OnlineLobbyState with _$OnlineLobbyState {
  const factory OnlineLobbyState({
    @Default(false) bool isLoading,
    @Default(false) bool isActionLoading,
    @Default(<OnlineGame>[]) List<OnlineGame> openGames,
    @Default(<OnlineGame>[]) List<OnlineGame> myWaitingGames,
    @Default(<OnlineGame>[]) List<OnlineGame> myActiveGames,
    @Default(<String, OnlinePlayerSummary>{})
    Map<String, OnlinePlayerSummary> playersById,
    String? errorMessage,
    String? actionErrorMessage,
  }) = _OnlineLobbyState;
}

@freezed
abstract class OnlineGameState with _$OnlineGameState {
  const factory OnlineGameState({
    @Default(OnlineGamePhase.loading) OnlineGamePhase phase,
    OnlineGame? game,
    @Default(<OnlineGameMove>[]) List<OnlineGameMove> moves,
    OnlineDrawOffer? drawOffer,
    Position? confirmedPosition,
    Position? displayPosition,
    OnlineClockReading? clock,
    @Default(false) bool isActionInFlight,
    @Default(false) bool hasUnconfirmedMove,
    String? errorMessage,
  }) = _OnlineGameState;
}
