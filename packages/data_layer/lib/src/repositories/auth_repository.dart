// Freezed factory declarations require class names despite this lint.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_repository.freezed.dart';

abstract interface class AuthRepository {
  AuthUser? get currentUser;

  Stream<AuthEvent> get events;

  Future<SignUpResult> signUp({
    required String email,
    required String password,
  });

  Future<AuthUser> signIn({required String email, required String password});

  Future<void> signOut();

  Future<void> sendPasswordReset(String email);

  Future<void> updatePassword(String password);
}

@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({required String id, String? email}) = _AuthUser;
}

@freezed
abstract class SignUpResult with _$SignUpResult {
  const factory SignUpResult({
    required bool signedIn,
    required bool confirmationRequired,
  }) = _SignUpResult;
}

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signedIn() = _SignedIn;
  const factory AuthEvent.signedOut() = _SignedOut;
  const factory AuthEvent.passwordRecovery() = _PasswordRecovery;
}

@freezed
abstract class AuthFailure with _$AuthFailure implements Exception {
  const factory AuthFailure({required String message}) = _AuthFailure;
}
