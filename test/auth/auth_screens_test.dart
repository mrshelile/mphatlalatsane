import 'dart:async';

import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/forgot_password_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/login_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/register_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/reset_password_screen.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

import 'auth_test_app.dart';
import 'fake_auth_repository.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  testWidgets('login validation prevents repository calls', (tester) async {
    final repository = FakeAuthRepository();
    await pumpAuthScreen(tester, repository, const LoginScreen());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'not-an-email');
    await tester.enterText(fields.at(1), '');
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(find.text(l10n.authInvalidEmail), findsOneWidget);
    expect(find.text(l10n.authPasswordTooShort), findsOneWidget);
    expect(repository.signInCalls, 0);
  });

  testWidgets(
    'valid login calls signIn once and disables submit while loading',
    (tester) async {
      final repository = FakeAuthRepository()
        ..signInCompleter = Completer<AuthUser>();
      await pumpAuthScreen(tester, repository, const LoginScreen());

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'user@example.com');
      await tester.enterText(fields.at(1), 'password1');
      await tester.tap(find.byType(BlanketButton));
      await tester.pump();

      expect(repository.signInCalls, 1);
      final submitButton = tester.widget<BlanketButton>(
        find.byType(BlanketButton),
      );
      expect(submitButton.loading, isTrue);
      expect(submitButton.onPressed, isNull);

      repository.signInCompleter!.complete(
        const AuthUser(id: 'user-id', email: 'user@example.com'),
      );
      await tester.pumpAndSettle();
      expect(repository.signInCalls, 1);
    },
  );

  testWidgets('register rejects short and mismatched passwords', (
    tester,
  ) async {
    final repository = FakeAuthRepository();
    await pumpAuthScreen(tester, repository, const RegisterScreen());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'short');
    await tester.enterText(fields.at(2), 'different');
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(find.text(l10n.authPasswordTooShort), findsOneWidget);
    expect(find.text(l10n.authPasswordMismatch), findsOneWidget);
    expect(repository.signUpCalls, 0);
  });

  testWidgets('register shows inbox confirmation without navigating', (
    tester,
  ) async {
    final repository = FakeAuthRepository();
    await pumpAuthScreen(tester, repository, const RegisterScreen());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'password1');
    await tester.enterText(fields.at(2), 'password1');
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(find.text(l10n.authCheckInboxTitle), findsOneWidget);
    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(repository.signUpCalls, 1);
  });

  testWidgets('register passes passwords with whitespace unchanged', (
    tester,
  ) async {
    final repository = FakeAuthRepository();
    await pumpAuthScreen(tester, repository, const RegisterScreen());
    const password = ' password1 ';

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), password);
    await tester.enterText(fields.at(2), password);
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(repository.signUpCalls, 1);
    expect(repository.lastSignUpPassword, password);
  });

  testWidgets('forgot password shows the same neutral response on success or '
      'unknown email', (tester) async {
    for (final failure in <AuthFailure?>[
      null,
      const AuthFailure(message: 'User not found.'),
    ]) {
      final repository = FakeAuthRepository()
        ..sendPasswordResetFailure = failure;
      await pumpAuthScreen(tester, repository, const ForgotPasswordScreen());

      await tester.enterText(find.byType(TextFormField), 'user@example.com');
      await tester.tap(find.byType(BlanketButton));
      await tester.pumpAndSettle();

      expect(find.text(l10n.authResetNeutralMessage), findsOneWidget);
      expect(find.text('User not found.'), findsNothing);
      expect(repository.sendPasswordResetCalls, 1);
    }
  });

  testWidgets('reset password rejects mismatched confirmation', (tester) async {
    final repository = FakeAuthRepository();
    await pumpAuthScreen(tester, repository, const ResetPasswordScreen());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'password1');
    await tester.enterText(fields.at(1), 'password2');
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(find.text(l10n.authPasswordMismatch), findsOneWidget);
    expect(repository.updatePasswordCalls, 0);
  });

  testWidgets('reset password success shows confirmation', (tester) async {
    final repository = FakeAuthRepository();
    await pumpAuthScreen(tester, repository, const ResetPasswordScreen());

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'password1');
    await tester.enterText(fields.at(1), 'password1');
    await tester.tap(find.byType(BlanketButton));
    await tester.pumpAndSettle();

    expect(repository.updatePasswordCalls, 1);
    expect(find.text(l10n.authPasswordUpdated), findsOneWidget);
    expect(find.text(l10n.authReturnHome), findsOneWidget);
  });
}
