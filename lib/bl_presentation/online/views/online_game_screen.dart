import 'dart:async';

import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_state.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/chess_board_view.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/player_panel.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_game_controller.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_controller_state.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_providers.dart';

class OnlineGameScreen extends ConsumerStatefulWidget {
  const OnlineGameScreen({required this.gameId, super.key});

  final String gameId;

  @override
  ConsumerState<OnlineGameScreen> createState() => _OnlineGameScreenState();
}

class _OnlineGameScreenState extends ConsumerState<OnlineGameScreen> {
  int? _selected;
  Map<String, OnlinePlayerSummary> _players =
      const <String, OnlinePlayerSummary>{};

  @override
  void initState() {
    super.initState();
    unawaited(_loadPlayers());
  }

  Future<void> _loadPlayers() async {
    try {
      final game = await ref
          .read(onlineGameRepositoryProvider)
          .getGame(widget.gameId);
      final ids = <String>{
        if (game.whiteId != null) game.whiteId!,
        if (game.blackId != null) game.blackId!,
      };
      final players = await ref
          .read(onlineGameRepositoryProvider)
          .getPlayersByIds(ids);
      if (mounted) setState(() => _players = players);
    } on Object {
      // The game controller remains responsible for displaying load failures.
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onlineGameControllerProvider(widget.gameId));
    final game = state.game;
    final userId = ref.watch(currentUserProvider)?.id;

    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmResign(context));
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Online chess'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
            onPressed: () => unawaited(_confirmResign(context)),
          ),
        ),
        body: _body(context, state, game, userId),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    OnlineGameState state,
    OnlineGame? game,
    String? userId,
  ) {
    if (state.phase == OnlineGamePhase.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (game == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(state.errorMessage ?? 'The game could not be loaded.'),
        ),
      );
    }

    final position = state.displayPosition ?? Position.fromFen(game.fen);
    final clock = state.clock;
    final whiteName =
        _players[game.whiteId]?.displayName ??
        _players[game.whiteId]?.username ??
        'White';
    final blackName =
        _players[game.blackId]?.displayName ??
        _players[game.blackId]?.username ??
        'Black';
    final myColor = userId == null ? null : game.colorOf(userId);
    final flipBoard = myColor == OnlineGameColor.black;
    final whiteActive =
        game.status == OnlineGameStatus.active &&
        position.turn == PieceColor.white;
    final blackActive =
        game.status == OnlineGameStatus.active &&
        position.turn == PieceColor.black;
    final chessState = ChessState(
      position: position,
      whiteName: whiteName,
      blackName: blackName,
      timeControlSeconds: game.baseSeconds,
      whiteSeconds: ((clock?.whiteMs ?? game.effectiveWhiteMs) / 1000).ceil(),
      blackSeconds: ((clock?.blackMs ?? game.effectiveBlackMs) / 1000).ceil(),
      outcome: game.status == OnlineGameStatus.finished
          ? GameOutcome.resignation
          : GameOutcome.ongoing,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                PlayerPanel(
                  name: flipBoard ? whiteName : blackName,
                  color: flipBoard ? PieceColor.white : PieceColor.black,
                  seconds: flipBoard
                      ? chessState.whiteSeconds
                      : chessState.blackSeconds,
                  timed: true,
                  active: flipBoard ? whiteActive : blackActive,
                  captured: const [],
                  rotated: true,
                ),
                const SizedBox(height: 8),
                Text(
                  '${_statusText(game)}'
                  '${myColor == null ? '' : '  |  You: ${myColor.name}'}',
                  textAlign: TextAlign.center,
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    state.errorMessage!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ChessBoardView(
                        state: chessState,
                        rotateBlackPieces: flipBoard,
                        flipBoard: flipBoard,
                        inputEnabled:
                            game.status == OnlineGameStatus.active &&
                            myColor != null &&
                            ((myColor == OnlineGameColor.white &&
                                    position.turn == PieceColor.white) ||
                                (myColor == OnlineGameColor.black &&
                                    position.turn == PieceColor.black)),
                        onTap: _onSquareTap,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                PlayerPanel(
                  name: flipBoard ? blackName : whiteName,
                  color: flipBoard ? PieceColor.black : PieceColor.white,
                  seconds: flipBoard
                      ? chessState.blackSeconds
                      : chessState.whiteSeconds,
                  timed: true,
                  active: flipBoard ? blackActive : whiteActive,
                  captured: const [],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed:
                        state.isActionInFlight ||
                            game.status != OnlineGameStatus.active
                        ? null
                        : () => unawaited(_confirmResign(context)),
                    icon: const Icon(Icons.flag_outlined),
                    label: const Text('Resign'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _onSquareTap(int square) {
    final state = ref.read(onlineGameControllerProvider(widget.gameId));
    final position = state.displayPosition;
    if (position == null) return;

    if (_selected != null) {
      final candidates = position
          .legalMovesFrom(_selected!)
          .where((move) => move.to == square)
          .toList();
      if (candidates.length == 1) {
        unawaited(_submit(candidates.first));
        return;
      }
      if (candidates.length > 1) {
        unawaited(_choosePromotion(candidates));
        return;
      }
    }

    final piece = position.board[square];
    if (piece != null && piece.color == position.turn) {
      setState(() {
        _selected = square;
      });
    } else {
      setState(() => _selected = null);
    }
  }

  Future<void> _submit(Move move) async {
    setState(() => _selected = null);
    await ref
        .read(onlineGameControllerProvider(widget.gameId).notifier)
        .submitMove(move);
  }

  Future<void> _choosePromotion(List<Move> candidates) async {
    final pieceType = await showDialog<PieceType>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Promote pawn'),
        children: [
          for (final type in const [
            PieceType.queen,
            PieceType.rook,
            PieceType.bishop,
            PieceType.knight,
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, type),
              child: Text(type.name),
            ),
        ],
      ),
    );
    if (pieceType == null) return;
    final move = candidates.firstWhere(
      (candidate) => candidate.promotion == pieceType,
    );
    await _submit(move);
  }

  Future<void> _confirmResign(BuildContext context) async {
    final gameState = ref.read(onlineGameControllerProvider(widget.gameId));
    if (gameState.phase != OnlineGamePhase.active ||
        gameState.isActionInFlight) {
      return;
    }

    final choice = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Resign game?'),
        content: const Text(
          'Returning to the lobby will resign this game and give your opponent '
          'the win. Are you sure you want to resign?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Continue playing'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Resign and leave'),
          ),
        ],
      ),
    );
    if (choice != true || !mounted) return;

    final resigned = await ref
        .read(onlineGameControllerProvider(widget.gameId).notifier)
        .resign();
    if (!resigned) {
      if (!mounted) return;
      final message = ref
          .read(onlineGameControllerProvider(widget.gameId))
          .errorMessage;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message ?? 'The game could not be resigned.')),
      );
      return;
    }
    if (mounted) context.go('/online');
  }

  String _statusText(OnlineGame game) => switch (game.status) {
    OnlineGameStatus.waiting => 'Waiting for opponent',
    OnlineGameStatus.active => 'Active',
    OnlineGameStatus.finished => 'Finished',
    OnlineGameStatus.aborted => 'Aborted',
  };
}
