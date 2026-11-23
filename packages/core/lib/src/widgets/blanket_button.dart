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
    final heritage = widget.variant == BlanketButtonVariant.heritage;
    final foreground = heritage
        ? const Color(0xFF0B1A33)
        : widget.variant == BlanketButtonVariant.secondary
            ? Theme.of(context).colorScheme.onSurface
            : const Color(0xFFFFFFFF);

    final decoration = BoxDecoration(
      gradient: widget.variant == BlanketButtonVariant.secondary
          ? null
          : widget.variant == BlanketButtonVariant.primary
              ? BlanketGradients.primary
              : BlanketGradients.heritage,
      color: widget.variant == BlanketButtonVariant.secondary
          ? palette.surfaceHigh
          : null,
      borderRadius: BorderRadius.circular(14),
      border: widget.variant == BlanketButtonVariant.secondary
          ? Border.all(color: palette.outline)
          : null,
      boxShadow: widget.variant == BlanketButtonVariant.primary
          ? [
              BoxShadow(
                color: palette.green.withValues(alpha: .35),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ]
          : null,
    );

    final content = widget.loading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: foreground,
            ),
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
              Positioned.fill(
                child:
                    CustomPaint(painter: _DiamondMotifPainter(palette.cream)),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  color: palette.cream,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: 1,
                  color: palette.ochre,
                ),
              ),
              if (_pressed)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0x330B1A33),
                    ),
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
                height: 52,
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

class _DiamondMotifPainter extends CustomPainter {
  const _DiamondMotifPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: .09)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const step = 24.0;
    for (var x = -step; x < size.width + step; x += step) {
      final path = Path()
        ..moveTo(x, size.height * .5)
        ..lineTo(x + 8, size.height * .5 - 8)
        ..lineTo(x + 16, size.height * .5)
        ..lineTo(x + 8, size.height * .5 + 8)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _DiamondMotifPainter oldDelegate) =>
      oldDelegate.color != color;
}
