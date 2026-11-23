import 'package:flutter/material.dart';

import '../mph_theme.dart';

class MphCard extends StatelessWidget {
  const MphCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 16,
    this.gradient,
    this.elevated = false,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Gradient? gradient;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Container(
      decoration: BoxDecoration(
        color: gradient == null ? palette.surface : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: palette.outline),
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: palette.navy.withValues(alpha: .14),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      padding: padding,
      child: child,
    );
  }
}
