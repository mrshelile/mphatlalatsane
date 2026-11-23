import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../bl_presentation/profile/controllers/profile_providers.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = ref.watch(recentGamesProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('History'),
      ),
      body: Column(
        children: [
          const BlanketStrip(height: 6),
          Expanded(
            child: games.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  Center(child: Text('Could not load history')),
              data: (list) => list.isEmpty
                  ? const Center(child: Text('No games played yet'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, i) => MphCard(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          '${list[i].whiteName} vs ${list[i].blackName}',
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
