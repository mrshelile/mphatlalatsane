import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../common/routing/router.dart';
import '../../play/controllers/game_settings.dart';
import '../controllers/chess_controller.dart';
import 'partials/chess_board_view.dart';
import 'partials/dialogs.dart';
import 'partials/player_panel.dart';

class ChessScreen extends ConsumerWidget {
  const ChessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(chessControllerProvider);
    final rotateBlack = ref.watch(gameSettingsProvider).rotateBlackPieces;
    ChessController ctrl() => ref.read(chessControllerProvider.notifier);

    ref.listen<bool>(
      chessControllerProvider.select((v) => v.promotionMoves.isNotEmpty),
      (_, open) async {
        if (!open) return;
        final color = ref.read(chessControllerProvider).position.turn;
        final type = await showPromotionDialog(context, color);
        if (type != null) ctrl().choosePromotion(type);
      },
    );
    ref.listen<GameOutcome>(chessControllerProvider.select((v) => v.outcome), (
      _,
      o,
    ) {
      if (o != GameOutcome.ongoing) showGameOverDialog(context, ref);
    });
    ref.listen<bool>(chessControllerProvider.select((v) => v.saveFailed), (
      _,
      failed,
    ) {
      if (!failed) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Couldn't save this game. Try again"),
          action: SnackBarAction(
            label: 'Retry',
            onPressed: () =>
                ref.read(chessControllerProvider.notifier).retrySave(),
          ),
        ),
      );
    });

    final turn = s.position.turn;
    final inCheck = s.position.inCheck(turn);

    return PopScope(
      canPop: s.isOver || s.san.isEmpty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await confirm(
          context,
          'Leave game?',
          'The current game will be lost.',
          yes: 'Leave',
        );
        if (leave && context.mounted) context.go(AppRoutes.play);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            s.isOver
                ? 'Game over'
                : inCheck
                ? '${turn == PieceColor.white ? s.whiteName : s.blackName} is in check'
                : '${turn == PieceColor.white ? s.whiteName : s.blackName} to move',
          ),
          actions: [
            IconButton(
              tooltip: 'New game',
              icon: const Icon(Icons.refresh),
              onPressed: () async {
                final ok =
                    s.isOver ||
                    s.san.isEmpty ||
                    await confirm(context, 'Restart?', 'Start a new game?');
                if (ok) ref.invalidate(chessControllerProvider);
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                PlayerPanel(
                  name: s.blackName,
                  color: PieceColor.black,
                  seconds: s.blackSeconds,
                  timed: s.isTimed,
                  active: !s.isOver && turn == PieceColor.black,
                  captured: s.capturedByBlack,
                  rotated: true,
                ),
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ChessBoardView(
                        state: s,
                        rotateBlackPieces: rotateBlack,
                        onTap: (sq) => ctrl().onSquareTap(sq),
                      ),
                    ),
                  ),
                ),
                _MoveStrip(san: s.san),
                const SizedBox(height: 8),
                PlayerPanel(
                  name: s.whiteName,
                  color: PieceColor.white,
                  seconds: s.whiteSeconds,
                  timed: s.isTimed,
                  active: !s.isOver && turn == PieceColor.white,
                  captured: s.capturedByWhite,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: s.isOver
                            ? null
                            : () => _resign(context, ref),
                        icon: const Icon(Icons.flag_outlined),
                        label: const Text('Resign'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: MphColors.red,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: s.isOver
                            ? null
                            : () async {
                                final ok = await confirm(
                                  context,
                                  'Draw?',
                                  'Do both players agree to a draw?',
                                  yes: 'Agree',
                                );
                                if (ok) ctrl().agreeDraw();
                              },
                        icon: const Icon(Icons.handshake_outlined),
                        label: const Text('Draw'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: MphColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _resign(BuildContext context, WidgetRef ref) {
    final s = ref.read(chessControllerProvider);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text(
                'Who is resigning?',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.circle_outlined),
              title: Text('${s.whiteName} (White)'),
              onTap: () {
                Navigator.pop(ctx);
                ref
                    .read(chessControllerProvider.notifier)
                    .resign(PieceColor.white);
              },
            ),
            ListTile(
              leading: const Icon(Icons.circle),
              title: Text('${s.blackName} (Black)'),
              onTap: () {
                Navigator.pop(ctx);
                ref
                    .read(chessControllerProvider.notifier)
                    .resign(PieceColor.black);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MoveStrip extends StatelessWidget {
  const _MoveStrip({required this.san});
  final List<String> san;

  @override
  Widget build(BuildContext context) {
    final start = san.length > 8 ? san.length - 8 : 0;
    final parts = <String>[
      for (var i = start; i < san.length; i++)
        '${i.isEven ? '${i ~/ 2 + 1}. ' : ''}${san[i]}',
    ];
    return SizedBox(
      height: 28,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          san.isEmpty ? 'White to start' : parts.join('  '),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: MphColors.navyDeep,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
