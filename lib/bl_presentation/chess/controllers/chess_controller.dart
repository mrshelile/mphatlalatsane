import 'dart:async';

import 'package:chess_engine/chess_engine.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_state.dart';
import 'package:mphatlalatsane/bl_presentation/play/controllers/game_settings.dart';

final AutoDisposeNotifierProvider<ChessController, ChessState>
chessControllerProvider =
    NotifierProvider.autoDispose<ChessController, ChessState>(
      ChessController.new,
    );

class ChessController extends AutoDisposeNotifier<ChessState>
    with WidgetsBindingObserver {
  Timer? _timer;
  DateTime? _turnStartedAt;
  bool _pausedForBackground = false;
  int _incrementSeconds = 0;
  int _turnBaseSeconds = 0;
  GameRecord? _pendingSave;

  @override
  ChessState build() {
    final settings = ref.read(gameSettingsProvider);
    final position = Position.initial();
    final secs = settings.timeMinutes * 60;
    _incrementSeconds = settings.incrementSeconds;
    _turnBaseSeconds = secs;
    WidgetsBinding.instance.addObserver(this);

    ref.onDispose(() {
      _timer?.cancel();
      WidgetsBinding.instance.removeObserver(this);
    });
    if (secs > 0) {
      _turnStartedAt = DateTime.now();
      _timer = Timer.periodic(
        const Duration(milliseconds: 200),
        (_) => _tick(),
      );
    }

    return ChessState(
      position: position,
      whiteName: settings.whiteName,
      blackName: settings.blackName,
      timeControlSeconds: secs,
      whiteSeconds: secs,
      blackSeconds: secs,
      positionKeys: [position.key],
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      if (!_pausedForBackground) {
        _syncElapsedTime();
        _pausedForBackground = true;
        _timer?.cancel();
      }
    } else if (state == AppLifecycleState.resumed && _pausedForBackground) {
      _pausedForBackground = false;
      if (!this.state.isOver && this.state.isTimed) {
        _turnStartedAt = DateTime.now();
        _timer = Timer.periodic(
          const Duration(milliseconds: 200),
          (_) => _tick(),
        );
      }
    }
  }

  // ------------------------------------------------------------------ input

  void onSquareTap(int sq) {
    final current = state;
    if (current.isOver || current.promotionMoves.isNotEmpty) return;
    final pos = current.position;

    if (current.selected != null) {
      final candidates = current.legalMoves
          .where((move) => move.to == sq)
          .toList();
      if (candidates.length > 1) {
        state = current.copyWith(promotionMoves: candidates);
        return;
      }
      if (candidates.length == 1) {
        _play(candidates.first);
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
    final current = state;
    final move = current.promotionMoves.firstWhere(
      (candidate) => candidate.promotion == type,
    );
    _play(move);
  }

  void resign(PieceColor loser) =>
      _end(GameOutcome.resignation, loser.opposite);

  void agreeDraw() => _end(GameOutcome.drawAgreed, null);

  // ---------------------------------------------------------------- internals

  void _play(Move m) {
    final current = state;
    final pos = current.position;
    final mover = pos.turn;
    final san = pos.toSan(m);
    final captured = m.isEnPassant
        ? Piece(PieceType.pawn, mover.opposite)
        : pos.board[m.to];
    final next = pos.apply(m);

    final capW = [...current.capturedByWhite];
    final capB = [...current.capturedByBlack];
    if (captured != null) {
      (mover == PieceColor.white ? capW : capB).add(captured);
    }
    capW.sort((a, b) => b.value.compareTo(a.value));
    capB.sort((a, b) => b.value.compareTo(a.value));

    final keys = [...current.positionKeys, next.key];

    var updated = current.copyWith(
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

    if (updated.isTimed) {
      final incremented = mover == PieceColor.white
          ? updated.whiteSeconds + _incrementSeconds
          : updated.blackSeconds + _incrementSeconds;
      updated = mover == PieceColor.white
          ? updated.copyWith(whiteSeconds: incremented)
          : updated.copyWith(blackSeconds: incremented);
      _turnBaseSeconds = updated.position.turn == PieceColor.white
          ? updated.whiteSeconds
          : updated.blackSeconds;
      _turnStartedAt = DateTime.now();
    }
    state = updated;

    final outcome = next.evaluate();
    if (outcome != GameOutcome.ongoing) {
      _end(outcome, outcome == GameOutcome.checkmate ? mover : null);
    } else if (keys.where((key) => key == next.key).length >= 3) {
      _end(GameOutcome.repetition, null);
    }
  }

  void _tick() {
    final current = state;
    if (_pausedForBackground) return;
    if (current.isOver) {
      _timer?.cancel();
      return;
    }
    _syncElapsedTime();
  }

  void _syncElapsedTime() {
    final current = state;
    if (current.isOver || _turnStartedAt == null || !current.isTimed) return;
    final whiteToMove = current.position.turn == PieceColor.white;
    final elapsed = DateTime.now().difference(_turnStartedAt!).inMilliseconds;
    final base = _turnBaseSeconds;
    final left = base - (elapsed ~/ 1000);
    state = whiteToMove
        ? current.copyWith(whiteSeconds: left < 0 ? 0 : left)
        : current.copyWith(blackSeconds: left < 0 ? 0 : left);
    if (left <= 0) {
      final timedOut = whiteToMove ? PieceColor.white : PieceColor.black;
      final opponent = timedOut.opposite;
      final winner = current.position.hasMatingMaterial(opponent)
          ? opponent
          : null;
      _end(GameOutcome.timeout, winner);
    }
  }

  void _end(GameOutcome outcome, PieceColor? winner) {
    final current = state;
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
    _pendingSave = GameRecord(
      whiteName: current.whiteName,
      blackName: current.blackName,
      result: result,
      outcome: outcome.name,
      moves: current.san,
      playedAt: DateTime.now(),
      timeControlSeconds: current.timeControlSeconds,
    );
    unawaited(_savePendingGame());
  }

  Future<void> retrySave() => _savePendingGame();

  Future<void> _savePendingGame() async {
    final record = _pendingSave;
    if (record == null) return;
    try {
      await ref.read(gameRepositoryProvider).saveGame(record);
      state = state.copyWith(saveFailed: false);
    } catch (_) {
      state = state.copyWith(saveFailed: true);
    }
  }
}
