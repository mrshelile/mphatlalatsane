import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_piece_theme.dart';

class PieceGlyph extends ConsumerWidget {
  const PieceGlyph(
    this.piece, {
    required this.size,
    super.key,
    this.upsideDown = false,
  });

  final Piece piece;
  final double size;
  final bool upsideDown;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    final theme = ref.watch(chessPieceThemeProvider);
    final glyph = switch (theme) {
      ChessPieceTheme.nkhonoMantsopa => RepaintBoundary(
        child: CustomPaint(
          size: Size.square(size),
          painter: _ChessPiecePainter(piece.type, piece.color, palette),
        ),
      ),
      ChessPieceTheme.classic => RepaintBoundary(
        child: Image.asset(
          _classicPieceAsset,
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      ),
    };
    return upsideDown ? RotatedBox(quarterTurns: 2, child: glyph) : glyph;
  }

  String get _classicPieceAsset {
    final color = piece.color == PieceColor.white ? 'w' : 'b';
    final type = switch (piece.type) {
      PieceType.pawn => 'p',
      PieceType.knight => 'n',
      PieceType.bishop => 'b',
      PieceType.rook => 'r',
      PieceType.queen => 'q',
      PieceType.king => 'k',
    };
    return 'assets/chess/pieces/$color$type.png';
  }
}

class _ChessPiecePainter extends CustomPainter {
  const _ChessPiecePainter(this.type, this.color, this.palette);

  final PieceType type;
  final PieceColor color;
  final MphPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..save()
      ..scale(size.width / 100, size.height / 100);

    final isWhite = color == PieceColor.white;
    final fill = isWhite ? palette.cream : palette.navy;
    final outline = isWhite ? palette.navy : palette.cream;
    final fillPaint = Paint()..color = fill;
    final outlinePaint = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final body = switch (type) {
      PieceType.pawn => _pawn(),
      PieceType.king => _king(),
      PieceType.queen => _queen(),
      PieceType.rook => _rook(),
      PieceType.bishop => _bishop(),
      PieceType.knight => _knight(),
    };

    canvas
      ..drawShadow(body, palette.navy, 2, true)
      ..drawPath(body, fillPaint)
      ..drawPath(body, outlinePaint);

    if (type == PieceType.pawn) {
      canvas
        ..drawCircle(const Offset(50, 25), 12, fillPaint)
        ..drawCircle(const Offset(50, 25), 12, outlinePaint);
    }

    _drawBasothoShield(canvas, outline);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ChessPiecePainter oldDelegate) =>
      oldDelegate.type != type ||
      oldDelegate.color != color ||
      oldDelegate.palette != palette;

  Path _base() => Path()
    ..moveTo(37, 45)
    ..lineTo(63, 45)
    ..lineTo(65, 58)
    ..lineTo(75, 70)
    ..lineTo(82, 82)
    ..lineTo(88, 88)
    ..lineTo(88, 94)
    ..lineTo(12, 94)
    ..lineTo(12, 88)
    ..lineTo(18, 82)
    ..lineTo(25, 70)
    ..lineTo(35, 58)
    ..close();

  Path _pawn() => _base()
    ..moveTo(39, 43)
    ..lineTo(61, 43)
    ..lineTo(61, 51)
    ..lineTo(39, 51)
    ..close();

  Path _king() => _base()
    ..moveTo(46, 8)
    ..lineTo(54, 8)
    ..lineTo(54, 19)
    ..lineTo(64, 19)
    ..lineTo(64, 27)
    ..lineTo(54, 27)
    ..lineTo(54, 38)
    ..lineTo(46, 38)
    ..lineTo(46, 27)
    ..lineTo(36, 27)
    ..lineTo(36, 19)
    ..lineTo(46, 19)
    ..close();

  Path _queen() => Path()
    ..moveTo(20, 33)
    ..lineTo(32, 46)
    ..lineTo(40, 28)
    ..lineTo(50, 44)
    ..lineTo(60, 28)
    ..lineTo(68, 46)
    ..lineTo(80, 33)
    ..lineTo(70, 61)
    ..lineTo(77, 73)
    ..lineTo(82, 82)
    ..lineTo(88, 88)
    ..lineTo(88, 94)
    ..lineTo(12, 94)
    ..lineTo(12, 88)
    ..lineTo(18, 82)
    ..lineTo(23, 73)
    ..lineTo(30, 61)
    ..close();

  Path _rook() => Path()
    ..moveTo(22, 12)
    ..lineTo(38, 12)
    ..lineTo(38, 25)
    ..lineTo(45, 25)
    ..lineTo(45, 12)
    ..lineTo(55, 12)
    ..lineTo(55, 25)
    ..lineTo(62, 25)
    ..lineTo(62, 12)
    ..lineTo(78, 12)
    ..lineTo(78, 39)
    ..lineTo(68, 42)
    ..lineTo(70, 67)
    ..lineTo(81, 80)
    ..lineTo(88, 88)
    ..lineTo(88, 94)
    ..lineTo(12, 94)
    ..lineTo(12, 88)
    ..lineTo(19, 80)
    ..lineTo(30, 67)
    ..lineTo(32, 42)
    ..lineTo(22, 39)
    ..close();

  Path _bishop() => Path()
    ..moveTo(50, 9)
    ..cubicTo(37, 24, 35, 37, 50, 49)
    ..cubicTo(65, 37, 63, 24, 50, 9)
    ..close()
    ..moveTo(39, 48)
    ..lineTo(61, 48)
    ..lineTo(65, 58)
    ..lineTo(75, 70)
    ..lineTo(82, 82)
    ..lineTo(88, 88)
    ..lineTo(88, 94)
    ..lineTo(12, 94)
    ..lineTo(12, 88)
    ..lineTo(18, 82)
    ..lineTo(25, 70)
    ..lineTo(35, 58)
    ..close();

  Path _knight() => Path()
    ..moveTo(27, 45)
    ..cubicTo(23, 32, 28, 19, 41, 12)
    ..lineTo(45, 25)
    ..lineTo(56, 20)
    ..lineTo(64, 29)
    ..lineTo(73, 33)
    ..lineTo(69, 43)
    ..lineTo(64, 51)
    ..lineTo(66, 63)
    ..lineTo(77, 73)
    ..lineTo(84, 84)
    ..lineTo(88, 89)
    ..lineTo(88, 94)
    ..lineTo(12, 94)
    ..lineTo(12, 88)
    ..lineTo(22, 78)
    ..lineTo(31, 65)
    ..close();

  void _drawBasothoShield(Canvas canvas, Color outline) {
    final shield = Path()
      ..moveTo(45, 74)
      ..lineTo(55, 74)
      ..lineTo(54, 82)
      ..lineTo(50, 87)
      ..lineTo(46, 82)
      ..close();
    canvas
      ..drawPath(shield, Paint()..color = palette.ochre)
      ..drawLine(
        const Offset(50, 72),
        const Offset(50, 84),
        Paint()
          ..color = outline
          ..strokeWidth = 1.4
          ..strokeCap = StrokeCap.round,
      );
  }
}
