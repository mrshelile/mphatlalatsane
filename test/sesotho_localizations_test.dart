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
  });
}
