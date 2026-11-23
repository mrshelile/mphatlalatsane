import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../common/routing/router.dart';
import '../controllers/game_settings.dart';

class GameSetupSheet extends ConsumerWidget {
  const GameSetupSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(gameSettingsProvider);
    final ctrl = ref.read(gameSettingsProvider.notifier);
    final palette = Theme.of(context).extension<MphPalette>()!;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 8,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: palette.outline,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Game setup',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 16),
              const Text(
                'Players',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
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
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (final time in const [
                    (0, 'Untimed'),
                    (3, '3 min'),
                    (10, '10 min'),
                    (30, '30 min'),
                  ])
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: BlanketChoiceChip(
                          label: time.$2,
                          selected: settings.timeMinutes == time.$1,
                          onSelected: (_) => ctrl.setTime(time.$1),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Increment',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (final seconds in const [0, 2, 5])
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: BlanketChoiceChip(
                          label: seconds == 0 ? 'None' : '+$seconds s',
                          selected: settings.incrementSeconds == seconds,
                          onSelected: (_) => ctrl.setIncrement(seconds),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Face-to-face mode'),
                subtitle: const Text("Rotate Black's pieces for the opponent"),
                value: settings.rotateBlackPieces,
                onChanged: ctrl.setRotateBlack,
              ),
              const SizedBox(height: 12),
              BlanketButton(
                label: 'Start game',
                icon: Icons.play_arrow_rounded,
                expand: true,
                onPressed: () {
                  context.pop();
                  context.push(AppRoutes.chess);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
