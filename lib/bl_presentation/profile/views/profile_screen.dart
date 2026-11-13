import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/profile_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(myProfileProvider);
    final games = ref.watch(recentGamesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          profile.when(
            loading: () => const Center(
                child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator())),
            error: (e, _) => Text('Could not load profile: $e'),
            data: (p) => _ProfileHeader(p),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text('Recent games (this device)',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
              ),
              TextButton(
                onPressed: () => ref.read(gameRepositoryProvider).clear(),
                child: const Text('Clear'),
              ),
            ],
          ),
          games.when(
            loading: () => const SizedBox.shrink(),
            error: (e, _) => Text('Could not load games: $e'),
            data: (list) => list.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No games yet. Play one from the Play tab.'),
                  )
                : Column(children: [for (final g in list) _GameTile(g)]),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader(this.p);
  final PlayerProfile p;

  @override
  Widget build(BuildContext context) {
    final initials = p.displayName
        .split(' ')
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0])
        .join();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: mphCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: MphColors.navy,
                child: Text(initials,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.displayName,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w900)),
                    Text('@${p.username} · ${p.country}'),
                    Text(p.playerNumber,
                        style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                children: [
                  Text('${p.rating}',
                      style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: MphColors.green)),
                  const Text('Rating', style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _stat('Played', p.gamesPlayed, MphColors.navy),
              _stat('Won', p.wins, MphColors.green),
              _stat('Lost', p.losses, MphColors.red),
              _stat('Drawn', p.draws, Colors.grey.shade700),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final b in p.badges)
                  Chip(
                    avatar: const Icon(Icons.military_tech,
                        size: 16, color: MphColors.red),
                    label: Text(b, style: const TextStyle(fontSize: 12)),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, int v, Color c) => Expanded(
        child: Column(
          children: [
            Text('$v',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.w900, color: c)),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      );
}

class _GameTile extends StatelessWidget {
  const _GameTile(this.g);
  final GameRecord g;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: mphCardDecoration(),
      child: ListTile(
        title: Text('${g.whiteName} vs ${g.blackName}',
            style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(
            '${g.outcome} · ${(g.moves.length + 1) ~/ 2} moves · ${_date(g.playedAt)}'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: MphColors.navy,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(g.result,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w800)),
        ),
      ),
    );
  }

  String _date(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')} '
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
}
