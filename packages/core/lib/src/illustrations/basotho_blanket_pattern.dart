import 'package:core/core.dart';
import 'package:flutter/material.dart';

enum BlanketStyle { seanamarenaInspired, heritageStripes, diamondBand }

class BasothoBlanketPattern extends StatelessWidget {
  const BasothoBlanketPattern({
    super.key,
    required this.size,
    this.style = BlanketStyle.seanamarenaInspired,
    this.scale = 1,
  });

  final Size size;
  final BlanketStyle style;
  final double scale;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
        child: CustomPaint(
          size: size,
          painter: _BlanketPainter(style, scale),
        ),
      );
}

class BlanketBanner extends StatelessWidget {
  const BlanketBanner({
    super.key,
    this.height = 96,
    this.style = BlanketStyle.seanamarenaInspired,
  });

  final double height;
  final BlanketStyle style;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRect(
              child: BasothoBlanketPattern(
                size: Size(double.infinity, height),
                style: style,
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Theme.of(context)
                        .extension<MphPalette>()!
                        .bg
                        .withValues(alpha: 0),
                    Theme.of(context).extension<MphPalette>()!.bg,
                  ],
                  stops: const [.55, 1],
                ),
              ),
            ),
          ],
        ),
      );
}

class BlanketStrip extends StatelessWidget {
  const BlanketStrip({
    super.key,
    this.height = 8,
  });

  final double height;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: height,
        width: double.infinity,
        child: BasothoBlanketPattern(
          size: Size(double.infinity, height),
          style: BlanketStyle.heritageStripes,
        ),
      );
}

class _BlanketPainter extends CustomPainter {
  const _BlanketPainter(this.style, this.scale);
  final BlanketStyle style;
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    final colors = [
      MphColors.navy,
      MphColors.green,
      MphColors.red,
      MphColors.cream,
      MphColors.ochre,
    ];
    canvas.drawRect(Offset.zero & size, Paint()..color = colors[3]);
    if (style == BlanketStyle.heritageStripes) {
      for (var i = 0; i < 5; i++) {
        final w = size.width / 5;
        canvas.drawRect(
          Rect.fromLTWH(i * w, 0, w, size.height),
          Paint()..color = colors[i],
        );
      }
      return;
    }
    final band = size.height / 6 * scale;
    for (var i = 0; i < 6; i++) {
      canvas.drawRect(
        Rect.fromLTWH(0, i * band, size.width, band * .72),
        Paint()..color = colors[i % colors.length],
      );
    }
    final motif = Paint()
      ..color = MphColors.cream
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final motifWidth = 28 * scale;
    for (var x = -motifWidth; x < size.width + motifWidth; x += motifWidth) {
      final center = Offset(x, size.height * .5);
      canvas.drawPath(
        Path()
          ..moveTo(center.dx, center.dy - 8)
          ..lineTo(center.dx + 8, center.dy)
          ..lineTo(center.dx, center.dy + 8)
          ..lineTo(center.dx - 8, center.dy)
          ..close(),
        motif,
      );
    }
  }

  @override
  bool shouldRepaint(_BlanketPainter oldDelegate) =>
      oldDelegate.style != style || oldDelegate.scale != scale;
}

class BlanketDivider extends StatelessWidget {
  const BlanketDivider({super.key, this.height = 8});
  final double height;

  @override
  Widget build(BuildContext context) => BlanketStrip(height: height);
}
