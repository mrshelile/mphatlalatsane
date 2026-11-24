import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

import '../../common/routing/router.dart';
import '../controllers/game_settings.dart';

class GameSetupSheet extends ConsumerWidget {
  const GameSetupSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(gameSettingsProvider);
    final ctrl = ref.read(gameSettingsProvider.notifier);
    final palette = Theme.of(context).extension<MphPalette>()!;
    final l10n = context.l10n;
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
                l10n.gameSetup,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 16),
              Text(l10n.players, style: TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              TextFormField(
                initialValue: localizedPlayerName(context, settings.whiteName),
                decoration: InputDecoration(
                  labelText: l10n.player1White,
                  prefixIcon: Icon(Icons.circle_outlined),
                ),
                onChanged: ctrl.setWhiteName,
              ),
              const SizedBox(height: 12),
              TextFormField(
                initialValue: localizedPlayerName(context, settings.blackName),
                decoration: InputDecoration(
                  labelText: l10n.player2Black,
                  prefixIcon: Icon(Icons.circle),
                ),
                onChanged: ctrl.setBlackName,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.timeControl,
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (final time in [
                    (0, l10n.untimed),
                    (3, l10n.minutesShort(3)),
                    (10, l10n.minutesShort(10)),
                    (30, l10n.minutesShort(30)),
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
              Text(
                l10n.increment,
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
                          label: seconds == 0
                              ? l10n.none
                              : l10n.secondsShort(seconds),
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
                title: Text(l10n.faceToFaceMode),
                subtitle: Text(l10n.rotateBlackPiecesDescription),
                value: settings.rotateBlackPieces,
                onChanged: ctrl.setRotateBlack,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.showLegalMoves),
                subtitle: Text(l10n.showLegalMovesDescription),
                value: settings.showLegalMoves,
                onChanged: (value) => ctrl.setShowLegalMoves(value: value),
              ),
              const SizedBox(height: 12),
              BlanketButton(
                label: l10n.startGame,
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
