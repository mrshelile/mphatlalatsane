import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/wallet_providers.dart';

class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balance = ref.watch(walletBalanceProvider);
    final txs = ref.watch(walletTransactionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Wallet')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(walletBalanceProvider);
          ref.invalidate(walletTransactionsProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0x1AC4161C),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: MphColors.red, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Demo data only. Deposits, entry fees and withdrawals are '
                      'not enabled.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            balance.when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Text('Could not load balance: $e'),
              data: (b) => _BalanceCard(b),
            ),
            const SizedBox(height: 20),
            Text(
              'Transactions',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            txs.when(
              loading: () => const SizedBox.shrink(),
              error: (e, _) => Text('Could not load transactions: $e'),
              data: (list) =>
                  Column(children: [for (final t in list) _TxTile(t)]),
            ),
          ],
        ),
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard(this.b);
  final WalletBalance b;

  String _fmt(double v) => '${b.currency} ${v.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [MphColors.navy, MphColors.navyDeep, MphColors.green],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Cash balance',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _fmt(b.cash),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _mini('Credits', _fmt(b.credits)),
              _mini('Tournament', _fmt(b.tournament)),
              _mini('Pending', _fmt(b.pending)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _mini(String label, String value) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );
}

class _TxTile extends StatelessWidget {
  const _TxTile(this.t);
  final WalletTransaction t;

  IconData get _icon => switch (t.type) {
    TransactionType.deposit => Icons.south_west,
    TransactionType.withdrawal => Icons.north_east,
    TransactionType.prize => Icons.emoji_events_outlined,
    TransactionType.entryFee => Icons.confirmation_number_outlined,
    TransactionType.purchase => Icons.shopping_bag_outlined,
  };

  Color get _statusColor => switch (t.status) {
    TransactionStatus.completed => MphColors.green,
    TransactionStatus.pending => Colors.orange.shade800,
    TransactionStatus.failed => MphColors.red,
  };

  @override
  Widget build(BuildContext context) {
    final positive = t.amount >= 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: BoxDecoration(
          color: MphColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFDDE5F0)),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0x14073464),
              child: Icon(_icon, color: MphColors.navy, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${t.provider} · ${t.status.name}',
                    style: TextStyle(color: _statusColor, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              '${positive ? '+' : '-'}${t.currency} '
              '${t.amount.abs().toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: positive ? MphColors.green : MphColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
