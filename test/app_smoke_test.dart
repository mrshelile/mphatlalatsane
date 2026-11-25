import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/app.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';

import 'auth/offline_auth_repository.dart';

void main() {
  testWidgets('MphApp renders its initial play screen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(OfflineAuthRepository()),
        ],
        child: const MphApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ready for a game?'), findsOneWidget);
    expect(find.text('Start a game'), findsOneWidget);
  });
}
