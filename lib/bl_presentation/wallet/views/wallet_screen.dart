import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

import '../controllers/wallet_providers.dart';

class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balance = ref.watch(walletBalanceProvider);
    final txs = ref.watch(walletTransactionsProvider);

    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(l10n.wallet),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(walletBalanceProvider);
          ref.invalidate(walletTransactionsProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const BlanketStrip(height: 6),
            const SizedBox(height: 12),
            MphCard(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.walletDemoOnly,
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
              error: (e, _) => Text(l10n.couldNotLoadBalance('$e')),
              data: (b) => _BalanceCard(b),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.transactions,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            txs.when(
              loading: () => const SizedBox.shrink(),
              error: (e, _) => Text(l10n.couldNotLoadTransactions('$e')),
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
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: BlanketGradients.primary,
        border: Border.all(color: palette.cream),
        boxShadow: [
          BoxShadow(
            color: palette.navy.withValues(alpha: .25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.cashBalance,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            _fmt(b.cash),
            style: TextStyle(
              color: palette.cream,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _mini(context, context.l10n.credits, _fmt(b.credits)),
              _mini(
                context,
                context.l10n.tournamentBalance,
                _fmt(b.tournament),
              ),
              _mini(context, context.l10n.pending, _fmt(b.pending)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _mini(BuildContext context, String label, String value) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: palette.cream, fontSize: 12)),
          Text(
            value,
            style: TextStyle(
              color: palette.cream,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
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

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    final l10n = context.l10n;
    final statusColor = switch (t.status) {
      TransactionStatus.completed => palette.green,
      TransactionStatus.pending => palette.ochre,
      TransactionStatus.failed => palette.red,
    };
    final positive = t.amount >= 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: MphCard(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: palette.surfaceHigh,
              child: Icon(_icon, color: palette.navy, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    switch (t.type) {
                      TransactionType.deposit => l10n.depositVia(t.provider),
                      TransactionType.prize => l10n.dailyChessPrize,
                      TransactionType.entryFee => l10n.championshipEntry,
                      TransactionType.purchase => l10n.premiumBoardTheme,
                      TransactionType.withdrawal => l10n.withdrawalTo(
                        t.provider,
                      ),
                    },
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${t.provider} · ${switch (t.status) {
                      TransactionStatus.completed => l10n.statusCompleted,
                      TransactionStatus.pending => l10n.statusPending,
                      TransactionStatus.failed => l10n.statusFailed,
                    }}',
                    style: TextStyle(color: statusColor, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              '${positive ? '+' : '-'}${t.currency} '
              '${t.amount.abs().toStringAsFixed(2)}',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: positive
                    ? palette.green
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
