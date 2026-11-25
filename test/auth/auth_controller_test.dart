import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';

import 'fake_auth_repository.dart';

void main() {
  test('signUp returns confirmationRequired without signing in', () async {
    final repository = FakeAuthRepository();
    final container = _container(repository);
    addTearDown(container.dispose);
    addTearDown(repository.dispose);

    final result = await container
        .read(authControllerProvider.notifier)
        .signUp(email: 'user@example.com', password: 'password1');

    expect(result.confirmationRequired, isTrue);
    expect(result.signedIn, isFalse);
    expect(repository.currentUser, isNull);
    expect(repository.signUpCalls, 1);
    expect(container.read(authControllerProvider).hasValue, isTrue);
  });

  test(
    'signIn failure is retained as AsyncError with its AuthFailure message',
    () async {
      const failure = AuthFailure(message: 'Credentials were rejected.');
      final repository = FakeAuthRepository()..signInFailure = failure;
      final container = _container(repository);
      addTearDown(container.dispose);
      addTearDown(repository.dispose);

      await expectLater(
        container
            .read(authControllerProvider.notifier)
            .signIn(email: 'user@example.com', password: 'password1'),
        throwsA(same(failure)),
      );

      final state = container.read(authControllerProvider);
      expect(state.hasError, isTrue);
      expect(state.asError!.error, same(failure));
      expect((state.asError!.error as AuthFailure).message, failure.message);
      expect(repository.signInCalls, 1);
    },
  );

  test('sendReset success produces AsyncData', () async {
    final repository = FakeAuthRepository();
    final container = _container(repository);
    addTearDown(container.dispose);
    addTearDown(repository.dispose);

    await container
        .read(authControllerProvider.notifier)
        .sendReset('user@example.com');

    expect(container.read(authControllerProvider).hasValue, isTrue);
    expect(repository.sendPasswordResetCalls, 1);
    expect(repository.lastResetEmail, 'user@example.com');
  });

  test('sendReset failure produces AsyncError', () async {
    const failure = AuthFailure(message: 'Reset request failed.');
    final repository = FakeAuthRepository()..sendPasswordResetFailure = failure;
    final container = _container(repository);
    addTearDown(container.dispose);
    addTearDown(repository.dispose);

    await expectLater(
      container
          .read(authControllerProvider.notifier)
          .sendReset('user@example.com'),
      throwsA(same(failure)),
    );

    final state = container.read(authControllerProvider);
    expect(state.hasError, isTrue);
    expect(state.asError!.error, same(failure));
    expect(repository.sendPasswordResetCalls, 1);
  });

  test('updatePassword success produces AsyncData', () async {
    final repository = FakeAuthRepository();
    final container = _container(repository);
    addTearDown(container.dispose);
    addTearDown(repository.dispose);

    await container
        .read(authControllerProvider.notifier)
        .updatePassword('newPassword1');

    expect(container.read(authControllerProvider).hasValue, isTrue);
    expect(repository.updatePasswordCalls, 1);
    expect(repository.lastUpdatedPassword, 'newPassword1');
  });

  test('signOut clears the current user', () async {
    const user = AuthUser(id: 'user-id', email: 'user@example.com');
    final repository = FakeAuthRepository(currentUser: user);
    final container = _container(repository);
    addTearDown(container.dispose);
    addTearDown(repository.dispose);

    await container.read(authControllerProvider.notifier).signOut();

    expect(repository.currentUser, isNull);
    expect(repository.signOutCalls, 1);
    expect(container.read(authControllerProvider).hasValue, isTrue);
  });
}

ProviderContainer _container(FakeAuthRepository repository) =>
    ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(repository)],
    );
