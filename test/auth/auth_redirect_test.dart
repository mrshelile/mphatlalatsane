import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';

void main() {
  const signedInUser = AuthUser(id: 'user-id', email: 'user@example.com');

  group('authRedirect', () {
    test('only redirects signed-out account and online routes', () {
      expect(authRedirect(null, false, '/online/match'), '/auth/login');
      expect(authRedirect(null, false, '/account/settings'), '/auth/login');
      for (final location in [
        '/home',
        '/play',
        '/chess',
        '/profile',
        '/history',
        '/wallet',
        '/settings',
      ]) {
        expect(authRedirect(null, false, location), isNull);
      }
    });

    test('redirects signed-in users away from auth routes', () {
      expect(authRedirect(signedInUser, false, '/auth/login'), '/home');
      expect(authRedirect(signedInUser, false, '/auth/register'), '/home');
    });

    test('password recovery forces the reset route', () {
      expect(authRedirect(null, true, '/home'), '/auth/reset-password');
      expect(
        authRedirect(signedInUser, true, '/auth/login'),
        '/auth/reset-password',
      );
      expect(authRedirect(signedInUser, true, '/auth/reset-password'), isNull);
    });

    test('custom recovery links redirect before Supabase emits an event', () {
      expect(
        authRedirect(
          null,
          false,
          'mphatlalatsane://reset-callback/?code=example',
        ),
        '/auth/reset-password?recovery_callback=true',
      );
      expect(
        authRedirect(
          signedInUser,
          false,
          '/auth/reset-password?recovery_callback=true',
        ),
        isNull,
      );
    });

    testWidgets('GoRouter opens the reset screen for a custom callback URI', (
      tester,
    ) async {
      final router = GoRouter(
        initialLocation: 'mphatlalatsane://reset-callback/?code=example',
        redirect: (_, state) =>
            authRedirect(signedInUser, false, state.uri.toString()),
        routes: [
          GoRoute(
            path: AppRoutes.authResetPassword,
            builder: (_, _) => const Scaffold(body: Text('Reset screen')),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();

      expect(find.text('Reset screen'), findsOneWidget);
      expect(find.text('Page not found'), findsNothing);
    });
  });
}
