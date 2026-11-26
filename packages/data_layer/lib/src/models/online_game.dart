// Freezed factory declarations require class names despite this lint.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:freezed_annotation/freezed_annotation.dart';

part 'online_game.freezed.dart';

enum OnlineGameColor { white, black, random }

enum OnlineGameStatus { waiting, active, finished, aborted }

enum OnlineGameTurn { white, black }

enum OnlineGameResult { white, black, draw }

enum OnlineDrawOfferStatus { pending, accepted, declined, invalidated }

class OnlineDrawOffer {
  const OnlineDrawOffer({
    required this.id,
    required this.gameId,
    required this.offeredBy,
    required this.status,
    required this.createdAt,
    this.resolvedAt,
  });

  final String id;
  final String gameId;
  final String offeredBy;
  final OnlineDrawOfferStatus status;
  final DateTime createdAt;
  final DateTime? resolvedAt;
}

@freezed
abstract class OnlineGame with _$OnlineGame {
  const factory OnlineGame({
    required String id,
    required String gameType,
    required OnlineGameStatus status,
    required String? whiteId,
    required int baseSeconds,
    required int incrementSeconds,
    required String fen,
    required OnlineGameTurn turn,
    required int ply,
    required DateTime createdAt,
    String? blackId,
    int? whiteMs,
    int? blackMs,
    DateTime? lastMoveAt,
    OnlineGameResult? result,
    String? termination,
    DateTime? startedAt,
    DateTime? finishedAt,
  }) = _OnlineGame;

  const OnlineGame._();

  bool get isWaiting => status == OnlineGameStatus.waiting;

  bool get hasOpponent => whiteId != null && blackId != null;

  OnlineGameColor? colorOf(String userId) {
    if (whiteId == userId) return OnlineGameColor.white;
    if (blackId == userId) return OnlineGameColor.black;
    return null;
  }

  String? opponentId(String userId) => switch (colorOf(userId)) {
    OnlineGameColor.white => blackId,
    OnlineGameColor.black => whiteId,
    null => null,
    OnlineGameColor.random => null,
  };

  int get effectiveWhiteMs => whiteMs ?? baseSeconds * 1000;

  int get effectiveBlackMs => blackMs ?? baseSeconds * 1000;
}

@freezed
abstract class OnlineGameMove with _$OnlineGameMove {
  const factory OnlineGameMove({
    required String gameId,
    required int ply,
    required String uci,
    required String san,
    required String fenAfter,
    required int whiteMs,
    required int blackMs,
  }) = _OnlineGameMove;
}

@freezed
abstract class OnlinePlayerSummary with _$OnlinePlayerSummary {
  const factory OnlinePlayerSummary({
    required String id,
    required String username,
    required String displayName,
    String? avatarUrl,
    String? country,
  }) = _OnlinePlayerSummary;
}

@freezed
abstract class OnlineGameActionResult with _$OnlineGameActionResult {
  const factory OnlineGameActionResult({
    required OnlineGameStatus status,
    bool? accepted,
    int? ply,
    OnlineGameResult? result,
    String? termination,
    int? whiteMs,
    int? blackMs,
  }) = _OnlineGameActionResult;
}
