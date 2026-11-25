import 'dart:async';

import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/auth/data/supabase_auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => SupabaseAuthRepository(),
);

final authEventsProvider = StreamProvider<AuthEvent>(
  (ref) => ref.watch(authRepositoryProvider).events,
);

final currentUserProvider = Provider<AuthUser?>((ref) {
  ref.watch(authEventsProvider);
  return ref.watch(authRepositoryProvider).currentUser;
});

class AuthController extends Notifier<AsyncValue<void>> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  AsyncValue<void> build() => const AsyncData<void>(null);

  Future<SignUpResult> signUp({
    required String email,
    required String password,
  }) => _run(() => _repository.signUp(email: email, password: password));

  Future<AuthUser> signIn({required String email, required String password}) =>
      _run(() => _repository.signIn(email: email, password: password));

  Future<void> sendReset(String email) =>
      _run(() => _repository.sendPasswordReset(email));

  Future<void> updatePassword(String password) =>
      _run(() => _repository.updatePassword(password));

  Future<void> signOut() => _run(_repository.signOut);

  Future<T> _run<T>(Future<T> Function() action) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard(action);
    state = result.when(
      data: (_) => const AsyncData<void>(null),
      error: AsyncError<void>.new,
      loading: () => const AsyncData<void>(null),
    );
    if (result.hasError) {
      Error.throwWithStackTrace(result.error!, result.stackTrace!);
    }
    return result.requireValue;
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AsyncValue<void>>(AuthController.new);
