import 'package:flutter/material.dart';

import '../mph_theme.dart';

class MphCard extends StatelessWidget {
  const MphCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 16,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: palette.outline),
      ),
      padding: padding,
      child: child,
    );
  }
}
