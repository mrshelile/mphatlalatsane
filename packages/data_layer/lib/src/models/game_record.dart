import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_record.freezed.dart';

/// A finished pass-and-play game.
@freezed
abstract class GameRecord with _$GameRecord {
  const factory GameRecord({
    int? id,
    required String whiteName,
    required String blackName,

    /// '1-0', '0-1' or '1/2-1/2'.
    required String result,

    /// Name of the engine `GameOutcome` (checkmate, timeout, ...).
    required String outcome,
    required List<String> moves,
    required DateTime playedAt,
    required int timeControlSeconds,
    String? onlineGameId,
  }) = _GameRecord;
}
