import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/app.dart';

void main() {
  testWidgets('MphApp renders its initial play screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MphApp()));
    await tester.pumpAndSettle();
    expect(find.text('Chess · Two players, one phone'), findsOneWidget);
  });
}
