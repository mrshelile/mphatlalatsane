import 'dart:math' as math;
import 'package:core/core.dart';
import 'package:flutter/material.dart';

enum MokorotloVariant { plain, banded }

class MokorotloHat extends StatelessWidget {
  const MokorotloHat({
    super.key,
    required this.size,
    this.primary = MphColors.cream,
    this.accent = MphColors.ochre,
    this.variant = MokorotloVariant.banded,
  });

  final double size;
  final Color primary;
  final Color accent;
  final MokorotloVariant variant;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
        child: CustomPaint(
          size: Size.square(size),
          painter: _MokorotloPainter(primary, accent, variant),
        ),
      );
}

class _MokorotloPainter extends CustomPainter {
  const _MokorotloPainter(this.primary, this.accent, this.variant);
  final Color primary;
  final Color accent;
  final MokorotloVariant variant;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.drawOval(
      Rect.fromLTWH(w * .18, h * .77, w * .64, h * .10),
      Paint()..color = MphColors.ink.withAlpha(45),
    );
    canvas.drawCircle(
      Offset(w * .5, h * .14),
      w * .055,
      Paint()..color = accent,
    );
    final crown = Path()
      ..moveTo(w * .46, h * .16)
      ..quadraticBezierTo(w * .24, h * .38, w * .22, h * .68)
      ..quadraticBezierTo(w * .5, h * .76, w * .78, h * .68)
      ..quadraticBezierTo(w * .74, h * .38, w * .54, h * .16)
      ..close();
    canvas.drawPath(crown, Paint()..color = primary);
    if (variant == MokorotloVariant.banded) {
      for (var i = 1; i < 5; i++) {
        final y = h * (.42 + i * .055);
        canvas.drawLine(
          Offset(w * (.24 + i * .012), y),
          Offset(w * (.76 - i * .012), y),
          Paint()
            ..color = accent
            ..strokeWidth = math.max(1, w * .012),
        );
      }
    }
    canvas.drawPath(
      Path()
        ..moveTo(w * .14, h * .68)
        ..quadraticBezierTo(w * .5, h * .84, w * .86, h * .68)
        ..quadraticBezierTo(w * .5, h * .62, w * .14, h * .68)
        ..close(),
      Paint()..color = accent,
    );
  }

  @override
  bool shouldRepaint(_MokorotloPainter oldDelegate) =>
      oldDelegate.primary != primary ||
      oldDelegate.accent != accent ||
      oldDelegate.variant != variant;
}
