import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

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
    final palette = Theme.of(context).extension<MphPalette>()!;
    final l10n = context.l10n;
    final s = ref.watch(chessControllerProvider);
    final gameSettings = ref.watch(gameSettingsProvider);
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
          content: Text(l10n.saveFailed),
          action: SnackBarAction(
            label: l10n.retry,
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
          l10n.leaveGame,
          l10n.gameLostOnLeave,
          yes: l10n.leave,
        );
        if (leave && context.mounted) context.go(AppRoutes.play);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => context.pop(),
          ),
          title: Text(
            s.isOver
                ? l10n.gameOver
                : inCheck
                ? l10n.playerInCheck(
                    localizedPlayerName(
                      context,
                      turn == PieceColor.white ? s.whiteName : s.blackName,
                    ),
                  )
                : l10n.playerTurn(
                    localizedPlayerName(
                      context,
                      turn == PieceColor.white ? s.whiteName : s.blackName,
                    ),
                  ),
          ),
          actions: [
            IconButton(
              tooltip: l10n.newGame,
              icon: const Icon(Icons.refresh),
              onPressed: () async {
                final ok =
                    s.isOver ||
                    s.san.isEmpty ||
                    await confirm(
                      context,
                      l10n.restart,
                      l10n.startNewGameQuestion,
                    );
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
                  name: localizedPlayerName(context, s.blackName),
                  color: PieceColor.black,
                  seconds: s.blackSeconds,
                  timed: s.isTimed,
                  active: !s.isOver && turn == PieceColor.black,
                  captured: s.capturedByBlack,
                  rotated: true,
                ),
                Expanded(
                  child: Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: BlanketGradients.primary,
                        border: Border.all(color: palette.cream, width: 6),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: ChessBoardView(
                            state: s,
                            rotateBlackPieces: gameSettings.rotateBlackPieces,
                            showLegalMoves: gameSettings.showLegalMoves,
                            onTap: (sq) => ctrl().onSquareTap(sq),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                _MoveStrip(san: s.san),
                const SizedBox(height: 8),
                PlayerPanel(
                  name: localizedPlayerName(context, s.whiteName),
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
                      child: BlanketButton(
                        onPressed: s.isOver
                            ? null
                            : () => _resign(context, ref),
                        icon: Icons.flag_outlined,
                        label: l10n.resign,
                        variant: BlanketButtonVariant.secondary,
                        expand: true,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: BlanketButton(
                        onPressed: s.isOver
                            ? null
                            : () async {
                                final ok = await confirm(
                                  context,
                                  l10n.drawQuestion,
                                  l10n.drawAgreementQuestion,
                                  yes: l10n.agree,
                                );
                                if (ok) ctrl().agreeDraw();
                              },
                        icon: Icons.handshake_outlined,
                        label: l10n.draw,
                        variant: BlanketButtonVariant.secondary,
                        expand: true,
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
            ListTile(
              title: Text(
                context.l10n.whoIsResigning,
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.circle_outlined),
              title: Text(
                '${localizedPlayerName(context, s.whiteName)} '
                '(${context.l10n.whiteSide})',
              ),
              onTap: () {
                Navigator.pop(ctx);
                ref
                    .read(chessControllerProvider.notifier)
                    .resign(PieceColor.white);
              },
            ),
            ListTile(
              leading: const Icon(Icons.circle),
              title: Text(
                '${localizedPlayerName(context, s.blackName)} '
                '(${context.l10n.blackSide})',
              ),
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
    final palette = Theme.of(context).extension<MphPalette>()!;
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
          san.isEmpty ? context.l10n.whiteToStart : parts.join('  '),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: palette.navy, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
