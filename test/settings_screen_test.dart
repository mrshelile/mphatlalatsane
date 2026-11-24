import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_piece_theme.dart';
import 'package:mphatlalatsane/bl_presentation/settings/views/settings_screen.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('selecting a chess piece theme updates the app preference', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(800, 2000);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('en'),
          theme: MphTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SettingsScreen(),
        ),
      ),
    );

    await tester.tap(
      find.text(lookupAppLocalizations(const Locale('en')).traditional),
    );
    await tester.pump();

    expect(container.read(chessPieceThemeProvider), ChessPieceTheme.classic);
  });
}
