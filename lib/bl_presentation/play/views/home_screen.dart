import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../common/routing/router.dart';
import '../controllers/game_settings.dart';
import 'game_setup_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(gameSettingsProvider);
    final palette = Theme.of(context).extension<MphPalette>()!;
    final time = settings.timeMinutes == 0
        ? 'Untimed'
        : '${settings.timeMinutes} min';
    final summary =
        '$time, +${settings.incrementSeconds} s, face-to-face ${settings.rotateBlackPieces ? 'on' : 'off'}';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo_mark.png',
              width: 34,
              height: 34,
              errorBuilder: (_, _, _) => MokorotloHat(
                size: 34,
                primary: palette.cream,
                accent: palette.ochre,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'MPHATLALATSANE',
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(letterSpacing: 1, fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => context.push(AppRoutes.profile),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: palette.surfaceHigh,
                child: Icon(Icons.person_rounded, color: palette.ochre),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const BlanketStrip(height: 6),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _HeroBanner(
                    settings: settings,
                    summary: summary,
                    onSetup: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const GameSetupSheet(),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  sliver: SliverGrid(
                    delegate: SliverChildListDelegate([
                      _QuickTile(
                        icon: Icons.history_rounded,
                        label: 'History',
                        status: 'Recent games',
                        gradient: BlanketGradients.night,
                        onTap: () => context.push(AppRoutes.history),
                      ),
                      _QuickTile(
                        icon: Icons.account_balance_wallet_rounded,
                        label: 'Wallet',
                        status: 'Balance & cards',
                        gradient: BlanketGradients.heritage,
                        onTap: () => context.push(AppRoutes.wallet),
                      ),
                      _QuickTile(
                        icon: Icons.person_rounded,
                        label: 'Profile',
                        status: 'Rating & badges',
                        gradient: BlanketGradients.primary,
                        onTap: () => context.push(AppRoutes.profile),
                      ),
                      _QuickTile(
                        icon: Icons.settings_rounded,
                        label: 'Settings',
                        status: 'Theme & feedback',
                        gradient: BlanketGradients.night,
                        onTap: () => context.push(AppRoutes.settings),
                      ),
                    ]),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent: 150,
                        ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      'Coming soon',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 112,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: const [
                        _ComingSoonTile(
                          icon: Icons.public_rounded,
                          title: 'Online matchmaking',
                        ),
                        _ComingSoonTile(
                          icon: Icons.grid_on_rounded,
                          title: 'Morabaraba',
                          morabaraba: true,
                        ),
                        _ComingSoonTile(
                          icon: Icons.emoji_events_rounded,
                          title: 'Tournaments',
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.settings,
    required this.summary,
    required this.onSetup,
  });

  final dynamic settings;
  final String summary;
  final VoidCallback onSetup;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Column(
      children: [
        SizedBox(
          height: 112,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              const Positioned.fill(child: BlanketBanner(height: 112)),
              Positioned(
                bottom: -32,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: palette.cream,
                      border: Border.all(color: palette.cream, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x330B1A33),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: MokorotloHat(
                      size: 56,
                      primary: palette.navy,
                      accent: palette.ochre,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 44),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: MphCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.sports_esports_rounded, color: palette.ochre),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Play chess',
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Game setup',
                      onPressed: onSetup,
                      icon: const Icon(Icons.tune_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  summary,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface
                        .withValues(alpha: .72),
                  ),
                ),
                const SizedBox(height: 12),
                BlanketButton(
                  label: 'Start a game',
                  icon: Icons.play_arrow_rounded,
                  expand: true,
                  onPressed: () => context.push(AppRoutes.chess),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
    required this.status,
    required this.gradient,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String status;
  final Gradient gradient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<MphPalette>()!;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: MphCard(
        radius: 20,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: gradient == BlanketGradients.heritage
                    ? const Color(0xFF0B1A33)
                    : const Color(0xFFFFFFFF),
              ),
            ),
            const Spacer(),
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 2),
            Text(
              status,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: palette.ochre),
            ),
          ],
        ),
      ),
    );
  }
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
    return Opacity(
      opacity: .6,
      child: Container(
        width: 210,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: palette.outline),
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: BlanketGradients.night,
                borderRadius: BorderRadius.circular(14),
              ),
              child: morabaraba
                  ? BasothoGlyphMorabaraba(size: 48)
                  : Icon(icon, color: palette.cream),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            const Icon(Icons.lock_outline_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}
