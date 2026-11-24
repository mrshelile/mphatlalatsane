import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/app.dart';

void main() {
  testWidgets('Sesotho locale keeps MaterialLocalizations available', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [localeProvider.overrideWith((ref) => const Locale('st'))],
        child: const MphApp(),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('U se u loketse ho bapala?'), findsOneWidget);
    expect(find.text('Qala papali'), findsOneWidget);
  });

  testWidgets('the Settings language selector switches the whole app', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MphApp()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Settings'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sesotho'));
    await tester.pumpAndSettle();

    expect(find.text('Litlhophiso'), findsOneWidget);
    expect(find.text('Ponahalo'), findsOneWidget);
    expect(find.text('Tsa setso'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);
  });
}
