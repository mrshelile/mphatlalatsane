import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

String? validateAuthEmail(String? value, AppLocalizations l10n) {
  final email = value?.trim() ?? '';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return l10n.authInvalidEmail;
  }
  return null;
}

String? validateAuthPassword(String? value, AppLocalizations l10n) {
  if ((value?.length ?? 0) < 8) {
    return l10n.authPasswordTooShort;
  }
  return null;
}

String? validateAuthPasswordConfirmation(
  String? value,
  String password,
  AppLocalizations l10n,
) {
  if (value != password) {
    return l10n.authPasswordMismatch;
  }
  return null;
}

String? authErrorMessage(AsyncValue<void> state, AppLocalizations l10n) {
  final error = state.asError?.error;
  if (error == null) {
    return null;
  }
  return error is AuthFailure ? error.message : l10n.authGenericError;
}

String? authResetRequestErrorMessage(
  AsyncValue<void> state,
  AppLocalizations l10n,
) {
  final error = state.asError?.error;
  if (error == null) {
    return null;
  }
  final message = error is AuthFailure ? error.message : error.toString();
  final isNetworkOrRateLimit = RegExp(
    r'network|socket|connection|fetch|timeout|timed out|rate[\s_-]?limit|too many requests|429|retryablefetchexception',
    caseSensitive: false,
  ).hasMatch(message);
  return isNetworkOrRateLimit ? l10n.authResetRequestError : null;
}
