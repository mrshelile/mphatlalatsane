import '../models/wallet.dart';

abstract class WalletRepository {
  Future<WalletBalance> getBalance();
  Future<List<WalletTransaction>> getTransactions();
}

/// Mock data. Real money features stay disabled until legal/payment approval.
class MockWalletRepository implements WalletRepository {
  Future<void> _latency() =>
      Future<void>.delayed(const Duration(milliseconds: 300));

  @override
  Future<WalletBalance> getBalance() async {
    await _latency();
    return const WalletBalance(
      cash: 250.00,
      credits: 50.00,
      tournament: 20.00,
      pending: 100.00,
    );
  }

  @override
  Future<List<WalletTransaction>> getTransactions() async {
    await _latency();
    final now = DateTime.now();
    return [
      WalletTransaction(
        id: 'tx_1006',
        type: TransactionType.deposit,
        amount: 100,
        currency: 'LSL',
        provider: 'M-Pesa',
        status: TransactionStatus.pending,
        description: 'Deposit via M-Pesa',
        createdAt: now.subtract(const Duration(minutes: 12)),
      ),
      WalletTransaction(
        id: 'tx_1005',
        type: TransactionType.prize,
        amount: 80,
        currency: 'LSL',
        provider: 'MPHATLALATSANE',
        status: TransactionStatus.completed,
        description: 'Daily Chess Challenge - 1st place',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      WalletTransaction(
        id: 'tx_1004',
        type: TransactionType.entryFee,
        amount: -20,
        currency: 'LSL',
        provider: 'MPHATLALATSANE',
        status: TransactionStatus.completed,
        description: 'Maseru District Championship entry',
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      WalletTransaction(
        id: 'tx_1003',
        type: TransactionType.purchase,
        amount: -35,
        currency: 'LSL',
        provider: 'EcoCash',
        status: TransactionStatus.completed,
        description: 'Premium board theme',
        createdAt: now.subtract(const Duration(days: 4)),
      ),
      WalletTransaction(
        id: 'tx_1002',
        type: TransactionType.deposit,
        amount: 200,
        currency: 'LSL',
        provider: 'EcoCash',
        status: TransactionStatus.completed,
        description: 'Deposit via EcoCash',
        createdAt: now.subtract(const Duration(days: 6)),
      ),
      WalletTransaction(
        id: 'tx_1001',
        type: TransactionType.withdrawal,
        amount: -50,
        currency: 'LSL',
        provider: 'M-Pesa',
        status: TransactionStatus.failed,
        description: 'Withdrawal to M-Pesa',
        createdAt: now.subtract(const Duration(days: 9)),
      ),
    ];
  }
}
