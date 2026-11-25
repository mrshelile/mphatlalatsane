import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_providers.dart';
import 'package:mphatlalatsane/bl_presentation/profile/views/profile_country_options.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(myProfileProvider);
    final games = ref.watch(recentGamesProvider);
    final user = ref.watch(currentUserProvider);
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(context.l10n.profile),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const BlanketStrip(height: 6),
          const SizedBox(height: 12),
          MphCard(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: user == null
                ? ListTile(
                    leading: const Icon(Icons.login_rounded),
                    title: Text(context.l10n.authSignInTitle),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => context.push(AppRoutes.authLogin),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.account_circle_outlined),
                        title: Text(context.l10n.authAccountTitle),
                      ),
                      TextButton.icon(
                        onPressed: () => context.push(AppRoutes.profileEdit),
                        icon: const Icon(Icons.edit_outlined),
                        label: Text(context.l10n.profileEditAction),
                      ),
                      BlanketButton(
                        label: context.l10n.authSignOutAction,
                        icon: Icons.logout_rounded,
                        expand: true,
                        loading: authState.isLoading,
                        onPressed: authState.isLoading
                            ? null
                            : () async {
                                try {
                                  await ref
                                      .read(authControllerProvider.notifier)
                                      .signOut();
                                } on AuthFailure catch (error) {
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(error.message)),
                                    );
                                  }
                                }
                              },
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 12),
          profile.when(
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: CircularProgressIndicator(),
              ),
            ),
            error: (_, _) => MphCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    context.l10n.profileLoadFailed,
                    textAlign: TextAlign.center,
                  ),
                  TextButton.icon(
                    onPressed: () {
                      final userId = ref.read(currentUserProvider)?.id;
                      if (userId != null) {
                        ref.invalidate(profileForUserProvider(userId));
                      }
                      ref.invalidate(myProfileProvider);
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(context.l10n.profileRetryAction),
                  ),
                ],
              ),
            ),
            data: (profile) => Column(
              children: [
                if (user != null && !profile.onboarded) ...[
                  MphCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          context.l10n.profileChooseUsernameTitle,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        Text(context.l10n.profileChooseUsernameMessage),
                        const SizedBox(height: 12),
                        BlanketButton(
                          label: context.l10n.profileEditAction,
                          icon: Icons.edit_outlined,
                          expand: true,
                          onPressed: () => context.push(AppRoutes.profileEdit),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                _ProfileHeader(profile),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.recentGamesThisDevice,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              TextButton(
                onPressed: () => ref.read(gameRepositoryProvider).clear(),
                child: Text(context.l10n.clear),
              ),
            ],
          ),
          games.when(
            loading: () => const SizedBox.shrink(),
            error: (error, _) => Text(context.l10n.couldNotLoadGames('$error')),
            data: (list) => list.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(context.l10n.noGamesInProfile),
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
    final palette = Theme.of(context).extension<MphPalette>()!;
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final countryName =
        countryNameForCode(profile.countryCode) ?? profile.country;
    return MphCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: palette.navy,
                child: ClipOval(
                  child: MokorotloHat(
                    size: 54,
                    primary: palette.cream,
                    accent: palette.ochre,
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
                    Text(
                      countryName.isEmpty
                          ? '@${profile.username}'
                          : '@${profile.username} · $countryName',
                    ),
                    if (profile.hasPlayerStats &&
                        profile.playerNumber.isNotEmpty)
                      Text(
                        profile.playerNumber,
                        style: TextStyle(
                          color: scheme.onSurface.withValues(alpha: .72),
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
              if (profile.hasPlayerStats)
                Column(
                  children: [
                    Text(
                      '${profile.rating}',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: palette.green,
                      ),
                    ),
                    Text(l10n.rating, style: const TextStyle(fontSize: 12)),
                  ],
                ),
            ],
          ),
          if (profile.hasPlayerStats) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                _stat(l10n.gamesPlayed, profile.gamesPlayed, palette.navy),
                _stat(l10n.wins, profile.wins, palette.green),
                _stat(l10n.losses, profile.losses, palette.red),
                _stat(
                  l10n.draws,
                  profile.draws,
                  scheme.onSurface.withValues(alpha: .72),
                ),
              ],
            ),
            if (profile.badges.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final badge in profile.badges)
                    Chip(
                      avatar: Icon(
                        Icons.military_tech,
                        size: 16,
                        color: palette.red,
                      ),
                      label: Text(switch (badge) {
                        'Early Adopter' => l10n.badgeEarlyAdopter,
                        'First Win' => l10n.badgeFirstWin,
                        '10-Game Streak' => l10n.badgeGameStreak,
                        _ => badge,
                      }, style: const TextStyle(fontSize: 12)),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ],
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
    final palette = Theme.of(context).extension<MphPalette>()!;
    final outcome = localizedGameOutcome(context, game.outcome);
    final moveCount = context.l10n.movesCount((game.moves.length + 1) ~/ 2);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: MphCard(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${localizedPlayerName(context, game.whiteName)} '
                    '${context.l10n.versus} '
                    '${localizedPlayerName(context, game.blackName)}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text('$outcome · $moveCount · ${_date(game.playedAt)}'),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: palette.navy,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                game.result,
                style: TextStyle(
                  color: palette.cream,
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
