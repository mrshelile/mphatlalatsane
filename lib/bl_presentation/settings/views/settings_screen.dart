import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_piece_theme.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

import '../../app.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final pieceTheme = ref.watch(chessPieceThemeProvider);
    final locale = ref.watch(localeProvider);
    final palette = Theme.of(context).extension<MphPalette>()!;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(context.l10n.settings),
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
                        context.l10n.appearance,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<ThemeMode>(
                        segments: [
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text(context.l10n.light),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text(context.l10n.dark),
                          ),
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text(context.l10n.system),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.language,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<Locale>(
                        segments: [
                          ButtonSegment(
                            value: const Locale('en'),
                            label: Text(context.l10n.english),
                          ),
                          ButtonSegment(
                            value: const Locale('st'),
                            label: Text(context.l10n.sesotho),
                          ),
                        ],
                        selected: {locale},
                        onSelectionChanged: (selected) =>
                            ref.read(localeProvider.notifier).state =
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.chessPieces,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      SegmentedButton<ChessPieceTheme>(
                        segments: [
                          ButtonSegment(
                            value: ChessPieceTheme.nkhonoMantsopa,
                            label: Text(context.l10n.nkhonoMantsopa),
                          ),
                          ButtonSegment(
                            value: ChessPieceTheme.classic,
                            label: Text(context.l10n.traditional),
                          ),
                        ],
                        selected: {pieceTheme},
                        onSelectionChanged: (selected) =>
                            ref.read(chessPieceThemeProvider.notifier).state =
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
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.l10n.multiSensoryFeedback),
                    subtitle: Text(context.l10n.hapticsAndSounds),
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
