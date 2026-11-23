import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

double _luminance(dynamic color) {
  final channels = [
    color.red / 255,
    color.green / 255,
    color.blue / 255,
  ].map((channel) {
    return channel <= 0.03928
        ? channel / 12.92
        : ((channel + 0.055) / 1.055) * ((channel + 0.055) / 1.055);
  }).toList();
  return 0.2126 * channels[0] + 0.7152 * channels[1] + 0.0722 * channels[2];
}

double _contrast(dynamic foreground, dynamic background) {
  final a = _luminance(foreground);
  final b = _luminance(background);
  return (a > b ? (a + 0.05) / (b + 0.05) : (b + 0.05) / (a + 0.05));
}

void main() {
  test('light and dark primary text and outline contrast', () {
    final pairs = [
      (const Color(0xFF0B1A33), MphPalette.light.bg),
      (const Color(0xFF4A5B7A), MphPalette.light.surface),
      (const Color(0xFFEAF0FA), MphPalette.dark.bg),
      (const Color(0xFF9FB0CC), MphPalette.dark.surface),
    ];
    for (final pair in pairs) {
      expect(_contrast(pair.$1, pair.$2), greaterThanOrEqualTo(4.5));
    }

    expect(
      _contrast(MphPalette.light.outline, MphPalette.light.surface),
      greaterThanOrEqualTo(3),
    );
    expect(
      _contrast(MphPalette.dark.outline, MphPalette.dark.surface),
      greaterThanOrEqualTo(3),
    );
  });

  test('heritage ink contrast on cream and ochre', () {
    expect(
      _contrast(const Color(0xFF0B1A33), MphPalette.dark.ochre),
      greaterThanOrEqualTo(4.5),
    );
  });
}
