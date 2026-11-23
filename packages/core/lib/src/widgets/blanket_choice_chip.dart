import 'package:flutter/material.dart';

import '../blanket_gradients.dart';
import '../mph_theme.dart';

class BlanketChoiceChip extends StatelessWidget {
  const BlanketChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    final foreground = selected
        ? const Color(0xFFFFFFFF)
        : Theme.of(context).colorScheme.onSurface;
    return GestureDetector(
      onTap: () => onSelected(!selected),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutCubic,
        constraints: const BoxConstraints(minHeight: 44),
        decoration: BoxDecoration(
          gradient: selected ? BlanketGradients.primary : null,
          color: selected ? null : palette.surfaceHigh,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? palette.ochre : palette.outline,
          ),
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                const Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: Color(0xFFFFFFFF),
                ),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BlanketChoiceSegment extends StatelessWidget {
  const BlanketChoiceSegment({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          for (final option in options)
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: option == options.last ? 0 : 6,
                ),
                child: BlanketChoiceChip(
                  label: option,
                  selected: selected == option,
                  onSelected: (_) => onSelected(option),
                ),
              ),
            ),
        ],
      );
}
