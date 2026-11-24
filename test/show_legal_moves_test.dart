import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_state.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/chess_board_view.dart';
import 'package:mphatlalatsane/bl_presentation/play/controllers/game_settings.dart';
import 'package:mphatlalatsane/bl_presentation/play/views/game_setup_sheet.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('game setup lets players turn legal move hints off', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final l10n = lookupAppLocalizations(const Locale('en'));

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('en'),
          theme: MphTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: GameSetupSheet()),
        ),
      ),
    );

    expect(container.read(gameSettingsProvider).showLegalMoves, isTrue);
    final showMoves = find.text(l10n.showLegalMoves);
    await tester.ensureVisible(showMoves);
    await tester.tap(showMoves);
    await tester.pump();

    expect(container.read(gameSettingsProvider).showLegalMoves, isFalse);
  });

  testWidgets('legal move hints follow the show-moves option', (tester) async {
    final position = Position.initial();
    final state = ChessState(
      position: position,
      whiteName: 'Player 1',
      blackName: 'Player 2',
      timeControlSeconds: 0,
      whiteSeconds: 0,
      blackSeconds: 0,
      selected: 52,
      legalMoves: position.legalMovesFrom(52),
    );

    Future<void> pumpBoard({required bool showLegalMoves}) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: MphTheme.light(),
            home: SizedBox(
              width: 320,
              height: 320,
              child: ChessBoardView(
                state: state,
                rotateBlackPieces: false,
                showLegalMoves: showLegalMoves,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      );
    }

    final moveHints = find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.decoration is BoxDecoration &&
          (widget.decoration! as BoxDecoration).shape == BoxShape.circle,
    );
    await pumpBoard(showLegalMoves: true);
    expect(moveHints, findsNWidgets(2));

    await pumpBoard(showLegalMoves: false);
    expect(moveHints, findsNothing);
  });
}
