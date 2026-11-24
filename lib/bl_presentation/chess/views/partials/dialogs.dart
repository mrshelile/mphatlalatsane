import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

import '../../../common/routing/router.dart';
import '../../controllers/chess_controller.dart';
import 'piece_glyph.dart';

String outcomeText(BuildContext context, GameOutcome o) => switch (o) {
  GameOutcome.checkmate => context.l10n.outcomeCheckmate,
  GameOutcome.timeout => context.l10n.outcomeTimeout,
  GameOutcome.resignation => context.l10n.outcomeResignation,
  GameOutcome.stalemate => context.l10n.outcomeStalemate,
  GameOutcome.insufficientMaterial => context.l10n.outcomeInsufficientMaterial,
  GameOutcome.fiftyMove => context.l10n.outcomeFiftyMove,
  GameOutcome.repetition => context.l10n.outcomeRepetition,
  GameOutcome.drawAgreed => context.l10n.outcomeDrawAgreed,
  GameOutcome.ongoing => '',
};

Future<PieceType?> showPromotionDialog(BuildContext context, PieceColor color) {
  return showDialog<PieceType>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: Text(context.l10n.promotePawn),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final t in const [
            PieceType.queen,
            PieceType.rook,
            PieceType.bishop,
            PieceType.knight,
          ])
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.pop(ctx, t),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Theme.of(context).extension<MphPalette>()!.boardDark,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: PieceGlyph(Piece(t, color), size: 40),
              ),
            ),
        ],
      ),
    ),
  );
}

Future<void> showGameOverDialog(BuildContext context, WidgetRef ref) {
  final s = ref.read(chessControllerProvider);
  final winnerName = s.winner == null
      ? null
      : (s.winner == PieceColor.white ? s.whiteName : s.blackName);

  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(
        winnerName == null
            ? context.l10n.drawHeading
            : context.l10n.winnerWins(localizedPlayerName(context, winnerName)),
      ),
      content: Text(outcomeText(context, s.outcome)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(context.l10n.review),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            context.go(AppRoutes.play);
          },
          child: Text(context.l10n.home),
        ),
        BlanketButton(
          expand: false,
          onPressed: () {
            Navigator.pop(ctx);
            ref.invalidate(chessControllerProvider);
          },
          label: context.l10n.rematch,
        ),
      ],
    ),
  );
}

Future<bool> confirm(
  BuildContext context,
  String title,
  String body, {
  String? yes,
}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(context.l10n.cancel),
        ),
        BlanketButton(
          expand: false,
          onPressed: () => Navigator.pop(ctx, true),
          label: yes ?? context.l10n.yes,
        ),
      ],
    ),
  );
  return r ?? false;
}
