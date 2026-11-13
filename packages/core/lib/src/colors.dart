import 'package:flutter/material.dart';

/// Brand colours taken from the MPHATLALATSANE logo.
abstract final class MphColors {
  /// Navy of the "M" and wordmark.
  static const navy = Color(0xFF073464);
  static const navyDeep = Color(0xFF0A2A5C);

  /// Red swoosh.
  static const red = Color(0xFFC4161C);

  /// Green of the tagline and right half of the "M".
  static const green = Color(0xFF0A5C42);

  static const ink = Color(0xFF0B1A33);
  static const background = Color(0xFFF6F8FC);
  static const surface = Colors.white;

  // Board
  static const boardLight = Color(0xFFEAF0F8);
  static const boardDark = Color(0xFF4F72A8);

  // Overlays (alpha baked in)
  static const selected = Color(0x990A5C42);
  static const lastMove = Color(0x66C4161C);
  static const moveHint = Color(0xAA0A5C42);
  static const checkGlow = Color(0xCCC4161C);
}
