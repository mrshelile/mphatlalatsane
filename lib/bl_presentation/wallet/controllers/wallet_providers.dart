import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final walletBalanceProvider = FutureProvider.autoDispose<WalletBalance>(
  (ref) => ref.watch(walletRepositoryProvider).getBalance(),
);

final walletTransactionsProvider =
    FutureProvider.autoDispose<List<WalletTransaction>>(
      (ref) => ref.watch(walletRepositoryProvider).getTransactions(),
    );
