import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_settings.freezed.dart';

@freezed
abstract class GameSettings with _$GameSettings {
  const factory GameSettings({
    @Default('Player 1') String whiteName,
    @Default('Player 2') String blackName,

    /// 0 = untimed.
    @Default(10) int timeMinutes,

    /// Seconds added after every move.
    @Default(0) int incrementSeconds,

    /// Rotate black's pieces 180° so the player sitting opposite reads them.
    @Default(true) bool rotateBlackPieces,
    @Default(true) bool showLegalMoves,
  }) = _GameSettings;
}

class GameSettingsController extends Notifier<GameSettings> {
  @override
  GameSettings build() => const GameSettings();

  void setWhiteName(String v) => state = state.copyWith(
    whiteName: v.trim().isEmpty ? 'Player 1' : v.trim(),
  );
  void setBlackName(String v) => state = state.copyWith(
    blackName: v.trim().isEmpty ? 'Player 2' : v.trim(),
  );
  void setTime(int minutes) => state = state.copyWith(timeMinutes: minutes);
  void setIncrement(int seconds) =>
      state = state.copyWith(incrementSeconds: seconds);
  void setRotateBlack(bool v) => state = state.copyWith(rotateBlackPieces: v);
  void setShowLegalMoves({required bool value}) =>
      state = state.copyWith(showLegalMoves: value);
}

final gameSettingsProvider =
    NotifierProvider<GameSettingsController, GameSettings>(
      GameSettingsController.new,
    );
