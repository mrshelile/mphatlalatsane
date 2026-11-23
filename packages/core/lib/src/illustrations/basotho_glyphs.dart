import 'package:core/core.dart';
import 'package:flutter/material.dart';

class BasothoGlyphMorabaraba extends StatelessWidget {
  const BasothoGlyphMorabaraba({
    super.key,
    required this.size,
  });
  final double size;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
        child: CustomPaint(
          size: Size.square(size),
          painter: _MorabarabaPainter(),
        ),
      );
}

class _MorabarabaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = MphColors.navy
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * .025;
    for (final inset in [0.08, 0.26, 0.44]) {
      final side = size.width * (1 - inset * 2);
      final rect = Rect.fromLTWH(
        size.width * inset,
        size.height * inset,
        side,
        side,
      );
      canvas.drawRect(rect, paint);
    }
    final center = size.width * .5;
    canvas
      ..drawLine(Offset(center, size.height * .08),
          Offset(center, size.height * .92), paint)
      ..drawLine(Offset(size.width * .08, center),
          Offset(size.width * .92, center), paint);
    for (final point in [
      Offset(size.width * .08, size.height * .08),
      Offset(size.width * .92, size.height * .08),
      Offset(size.width * .08, size.height * .92),
      Offset(size.width * .92, size.height * .92),
      Offset(center, center),
    ]) {
      canvas.drawCircle(
          point, size.width * .035, Paint()..color = MphColors.green);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
