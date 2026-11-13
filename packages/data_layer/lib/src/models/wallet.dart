import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet.freezed.dart';

enum TransactionType { deposit, entryFee, prize, purchase, withdrawal }

enum TransactionStatus { completed, pending, failed }

/// Balances are kept separate on purpose: they are not interchangeable.
@freezed
abstract class WalletBalance with _$WalletBalance {
  const factory WalletBalance({
    required double cash,
    required double credits,
    required double tournament,
    required double pending,
    @Default('LSL') String currency,
  }) = _WalletBalance;
}

@freezed
abstract class WalletTransaction with _$WalletTransaction {
  const factory WalletTransaction({
    required String id,
    required TransactionType type,
    required double amount,
    required String currency,
    required String provider,
    required TransactionStatus status,
    required String description,
    required DateTime createdAt,
  }) = _WalletTransaction;
}
