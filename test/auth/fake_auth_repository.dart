import 'dart:async';

import 'package:data_layer/data_layer.dart';

class FakeAuthRepository implements AuthRepository {
  // Keep the fixture constructor style consistent with repository test doubles.
  // ignore: unnecessary_type_name_in_constructor
  FakeAuthRepository({
    this.currentUser,
    this.signUpResult = const SignUpResult(
      signedIn: false,
      confirmationRequired: true,
    ),
    this.signInResult = const AuthUser(
      id: 'test-user',
      email: 'user@example.com',
    ),
    this.signUpUser = const AuthUser(
      id: 'test-user',
      email: 'user@example.com',
    ),
  });

  @override
  AuthUser? currentUser;
  SignUpResult signUpResult;
  AuthUser signInResult;
  AuthUser signUpUser;

  AuthFailure? signUpFailure;
  AuthFailure? signInFailure;
  AuthFailure? sendPasswordResetFailure;
  AuthFailure? updatePasswordFailure;
  AuthFailure? signOutFailure;

  Completer<SignUpResult>? signUpCompleter;
  Completer<AuthUser>? signInCompleter;
  Completer<void>? sendPasswordResetCompleter;
  Completer<void>? updatePasswordCompleter;
  Completer<void>? signOutCompleter;

  int signUpCalls = 0;
  int signInCalls = 0;
  int sendPasswordResetCalls = 0;
  int updatePasswordCalls = 0;
  int signOutCalls = 0;

  String? lastSignUpEmail;
  String? lastSignUpPassword;
  String? lastSignInEmail;
  String? lastSignInPassword;
  String? lastResetEmail;
  String? lastUpdatedPassword;

  final _eventsController = StreamController<AuthEvent>.broadcast(sync: true);

  @override
  Stream<AuthEvent> get events => _eventsController.stream;

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
  }) async {
    signUpCalls++;
    lastSignUpEmail = email;
    lastSignUpPassword = password;
    final failure = signUpFailure;
    if (failure != null) {
      throw failure;
    }
    final completer = signUpCompleter;
    final result = completer == null ? signUpResult : await completer.future;
    if (result.signedIn) {
      currentUser = signUpUser;
      _eventsController.add(const AuthEvent.signedIn());
    }
    return result;
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    signInCalls++;
    lastSignInEmail = email;
    lastSignInPassword = password;
    final failure = signInFailure;
    if (failure != null) {
      throw failure;
    }
    final completer = signInCompleter;
    final user = completer == null ? signInResult : await completer.future;
    currentUser = user;
    _eventsController.add(const AuthEvent.signedIn());
    return user;
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    sendPasswordResetCalls++;
    lastResetEmail = email;
    final failure = sendPasswordResetFailure;
    if (failure != null) {
      throw failure;
    }
    await sendPasswordResetCompleter?.future;
  }

  @override
  Future<void> updatePassword(String password) async {
    updatePasswordCalls++;
    lastUpdatedPassword = password;
    final failure = updatePasswordFailure;
    if (failure != null) {
      throw failure;
    }
    await updatePasswordCompleter?.future;
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
    final failure = signOutFailure;
    if (failure != null) {
      throw failure;
    }
    await signOutCompleter?.future;
    currentUser = null;
    _eventsController.add(const AuthEvent.signedOut());
  }

  Future<void> dispose() => _eventsController.close();
}
