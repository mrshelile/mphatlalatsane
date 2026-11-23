import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../common/routing/router.dart';
import '../controllers/game_settings.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _times = [
    (0, 'Untimed'),
    (3, '3 min'),
    (10, '10 min'),
    (30, '30 min'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(gameSettingsProvider);
    final ctrl = ref.read(gameSettingsProvider.notifier);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const BlanketBanner(height: 96),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                const MokorotloHat(size: 56),
                const SizedBox(width: 12),
                Expanded(
                  child: Image.asset(
                    'assets/images/logo_full.png',
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Material(
            color: MphColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFDDE5F0)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.extension, color: MphColors.navy),
                      const SizedBox(width: 8),
                      Text(
                        'Chess · Two players, one phone',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: settings.whiteName,
                    decoration: const InputDecoration(
                      labelText: 'Player 1 (White)',
                      prefixIcon: Icon(Icons.circle_outlined),
                    ),
                    onChanged: ctrl.setWhiteName,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: settings.blackName,
                    decoration: const InputDecoration(
                      labelText: 'Player 2 (Black)',
                      prefixIcon: Icon(Icons.circle),
                    ),
                    onChanged: ctrl.setBlackName,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Time control',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final time in _times)
                        ChoiceChip(
                          label: Text(time.$2),
                          selected: settings.timeMinutes == time.$1,
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: settings.timeMinutes == time.$1
                                ? Colors.white
                                : MphColors.ink,
                          ),
                          onSelected: (_) => ctrl.setTime(time.$1),
                        ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: MphColors.green,
                    title: const Text('Face-to-face mode'),
                    subtitle: const Text(
                      "Rotate Black's pieces for the opponent",
                    ),
                    value: settings.rotateBlackPieces,
                    onChanged: ctrl.setRotateBlack,
                  ),
                  const Text(
                    'Increment',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final seconds in [0, 2, 5])
                        ChoiceChip(
                          label: Text(seconds == 0 ? 'None' : '+$seconds s'),
                          selected: settings.incrementSeconds == seconds,
                          onSelected: (_) => ctrl.setIncrement(seconds),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () => context.push(AppRoutes.chess),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start game'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Coming soon',
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const _SoonTile(
            Icons.public,
            'Online matchmaking',
            'Rated games vs players',
          ),
          const _SoonTile(Icons.grid_on, 'Morabaraba', 'Basotho heritage game'),
          const _SoonTile(
            Icons.emoji_events_outlined,
            'Tournaments',
            'Daily & community competitions',
          ),
        ],
      ),
    );
  }
}

class _SoonTile extends StatelessWidget {
  const _SoonTile(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;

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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(subtitle),
                ],
              ),
            ),
            const Icon(Icons.lock_outline, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
