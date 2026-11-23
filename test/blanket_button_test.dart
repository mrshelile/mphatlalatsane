import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BlanketButton variants expose semantics', (tester) async {
    final handle = tester.ensureSemantics();
    for (final variant in BlanketButtonVariant.values) {
      await tester.pumpWidget(
        MaterialApp(
          theme: MphTheme.light(),
          home: Scaffold(
            body: Center(
              child: BlanketButton(
                label: 'Start',
                icon: Icons.play_arrow_rounded,
                variant: variant,
                onPressed: () {},
              ),
            ),
          ),
        ),
      );

      expect(find.text('Start'), findsOneWidget);
      expect(find.bySemanticsLabel('Start'), findsOneWidget);
    }
    handle.dispose();
  });

  testWidgets('BlanketButton disabled and loading states render', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MphTheme.dark(),
        home: const Scaffold(
          body: Center(
            child: Column(
              children: [
                BlanketButton(label: 'Disabled', onPressed: null),
                SizedBox(height: 12),
                BlanketButton(label: 'Loading', onPressed: null, loading: true),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('Disabled'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
