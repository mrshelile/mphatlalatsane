import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../controllers/chess_state.dart';
import 'piece_glyph.dart';

class ChessBoardView extends StatelessWidget {
  const ChessBoardView({
    super.key,
    required this.state,
    required this.rotateBlackPieces,
    required this.onTap,
  });

  final ChessState state;
  final bool rotateBlackPieces;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final pos = state.position;
    final checkSq = pos.inCheck(pos.turn) ? pos.kingSquare(pos.turn) : null;

    return LayoutBuilder(
      builder: (context, c) {
        final size = c.biggest.shortestSide;
        final cell = size / 8;
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: size,
            height: size,
            child: Column(
              children: [
                for (var r = 0; r < 8; r++)
                  Row(
                    children: [
                      for (var col = 0; col < 8; col++)
                        _square(r, col, cell, checkSq),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _square(int r, int c, double cell, int? checkSq) {
    final sq = r * 8 + c;
    final dark = (r + c).isOdd;
    final piece = state.position.board[sq];
    final last = state.lastMove;
    final isLast = last != null && (last.from == sq || last.to == sq);
    final isSelected = state.selected == sq;
    final isTarget = state.legalMoves.any((m) => m.to == sq);
    final labelColor = dark ? MphColors.boardLight : MphColors.boardDark;
    final labelStyle = TextStyle(
      fontSize: cell * 0.18,
      fontWeight: FontWeight.w700,
      color: labelColor,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap(sq),
      child: SizedBox(
        width: cell,
        height: cell,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: ColoredBox(
                color: dark ? MphColors.boardDark : MphColors.boardLight,
              ),
            ),
            if (isLast)
              const Positioned.fill(
                child: ColoredBox(color: MphColors.lastMove),
              ),
            if (isSelected)
              const Positioned.fill(
                child: ColoredBox(color: MphColors.selected),
              ),
            if (sq == checkSq)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        MphColors.checkGlow,
                        MphColors.checkGlow.withAlpha(0),
                      ],
                    ),
                  ),
                ),
              ),
            if (c == 0)
              Positioned(
                left: 2,
                top: 1,
                child: Text('${8 - r}', style: labelStyle),
              ),
            if (r == 7)
              Positioned(
                right: 2,
                bottom: 0,
                child: Text('abcdefgh'[c], style: labelStyle),
              ),
            if (piece != null)
              PieceGlyph(
                piece,
                size: cell * 0.82,
                upsideDown:
                    rotateBlackPieces && piece.color == PieceColor.black,
              ),
            if (isTarget && piece == null)
              Container(
                width: cell * 0.28,
                height: cell * 0.28,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: MphColors.moveHint,
                ),
              ),
            if (isTarget && piece != null)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: MphColors.moveHint,
                      width: cell * 0.07,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
