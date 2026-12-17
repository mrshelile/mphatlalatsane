import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

import '../../common/routing/router.dart';
import '../controllers/game_settings.dart';
import 'game_setup_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(gameSettingsProvider);
    final palette = Theme.of(context).extension<MphPalette>()!;
    final l10n = context.l10n;
    final time = settings.timeMinutes == 0
        ? l10n.untimed
        : l10n.minutesShort(settings.timeMinutes);
    final summary =
        '$time  ·  ${l10n.secondsShort(settings.incrementSeconds)}  ·  '
        '${settings.rotateBlackPieces ? l10n.faceToFace : l10n.standard}';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 42,
              height: 38,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: palette.cream,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(
                'assets/images/logo_mark.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MPHATLALATSANE',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: .6,
                    ),
                  ),
                  Text(
                    l10n.appTagline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: l10n.profile,
            onPressed: () => context.push(AppRoutes.profile),
            icon: Icon(Icons.account_circle_outlined, color: palette.navy),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              palette.bg,
              palette.surfaceHigh.withValues(alpha: .30),
              palette.bg,
            ],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.welcome,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: palette.green,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.4,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.readyForGame,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: MphCard(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [palette.navy, palette.green],
                  ),
                  elevated: true,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56,
                        height: 3,
                        decoration: const BoxDecoration(
                          gradient: BlanketGradients.heritage,
                          borderRadius: BorderRadius.all(Radius.circular(99)),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: palette.cream.withValues(alpha: .12),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: palette.cream.withValues(alpha: .22),
                              ),
                            ),
                            child: Icon(
                              Icons.sports_esports_outlined,
                              color: palette.cream,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.playChess,
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        color: palette.cream,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.twoPlayersOneDevice,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary
                                            .withValues(alpha: .78),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.gameSetup,
                            onPressed: () => _openSetup(context),
                            icon: Icon(
                              Icons.tune_rounded,
                              color: palette.cream,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: palette.cream.withValues(alpha: .12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: palette.cream.withValues(alpha: .2),
                          ),
                        ),
                        child: Text(
                          summary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: palette.cream,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      BlanketButton(
                        label: l10n.startAGame,
                        icon: Icons.arrow_forward_rounded,
                        variant: BlanketButtonVariant.heritage,
                        expand: true,
                        onPressed: () => context.push(AppRoutes.chess),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 4),
              sliver: SliverToBoxAdapter(
                child: Text(
                  l10n.yourSpace,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              sliver: SliverGrid(
                delegate: SliverChildListDelegate([
                  _QuickTile(
                    icon: Icons.history_rounded,
                    label: l10n.history,
                    status: l10n.recentGames,
                    accent: palette.navy,
                    onTap: () => context.push(AppRoutes.history),
                  ),
                  _QuickTile(
                    icon: Icons.account_balance_wallet_outlined,
                    label: l10n.wallet,
                    status: l10n.walletDemoOnly,
                    accent: palette.ochre,
                    locked: true,
                    onTap: () => context.push(AppRoutes.wallet),
                  ),
                  _QuickTile(
                    icon: Icons.person_outline_rounded,
                    label: l10n.profile,
                    status: l10n.ratingAndBadges,
                    accent: palette.green,
                    onTap: () => context.push(AppRoutes.profile),
                  ),
                  _QuickTile(
                    icon: Icons.settings_outlined,
                    label: l10n.settings,
                    status: l10n.themeAndFeedback,
                    accent: palette.clay,
                    onTap: () => context.push(AppRoutes.settings),
                  ),
                ]),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: 156,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 10),
                child: Text(
                  l10n.moreGames,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 76,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _OnlineEntryTile(
                      icon: Icons.public_rounded,
                      title: l10n.onlineMatchmaking,
                      status: l10n.onlineLobbyEntryStatus,
                      onTap: () => context.push(AppRoutes.online),
                    ),
                    _ComingSoonTile(
                      icon: Icons.grid_on_rounded,
                      title: l10n.morabaraba,
                      morabaraba: true,
                    ),
                    _ComingSoonTile(
                      icon: Icons.emoji_events_outlined,
                      title: l10n.tournaments,
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  void _openSetup(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const GameSetupSheet(),
    );
  }
}

class _OnlineEntryTile extends StatelessWidget {
  // Unnamed Dart widget constructors must use their class names.
  // ignore: unnecessary_type_name_in_constructor
  const _OnlineEntryTile({
    required this.icon,
    required this.title,
    required this.status,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String status;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 260,
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: palette.outline),
          ),
          child: Row(
            children: [
              Icon(icon, color: palette.green, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      status,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
    required this.status,
    required this.accent,
    required this.onTap,
    this.locked = false,
  });

  final IconData icon;
  final String label;
  final String status;
  final Color accent;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface.withValues(alpha: 0),
    child: InkWell(
      onTap: locked ? null : onTap,
      borderRadius: BorderRadius.circular(16),
      child: MphCard(
        radius: 16,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).extension<MphPalette>()!.surface,
            Theme.of(context)
                .extension<MphPalette>()!
                .surfaceHigh
                .withValues(alpha: .60),
          ],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accent.withValues(alpha: .18),
                        accent.withValues(alpha: .06),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, size: 20, color: accent),
                ),
                const Spacer(),
                if (locked)
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 18,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              ],
            ),
            const Spacer(),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              status,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ComingSoonTile extends StatelessWidget {
  const _ComingSoonTile({
    required this.icon,
    required this.title,
    this.morabaraba = false,
  });

  final IconData icon;
  final String title;
  final bool morabaraba;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: palette.outline),
      ),
      child: Row(
        children: [
          if (morabaraba)
            BasothoGlyphMorabaraba(size: 28)
          else
            Icon(icon, color: palette.green, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Icon(
            Icons.lock_outline_rounded,
            size: 16,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
