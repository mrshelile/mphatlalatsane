import 'package:chess_engine/chess_engine.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chess_state.freezed.dart';

@freezed
abstract class ChessState with _$ChessState {
  const ChessState._();

  const factory ChessState({
    required Position position,
    required String whiteName,
    required String blackName,
    required int timeControlSeconds,
    required int whiteSeconds,
    required int blackSeconds,
    @Default(<String>[]) List<String> san,
    @Default(<String>[]) List<String> positionKeys,

    /// Black pieces captured by White.
    @Default(<Piece>[]) List<Piece> capturedByWhite,

    /// White pieces captured by Black.
    @Default(<Piece>[]) List<Piece> capturedByBlack,
    int? selected,
    @Default(<Move>[]) List<Move> legalMoves,
    Move? lastMove,
    @Default(<Move>[]) List<Move> promotionMoves,
    @Default(GameOutcome.ongoing) GameOutcome outcome,
    PieceColor? winner,
    @Default(false) bool saveFailed,
  }) = _ChessState;

  bool get isOver => outcome != GameOutcome.ongoing;
  bool get isTimed => timeControlSeconds > 0;
}
