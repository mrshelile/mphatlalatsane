import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';

import 'piece_glyph.dart';

class PlayerPanel extends StatelessWidget {
  const PlayerPanel({
    super.key,
    required this.name,
    required this.color,
    required this.seconds,
    required this.timed,
    required this.active,
    required this.captured,
    this.rotated = false,
  });

  final String name;
  final PieceColor color;
  final int seconds;
  final bool timed;
  final bool active;
  final List<Piece> captured;

  /// Rotate 180° so the player sitting across the table can read it.
  final bool rotated;

  String get _clock {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    final scheme = Theme.of(context).colorScheme;
    final isWhite = color == PieceColor.white;
    final low = timed && seconds <= 30;

    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: active ? palette.green : palette.outline,
          width: active ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isWhite ? palette.cream : palette.navy,
              border: Border.all(color: palette.navy, width: 2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                SizedBox(
                  height: 18,
                  child: Row(
                    children: [
                      for (final p in captured)
                        Padding(
                          padding: const EdgeInsets.only(right: 1),
                          child: PieceGlyph(p, size: 16),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (timed)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: low
                    ? palette.red
                    : (active ? palette.navy : palette.surfaceHigh),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _clock,
                style: TextStyle(
                  fontFeatures: const [FontFeature.tabularFigures()],
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                  color: (low || active)
                      ? palette.cream
                      : scheme.onSurface,
                ),
              ),
            ),
        ],
      ),
    );

    return rotated ? RotatedBox(quarterTurns: 2, child: content) : content;
  }
}
