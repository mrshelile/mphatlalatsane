import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/app.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

import 'auth/offline_auth_repository.dart';

void main() {
  testWidgets('Sesotho locale keeps MaterialLocalizations available', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localeProvider.overrideWith((ref) => const Locale('st')),
          authRepositoryProvider.overrideWithValue(OfflineAuthRepository()),
        ],
        child: const MphApp(),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    final sesotho = lookupAppLocalizations(const Locale('st'));
    expect(find.text(sesotho.readyForGame), findsOneWidget);
    expect(find.text(sesotho.startAGame), findsOneWidget);
    final context = tester.element(find.text(sesotho.readyForGame));
    expect(MaterialLocalizations.of(context).copyButtonLabel, 'Kopitsa');
  });

  testWidgets('the Settings language selector switches the whole app', (
    tester,
  ) async {
    final english = lookupAppLocalizations(const Locale('en'));
    final sesotho = lookupAppLocalizations(const Locale('st'));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(OfflineAuthRepository()),
        ],
        child: const MphApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text(english.settings),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text(english.settings));
    await tester.pumpAndSettle();
    await tester.tap(find.text(sesotho.sesotho));
    await tester.pumpAndSettle();

    expect(find.text(sesotho.settings), findsOneWidget);
    expect(find.text(sesotho.appearance), findsOneWidget);
    expect(find.text(sesotho.language), findsOneWidget);

    await tester.tap(find.text(sesotho.english));
    await tester.pumpAndSettle();

    expect(find.text(english.settings), findsOneWidget);
    expect(find.text(english.appearance), findsOneWidget);
  });
}
