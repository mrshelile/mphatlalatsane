import 'dart:async';

import 'package:chess_engine/chess_engine.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mphatlalatsane/bl_presentation/play/controllers/game_settings.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_state.dart';

final AutoDisposeNotifierProvider<ChessController, ChessState> chessControllerProvider =
    NotifierProvider.autoDispose<ChessController, ChessState>(
        ChessController.new);

class ChessController extends AutoDisposeNotifier<ChessState> {
  Timer? _timer;

  @override
  ChessState build() {
    final dynamic settings = ref.read(gameSettingsProvider);
    final position = Position.initial();
    final int secs = (((settings.timeMinutes ?? settings.minutes ?? 0) as num)
            .toInt()) *
        60;

    ref.onDispose(() => _timer?.cancel());
    if (secs > 0) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }

    return ChessState(
      position: position,
      whiteName: settings.whiteName ?? settings.whitePlayerName ?? '',
      blackName: settings.blackName ?? settings.blackPlayerName ?? '',
      timeControlSeconds: secs,
      whiteSeconds: secs,
      blackSeconds: secs,
      positionKeys: [position.key],
    );
  }

  // ------------------------------------------------------------------ input

  void onSquareTap(int sq) {
    final dynamic current = state;
    if (current.isOver || current.promotionMoves.isNotEmpty) return;
    final pos = current.position;

    if (current.selected != null) {
      final List<dynamic> candidates = current.legalMoves
          .where((dynamic move) => move.to == sq)
          .toList();
      if (candidates.length > 1) {
        state = current.copyWith(promotionMoves: candidates);
        return;
      }
      if (candidates.length == 1) {
        _play(candidates.first as Move);
        return;
      }
    }

    final piece = pos.board[sq];
    if (piece != null && piece.color == pos.turn) {
      state = current.copyWith(
        selected: sq,
        legalMoves: pos.legalMovesFrom(sq),
      );
    } else {
      state = current.copyWith(selected: null, legalMoves: const []);
    }
  }

  void choosePromotion(PieceType type) {
    final dynamic current = state;
    final move = current.promotionMoves
        .firstWhere((dynamic candidate) => candidate.promotion == type);
    _play(move as Move);
  }

  void resign(PieceColor loser) => _end(GameOutcome.resignation, loser.opposite);

  void agreeDraw() => _end(GameOutcome.drawAgreed, null);

  // ---------------------------------------------------------------- internals

  void _play(Move m) {
    final dynamic current = state;
    final pos = current.position;
    final mover = pos.turn;
    final san = pos.toSan(m);
    final captured =
        m.isEnPassant ? Piece(PieceType.pawn, mover.opposite) : pos.board[m.to];
    final next = pos.apply(m);

    final capW = [...current.capturedByWhite];
    final capB = [...current.capturedByBlack];
    if (captured != null) {
      (mover == PieceColor.white ? capW : capB).add(captured);
    }
    capW.sort((a, b) => b.value.compareTo(a.value));
    capB.sort((a, b) => b.value.compareTo(a.value));

    final keys = [...current.positionKeys, next.key];

    state = current.copyWith(
      position: next,
      san: [...current.san, san],
      positionKeys: keys,
      capturedByWhite: capW,
      capturedByBlack: capB,
      lastMove: m,
      selected: null,
      legalMoves: const [],
      promotionMoves: const [],
    );

    final outcome = next.evaluate();
    if (outcome != GameOutcome.ongoing) {
      _end(outcome, outcome == GameOutcome.checkmate ? mover : null);
    } else if (keys.where((dynamic key) => key == next.key).length >= 3) {
      _end(GameOutcome.repetition, null);
    }
  }

  void _tick() {
    final dynamic current = state;
    if (current.isOver) {
      _timer?.cancel();
      return;
    }
    final whiteToMove = current.position.turn == PieceColor.white;
    final left = (whiteToMove ? current.whiteSeconds : current.blackSeconds) - 1;
    state = whiteToMove
        ? current.copyWith(whiteSeconds: left < 0 ? 0 : left)
        : current.copyWith(blackSeconds: left < 0 ? 0 : left);
    if (left <= 0) {
      _end(GameOutcome.timeout,
          whiteToMove ? PieceColor.black : PieceColor.white);
    }
  }

  void _end(GameOutcome outcome, PieceColor? winner) {
    final dynamic current = state;
    if (current.isOver) return;
    _timer?.cancel();
    state = current.copyWith(
      outcome: outcome,
      winner: winner,
      selected: null,
      legalMoves: const [],
      promotionMoves: const [],
    );

    final result = switch (winner) {
      PieceColor.white => '1-0',
      PieceColor.black => '0-1',
      null => '1/2-1/2',
    };
    unawaited(ref.read(gameRepositoryProvider).saveGame(GameRecord(
          whiteName: current.whiteName,
          blackName: current.blackName,
          result: result,
          outcome: outcome.name,
          moves: current.san,
          playedAt: DateTime.now(),
          timeControlSeconds: current.timeControlSeconds,
        )));
  }
}
