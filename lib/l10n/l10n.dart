import 'package:flutter/widgets.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

export 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

String localizedPlayerName(BuildContext context, String name) => switch (name) {
  'Player 1' => context.l10n.playerOne,
  'Player 2' => context.l10n.playerTwo,
  _ => name,
};

String localizedGameOutcome(BuildContext context, String outcome) {
  final l10n = context.l10n;
  return switch (outcome) {
    'checkmate' => l10n.outcomeCheckmate,
    'timeout' => l10n.outcomeTimeout,
    'resignation' => l10n.outcomeResignation,
    'stalemate' => l10n.outcomeStalemate,
    'insufficientMaterial' => l10n.outcomeInsufficientMaterial,
    'fiftyMove' => l10n.outcomeFiftyMove,
    'repetition' => l10n.outcomeRepetition,
    'drawAgreed' => l10n.outcomeDrawAgreed,
    _ => outcome,
  };
}
