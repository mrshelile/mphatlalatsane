import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: const Text('Settings'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BlanketStrip(height: 6),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                MphCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Appearance',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text('Light'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text('Dark'),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text('System'),
                          ),
                        ],
                        selected: {mode},
                        onSelectionChanged: (selected) =>
                            ref.read(themeModeProvider.notifier).state =
                                selected.first,
                        style: ButtonStyle(
                          side: WidgetStatePropertyAll(
                            BorderSide(color: palette.outline),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                MphCard(
                  padding: const EdgeInsets.all(16),
                  child: const SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('Multi-sensory feedback'),
                    subtitle: Text('Haptics and short system sounds'),
                    value: false,
                    onChanged: null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
