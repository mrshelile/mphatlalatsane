import 'package:flutter/material.dart';

abstract final class BlanketGradients {
  static const primary = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF073464), Color(0xFF0A5C42), Color(0xFF0F7A55)],
    stops: [0.0, 0.55, 1.0],
  );

  static const heritage = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFE0A43A), Color(0xFFC8892B), Color(0xFF9C3D2E)],
    stops: [0.0, 0.5, 1.0],
  );

  static const night = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1A2B4A), Color(0xFF12203A)],
  );
}
