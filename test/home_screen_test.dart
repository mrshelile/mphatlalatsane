import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/play/views/home_screen.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('home stays readable at 320 dp and 1.5 text scale', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(320, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final locale in [const Locale('en'), const Locale('st')]) {
      for (final theme in [MphTheme.light(), MphTheme.dark()]) {
        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              locale: locale,
              theme: theme,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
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

        final readyText = locale.languageCode == 'st'
            ? 'U se u loketse ho bapala?'
            : 'Ready for a game?';
        final startText = locale.languageCode == 'st'
            ? 'Qala papali'
            : 'Start a game';
        expect(find.text(readyText), findsOneWidget);
        expect(find.text(startText), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    }
  });
}
