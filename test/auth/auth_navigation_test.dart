import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/app.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/forgot_password_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/login_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/register_screen.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

import 'offline_auth_repository.dart';

void main() {
  testWidgets('login links open register and forgot password screens', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: AppRoutes.authLogin,
      routes: [
        GoRoute(
          path: AppRoutes.authLogin,
          builder: (_, _) => const LoginScreen(),
        ),
        GoRoute(
          path: AppRoutes.authRegister,
          builder: (_, _) => const RegisterScreen(),
        ),
        GoRoute(
          path: AppRoutes.authForgotPassword,
          builder: (_, _) => const ForgotPasswordScreen(),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(OfflineAuthRepository()),
          routerProvider.overrideWithValue(router),
        ],
        child: const MphApp(),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.authForgotPasswordLink), findsOneWidget);
    expect(find.text(l10n.authRegisterPrompt), findsOneWidget);

    await tester.tap(find.text(l10n.authForgotPasswordLink));
    await tester.pumpAndSettle();
    expect(find.byType(ForgotPasswordScreen), findsOneWidget);

    await tester.tap(find.text(l10n.authBackToSignIn));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    await tester.tap(find.text(l10n.authRegisterPrompt));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterScreen), findsOneWidget);
  });
}
