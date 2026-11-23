import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/play/views/home_screen.dart';

void main() {
  testWidgets('home stays readable at 320 dp and 1.5 text scale', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(320, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final theme in [MphTheme.light(), MphTheme.dark()]) {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: theme,
            home: MediaQuery(
              data: const MediaQueryData(
                size: Size(320, 800),
                textScaler: TextScaler.linear(1.5),
              ),
              child: const HomeScreen(),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Ready for a game?'), findsOneWidget);
      expect(find.text('Start a game'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
