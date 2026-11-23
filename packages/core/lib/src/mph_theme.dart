import 'package:flutter/material.dart';

import 'colors.dart';
import 'blanket_gradients.dart';

@immutable
class MphPalette extends ThemeExtension<MphPalette> {
  const MphPalette({
    required this.bg,
    required this.surface,
    required this.surfaceHigh,
    required this.outline,
    required this.cream,
    required this.ochre,
    required this.clay,
    required this.navy,
    required this.green,
    required this.red,
    required this.boardLight,
    required this.boardDark,
  });

  final Color bg;
  final Color surface;
  final Color surfaceHigh;
  final Color outline;
  final Color cream;
  final Color ochre;
  final Color clay;
  final Color navy;
  final Color green;
  final Color red;
  final Color boardLight;
  final Color boardDark;

  static const light = MphPalette(
    bg: Color(0xFFF6F8FC),
    surface: Color(0xFFFFFFFF),
    surfaceHigh: Color(0xFFEDF2F8),
    outline: Color(0xFFD5DDEB),
    cream: Color(0xFFF4EBDD),
    ochre: Color(0xFFC8892B),
    clay: Color(0xFF9C3D2E),
    navy: Color(0xFF073464),
    green: Color(0xFF0A5C42),
    red: Color(0xFFC4161C),
    boardLight: Color(0xFFEAF0F8),
    boardDark: Color(0xFF4F72A8),
  );

  static const dark = MphPalette(
    bg: Color(0xFF0A1426),
    surface: Color(0xFF12203A),
    surfaceHigh: Color(0xFF1A2B4A),
    outline: Color(0xFF2C4066),
    cream: Color(0xFFF4EBDD),
    ochre: Color(0xFFE0A43A),
    clay: Color(0xFF9C3D2E),
    navy: Color(0xFF073464),
    green: Color(0xFF0F7A55),
    red: Color(0xFFE5484D),
    boardLight: Color(0xFFC9D6EA),
    boardDark: Color(0xFF3F5F94),
  );

  @override
  MphPalette copyWith({
    Color? bg,
    Color? surface,
    Color? surfaceHigh,
    Color? outline,
    Color? cream,
    Color? ochre,
    Color? clay,
    Color? navy,
    Color? green,
    Color? red,
    Color? boardLight,
    Color? boardDark,
  }) =>
      MphPalette(
        bg: bg ?? this.bg,
        surface: surface ?? this.surface,
        surfaceHigh: surfaceHigh ?? this.surfaceHigh,
        outline: outline ?? this.outline,
        cream: cream ?? this.cream,
        ochre: ochre ?? this.ochre,
        clay: clay ?? this.clay,
        navy: navy ?? this.navy,
        green: green ?? this.green,
        red: red ?? this.red,
        boardLight: boardLight ?? this.boardLight,
        boardDark: boardDark ?? this.boardDark,
      );

  @override
  ThemeExtension<MphPalette> lerp(
    covariant ThemeExtension<MphPalette>? other,
    double t,
  ) {
    if (other is! MphPalette) return this;
    Color lerp(Color a, Color b) => Color.lerp(a, b, t)!;
    return MphPalette(
      bg: lerp(bg, other.bg),
      surface: lerp(surface, other.surface),
      surfaceHigh: lerp(surfaceHigh, other.surfaceHigh),
      outline: lerp(outline, other.outline),
      cream: lerp(cream, other.cream),
      ochre: lerp(ochre, other.ochre),
      clay: lerp(clay, other.clay),
      navy: lerp(navy, other.navy),
      green: lerp(green, other.green),
      red: lerp(red, other.red),
      boardLight: lerp(boardLight, other.boardLight),
      boardDark: lerp(boardDark, other.boardDark),
    );
  }
}

abstract final class MphTheme {
  static ThemeData light() {
    const p = MphPalette.light;
    const onSurfaceMuted = Color(0xFF4A5B7A);
    final scheme = const ColorScheme.light(
      primary: MphColors.navy,
      onPrimary: Color(0xFFFFFFFF),
      secondary: MphColors.green,
      onSecondary: Color(0xFFFFFFFF),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF0B1A33),
      error: Color(0xFFC4161C),
      onError: Color(0xFFFFFFFF),
      outline: Color(0xFFD5DDEB),
    );
    return _theme(scheme, p, onSurfaceMuted);
  }

  static ThemeData dark() {
    const p = MphPalette.dark;
    const onSurfaceMuted = Color(0xFF9FB0CC);
    final scheme = const ColorScheme.dark(
      primary: Color(0xFF0F7A55),
      onPrimary: Color(0xFFFFFFFF),
      secondary: Color(0xFFE0A43A),
      onSecondary: Color(0xFF0B1A33),
      surface: Color(0xFF12203A),
      onSurface: Color(0xFFEAF0FA),
      error: Color(0xFFE5484D),
      onError: Color(0xFF0B1A33),
      outline: Color(0xFF2C4066),
    );
    return _theme(scheme, p, onSurfaceMuted);
  }

  static ThemeData _theme(
    ColorScheme scheme,
    MphPalette palette,
    Color muted,
  ) =>
      ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: palette.bg,
        extensions: [palette],
        appBarTheme: AppBarTheme(
          backgroundColor: palette.bg,
          foregroundColor: scheme.onSurface,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: palette.surface,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: palette.outline),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 52),
            backgroundColor: palette.green,
            foregroundColor: const Color(0xFFFFFFFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(48, 52),
            foregroundColor: scheme.onSurface,
            side: BorderSide(color: palette.outline),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: palette.surfaceHigh,
          selectedColor: palette.navy,
          secondarySelectedColor: palette.navy,
          disabledColor: palette.surfaceHigh,
          labelStyle: TextStyle(
            color: scheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          secondaryLabelStyle: const TextStyle(
            color: Color(0xFFFFFFFF),
            fontWeight: FontWeight.w700,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          shape: StadiumBorder(side: BorderSide(color: palette.outline)),
          side: BorderSide(color: palette.outline),
          checkmarkColor: const Color(0xFFFFFFFF),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: palette.surfaceHigh,
          labelStyle: TextStyle(color: muted),
          floatingLabelStyle: TextStyle(color: scheme.onSurface),
          hintStyle: TextStyle(color: muted),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: palette.outline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: palette.outline),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: palette.ochre, width: 2),
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? const Color(0xFFFFFFFF)
                : palette.surfaceHigh,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? palette.green
                : palette.outline,
          ),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: palette.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: palette.surface,
          modalBackgroundColor: palette.surface,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: palette.surfaceHigh,
          contentTextStyle: TextStyle(color: scheme.onSurface),
          actionTextColor: palette.ochre,
        ),
        dividerTheme: DividerThemeData(
          color: palette.outline,
          thickness: 1,
          space: 1,
        ),
      );
}

/// Standard rounded white card decoration used across screens.
BoxDecoration mphCardDecoration() => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFDDE5F0)),
    );
