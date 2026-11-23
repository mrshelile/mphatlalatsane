import 'package:flutter/material.dart';

import '../blanket_gradients.dart';
import '../mph_theme.dart';

class BlanketProgressBar extends StatelessWidget {
  const BlanketProgressBar({
    super.key,
    required this.value,
    this.height = 8,
  });

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: palette.surfaceHigh),
            Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: value.clamp(0, 1),
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: BlanketGradients.primary,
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
