import 'package:data_layer/data_layer.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthUser;

class SupabaseAuthRepository implements AuthRepository {
  // Match the explicit constructor style used by existing app classes.
  // ignore: unnecessary_type_name_in_constructor
  SupabaseAuthRepository() : _client = Supabase.instance.client;

  final SupabaseClient _client;

  @override
  AuthUser? get currentUser {
    final user = _client.auth.currentUser;
    return user == null ? null : _toAuthUser(user);
  }

  @override
  Stream<AuthEvent> get events async* {
    await for (final state in _client.auth.onAuthStateChange) {
      final event = _toAuthEvent(state);
      if (event != null) {
        yield event;
      }
    }
  }

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
  }) async {
    final response = await _withAuthFailure(
      () => _client.auth.signUp(email: email, password: password),
    );
    final signedIn = response.session != null;
    return SignUpResult(signedIn: signedIn, confirmationRequired: !signedIn);
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _withAuthFailure(
      () => _client.auth.signInWithPassword(email: email, password: password),
    );
    final user = response.user;
    if (user == null) {
      throw const AuthFailure(message: 'Sign in did not return a user.');
    }
    return _toAuthUser(user);
  }

  @override
  Future<void> signOut() => _withAuthFailure(_client.auth.signOut);

  @override
  Future<void> sendPasswordReset(String email) => _withAuthFailure(
    () => _client.auth.resetPasswordForEmail(
      email,
      redirectTo: 'mphatlalatsane://reset-callback/',
    ),
  );

  @override
  Future<void> updatePassword(String password) async {
    await _withAuthFailure(
      () => _client.auth.updateUser(UserAttributes(password: password)),
    );
  }

  AuthEvent? _toAuthEvent(AuthState state) => switch (state.event) {
    AuthChangeEvent.initialSession =>
      state.session == null
          ? const AuthEvent.signedOut()
          : const AuthEvent.signedIn(),
    AuthChangeEvent.signedIn => const AuthEvent.signedIn(),
    AuthChangeEvent.signedOut => const AuthEvent.signedOut(),
    AuthChangeEvent.passwordRecovery => const AuthEvent.passwordRecovery(),
    _ => null,
  };

  AuthUser _toAuthUser(User user) => AuthUser(id: user.id, email: user.email);

  Future<T> _withAuthFailure<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AuthException catch (error) {
      throw AuthFailure(message: error.message);
    }
  }
}
