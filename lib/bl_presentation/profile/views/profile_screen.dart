import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/app.dart';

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
                child: CircularProgressIndicator(),
              ),
            ),
            error: (error, _) => Text('Could not load profile: $error'),
            data: _ProfileHeader.new,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('English'),
                selected: ref.watch(localeProvider) == const Locale('en'),
                onSelected: (_) => ref.read(localeProvider.notifier).state =
                    const Locale('en'),
              ),
              ChoiceChip(
                label: const Text('Sesotho'),
                selected: ref.watch(localeProvider) == const Locale('st'),
                onSelected: (_) => ref.read(localeProvider.notifier).state =
                    const Locale('st'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recent games (this device)',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => ref.read(gameRepositoryProvider).clear(),
                child: const Text('Clear'),
              ),
            ],
          ),
          games.when(
            loading: () => const SizedBox.shrink(),
            error: (error, _) => Text('Could not load games: $error'),
            data: (list) => list.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No games yet. Play one from the Play tab.'),
                  )
                : Column(children: [for (final game in list) _GameTile(game)]),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader(this.profile);
  final PlayerProfile profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: mphCardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 32,
                backgroundColor: MphColors.navy,
                child: ClipOval(
                  child: MokorotloHat(
                    size: 54,
                    primary: MphColors.cream,
                    accent: MphColors.ochre,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.displayName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text('@${profile.username} · ${profile.country}'),
                    Text(
                      profile.playerNumber,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    '${profile.rating}',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: MphColors.green,
                    ),
                  ),
                  const Text('Rating', style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _stat('Played', profile.gamesPlayed, MphColors.navy),
              _stat('Won', profile.wins, MphColors.green),
              _stat('Lost', profile.losses, MphColors.red),
              _stat('Drawn', profile.draws, Colors.grey.shade700),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final badge in profile.badges)
                Chip(
                  avatar: const Icon(
                    Icons.military_tech,
                    size: 16,
                    color: MphColors.red,
                  ),
                  label: Text(badge, style: const TextStyle(fontSize: 12)),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, int value, Color color) => Expanded(
    child: Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    ),
  );
}

class _GameTile extends StatelessWidget {
  const _GameTile(this.game);
  final GameRecord game;

  @override
  Widget build(BuildContext context) {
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${game.whiteName} vs ${game.blackName}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '${game.outcome} · '
                    '${(game.moves.length + 1) ~/ 2} moves · '
                    '${_date(game.playedAt)}',
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: MphColors.navy,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                game.result,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _date(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')} '
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';
}
