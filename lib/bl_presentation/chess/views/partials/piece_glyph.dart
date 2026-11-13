import 'dart:math' as math;

import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';

/// Draws a chess piece from Unicode glyphs with an outline so white pieces
/// stay readable on light squares.
class PieceGlyph extends StatelessWidget {
  const PieceGlyph(this.piece, {super.key, required this.size, this.upsideDown = false});

  final Piece piece;
  final double size;
  final bool upsideDown;

  static String glyphFor(PieceType t) => switch (t) {
        PieceType.king => '\u265A',
        PieceType.queen => '\u265B',
        PieceType.rook => '\u265C',
        PieceType.bishop => '\u265D',
        PieceType.knight => '\u265E',
        PieceType.pawn => '\u265F',
      };

  @override
  Widget build(BuildContext context) {
    final white = piece.color == PieceColor.white;
    // \uFE0E forces text presentation (avoids the emoji pawn on Android/iOS).
    final text = '${glyphFor(piece.type)}\uFE0E';
    final base = TextStyle(fontSize: size, height: 1.0);

    final glyph = Stack(
      alignment: Alignment.center,
      children: [
        Text(
          text,
          style: base.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = size * 0.07
              ..strokeJoin = StrokeJoin.round
              ..color = white ? MphColors.ink : const Color(0x8CFFFFFF),
          ),
        ),
        Text(text,
            style: base.copyWith(color: white ? Colors.white : MphColors.ink)),
      ],
    );

    return upsideDown ? Transform.rotate(angle: math.pi, child: glyph) : glyph;
  }
}
