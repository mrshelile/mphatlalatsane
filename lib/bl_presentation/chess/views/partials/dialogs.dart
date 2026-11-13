import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../common/routing/router.dart';
import '../../controllers/chess_controller.dart';
import 'piece_glyph.dart';

String outcomeText(GameOutcome o) => switch (o) {
      GameOutcome.checkmate => 'by checkmate',
      GameOutcome.timeout => 'on time',
      GameOutcome.resignation => 'by resignation',
      GameOutcome.stalemate => 'Stalemate',
      GameOutcome.insufficientMaterial => 'Insufficient material',
      GameOutcome.fiftyMove => 'Fifty-move rule',
      GameOutcome.repetition => 'Threefold repetition',
      GameOutcome.drawAgreed => 'Draw by agreement',
      GameOutcome.ongoing => '',
    };

Future<PieceType?> showPromotionDialog(BuildContext context, PieceColor color) {
  return showDialog<PieceType>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: const Text('Promote pawn'),
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final t in const [
            PieceType.queen,
            PieceType.rook,
            PieceType.bishop,
            PieceType.knight
          ])
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => Navigator.pop(ctx, t),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: MphColors.boardDark,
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
      title: Text(winnerName == null ? 'Draw' : '$winnerName wins'),
      content: Text(outcomeText(s.outcome)),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx), child: const Text('Review')),
        TextButton(
          onPressed: () {
            Navigator.pop(ctx);
            context.go(AppRoutes.play);
          },
          child: const Text('Home'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(100, 44)),
          onPressed: () {
            Navigator.pop(ctx);
            ref.invalidate(chessControllerProvider);
          },
          child: const Text('Rematch'),
        ),
      ],
    ),
  );
}

Future<bool> confirm(BuildContext context, String title, String body,
    {String yes = 'Yes'}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel')),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(90, 44)),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(yes),
        ),
      ],
    ),
  );
  return r ?? false;
}
