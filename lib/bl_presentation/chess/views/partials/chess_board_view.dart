import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../controllers/chess_state.dart';
import 'piece_glyph.dart';

class ChessBoardView extends StatelessWidget {
  const ChessBoardView({
    required this.state,
    required this.rotateBlackPieces,
    required this.onTap,
    this.showLegalMoves = true,
    this.flipBoard = false,
    this.inputEnabled = true,
    super.key,
  });

  final ChessState state;
  final bool rotateBlackPieces;
  final bool showLegalMoves;
  final bool flipBoard;
  final bool inputEnabled;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final pos = state.position;
    final checkSq = pos.inCheck(pos.turn) ? pos.kingSquare(pos.turn) : null;
    final palette = Theme.of(context).extension<MphPalette>()!;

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
                        _square(r, col, cell, checkSq, palette),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _square(int r, int c, double cell, int? checkSq, MphPalette palette) {
    final sq = flipBoard ? (7 - r) * 8 + (7 - c) : r * 8 + c;
    final dark = (r + c).isOdd;
    final piece = state.position.board[sq];
    final last = state.lastMove;
    final isLast = last != null && (last.from == sq || last.to == sq);
    final isSelected = state.selected == sq;
    final isTarget = showLegalMoves && state.legalMoves.any((m) => m.to == sq);
    final labelColor = dark ? palette.boardLight : palette.boardDark;
    final labelStyle = TextStyle(
      fontSize: cell * 0.18,
      fontWeight: FontWeight.w700,
      color: labelColor,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: inputEnabled ? () => onTap(sq) : null,
      child: SizedBox(
        width: cell,
        height: cell,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: ColoredBox(
                color: dark ? palette.boardDark : palette.boardLight,
              ),
            ),
            if (isLast)
              Positioned.fill(
                child: ColoredBox(color: palette.ochre.withValues(alpha: .28)),
              ),
            if (isSelected)
              Positioned.fill(
                child: ColoredBox(color: palette.green.withValues(alpha: .28)),
              ),
            if (sq == checkSq)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        palette.red.withValues(alpha: .80),
                        palette.red.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            if (c == 0)
              Positioned(
                left: 2,
                top: 1,
                child: Text('${flipBoard ? r + 1 : 8 - r}', style: labelStyle),
              ),
            if (r == 7)
              Positioned(
                right: 2,
                bottom: 0,
                child: Text(
                  flipBoard ? 'hgfedcba'[c] : 'abcdefgh'[c],
                  style: labelStyle,
                ),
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
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: palette.green.withValues(alpha: .48),
                ),
              ),
            if (isTarget && piece != null)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: palette.green.withValues(alpha: .48),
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
