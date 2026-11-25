import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_state.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/chess_board_view.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/piece_glyph.dart';

void main() {
  testWidgets('default board rendering and tap mapping stay unchanged', (
    tester,
  ) async {
    final tappedSquares = <int>[];
    await _pumpBoard(tester, onTap: tappedSquares.add);

    expect(find.byType(PieceGlyph), findsNWidgets(32));
    final board = tester.getRect(find.byType(ChessBoardView));
    await tester.tapAt(board.topLeft + const Offset(20, 20));
    await tester.tapAt(board.bottomRight - const Offset(20, 20));

    expect(tappedSquares, [0, 63]);
  });

  testWidgets('flipped board taps map screen positions to reversed squares', (
    tester,
  ) async {
    final tappedSquares = <int>[];
    await _pumpBoard(tester, flipBoard: true, onTap: tappedSquares.add);

    final board = tester.getRect(find.byType(ChessBoardView));
    await tester.tapAt(board.topLeft + const Offset(20, 20));
    await tester.tapAt(board.topRight + const Offset(-20, 20));
    await tester.tapAt(board.bottomLeft + const Offset(20, -20));
    await tester.tapAt(board.bottomRight - const Offset(20, 20));

    expect(tappedSquares, [63, 56, 7, 0]);
  });

  testWidgets('inputEnabled false ignores square taps', (tester) async {
    final tappedSquares = <int>[];
    await _pumpBoard(tester, inputEnabled: false, onTap: tappedSquares.add);

    final board = tester.getRect(find.byType(ChessBoardView));
    await tester.tapAt(board.center);

    expect(tappedSquares, isEmpty);
  });
}

Future<void> _pumpBoard(
  WidgetTester tester, {
  required ValueChanged<int> onTap,
  bool? flipBoard,
  bool? inputEnabled,
}) async {
  final position = Position.initial();
  final state = ChessState(
    position: position,
    whiteName: 'Player 1',
    blackName: 'Player 2',
    timeControlSeconds: 0,
    whiteSeconds: 0,
    blackSeconds: 0,
    selected: null,
    legalMoves: const [],
  );
  final board = flipBoard != null
      ? ChessBoardView(
          state: state,
          rotateBlackPieces: false,
          onTap: onTap,
          flipBoard: flipBoard,
        )
      : inputEnabled != null
      ? ChessBoardView(
          state: state,
          rotateBlackPieces: false,
          onTap: onTap,
          inputEnabled: inputEnabled,
        )
      : ChessBoardView(state: state, rotateBlackPieces: false, onTap: onTap);

  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        theme: MphTheme.light(),
        home: Scaffold(
          body: Center(child: SizedBox(width: 320, height: 320, child: board)),
        ),
      ),
    ),
  );
}
