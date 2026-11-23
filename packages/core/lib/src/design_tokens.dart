import 'package:flutter/material.dart';

abstract final class MphSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class MphRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
}

abstract final class MphShadows {
  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x14073464),
      blurRadius: 18,
      offset: Offset(0, 6),
    ),
  ];
}

abstract final class MphMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);
  static const Curve easeOut = Curves.easeOutCubic;
}
