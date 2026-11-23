import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../blanket_gradients.dart';
import '../mph_theme.dart';

enum BlanketButtonVariant { primary, heritage, secondary }

class BlanketButton extends StatefulWidget {
  const BlanketButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.variant = BlanketButtonVariant.primary,
    this.expand = false,
    this.loading = false,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final BlanketButtonVariant variant;
  final bool expand;
  final bool loading;

  @override
  State<BlanketButton> createState() => _BlanketButtonState();
}

class _BlanketButtonState extends State<BlanketButton> {
  bool _pressed = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    final disabled = widget.onPressed == null || widget.loading;
    final foreground = widget.variant == BlanketButtonVariant.heritage
        ? palette.navy
        : widget.variant == BlanketButtonVariant.secondary
        ? Theme.of(context).colorScheme.onSurface
        : const Color(0xFFFFFFFF);

    final fillColor = widget.variant == BlanketButtonVariant.secondary
        ? palette.surfaceHigh
        : null;
    final gradient = switch (widget.variant) {
      BlanketButtonVariant.primary => BlanketGradients.primary,
      BlanketButtonVariant.heritage => LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [palette.cream, palette.ochre],
      ),
      BlanketButtonVariant.secondary => null,
    };
    final decoration = BoxDecoration(
      color: fillColor,
      gradient: gradient,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: widget.variant == BlanketButtonVariant.secondary
            ? palette.outline
            : Colors.transparent,
      ),
      boxShadow: widget.variant == BlanketButtonVariant.primary
          ? [
              BoxShadow(
                color: palette.green.withValues(alpha: .18),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ]
          : null,
    );

    final content = widget.loading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
          )
        : Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 20, color: foreground),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          );

    Widget button = AnimatedScale(
      scale: _pressed ? .97 : 1,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOutCubic,
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              if (widget.variant != BlanketButtonVariant.secondary)
                const Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  child: _HeritageEdge(),
                ),
              if (widget.variant != BlanketButtonVariant.secondary)
                const Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _HeritagePinstripe(),
                ),
              if (widget.variant != BlanketButtonVariant.secondary)
                Positioned(
                  right: 14,
                  top: 0,
                  bottom: 0,
                  child: Center(
                    child: CustomPaint(
                      size: const Size.square(19),
                      painter: _HeritageShieldPainter(
                        widget.variant == BlanketButtonVariant.heritage
                            ? palette.navy.withValues(alpha: .72)
                            : palette.cream.withValues(alpha: .82),
                      ),
                    ),
                  ),
                ),
              if (_pressed)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: const Color(0x330B1A33)),
                  ),
                ),
              if (_focused)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: palette.ochre, width: 2),
                    ),
                  ),
                ),
              SizedBox(
                height: 56,
                width: widget.expand ? double.infinity : null,
                child: Center(child: content),
              ),
            ],
          ),
        ),
      ),
    );

    if (disabled) {
      button = Opacity(opacity: widget.loading ? 1 : .45, child: button);
    }

    return Semantics(
      button: true,
      label: widget.label,
      enabled: !disabled,
      excludeSemantics: true,
      child: Focus(
        onFocusChange: (v) => setState(() => _focused = v),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: disabled ? null : (_) => setState(() => _pressed = true),
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: disabled
              ? null
              : (_) {
                  setState(() => _pressed = false);
                  SystemSound.play(SystemSoundType.click);
                  widget.onPressed?.call();
                },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: button,
          ),
        ),
      ),
    );
  }
}

class _HeritageEdge extends StatelessWidget {
  const _HeritageEdge();

  @override
  Widget build(BuildContext context) => Container(
    width: 4,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF073464),
          Color(0xFF0A5C42),
          Color(0xFFF4EBDD),
          Color(0xFFC4161C),
          Color(0xFFE0A43A),
        ],
      ),
    ),
  );
}

class _HeritagePinstripe extends StatelessWidget {
  const _HeritagePinstripe();

  @override
  Widget build(BuildContext context) => Container(
    height: 3,
    decoration: const BoxDecoration(gradient: BlanketGradients.heritage),
  );
}

class _HeritageShieldPainter extends CustomPainter {
  const _HeritageShieldPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final shield = Path()
      ..moveTo(size.width * .2, size.height * .12)
      ..lineTo(size.width * .8, size.height * .12)
      ..lineTo(size.width * .72, size.height * .62)
      ..lineTo(size.width * .5, size.height * .9)
      ..lineTo(size.width * .28, size.height * .62)
      ..close();
    canvas
      ..drawPath(shield, paint)
      ..drawLine(
        Offset(size.width * .5, size.height * .26),
        Offset(size.width * .5, size.height * .72),
        paint,
      )
      ..drawLine(
        Offset(size.width * .32, size.height * .43),
        Offset(size.width * .68, size.height * .43),
        paint,
      );
  }

  @override
  bool shouldRepaint(covariant _HeritageShieldPainter oldDelegate) =>
      oldDelegate.color != color;
}
