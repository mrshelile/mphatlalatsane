import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/chess/controllers/chess_piece_theme.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/piece_glyph.dart';

void main() {
  testWidgets('all chess pieces paint without opaque image tiles', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: MphTheme.light(),
          home: const Scaffold(body: _PieceRow()),
        ),
      ),
    );

    expect(
      find.byType(PieceGlyph),
      findsNWidgets(PieceType.values.length * PieceColor.values.length),
    );
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('classic chess piece theme uses the traditional piece assets', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          chessPieceThemeProvider.overrideWith(
            (ref) => ChessPieceTheme.classic,
          ),
        ],
        child: MaterialApp(
          theme: MphTheme.light(),
          home: const Scaffold(body: _PieceRow()),
        ),
      ),
    );

    expect(
      find.byType(Image),
      findsNWidgets(PieceType.values.length * PieceColor.values.length),
    );
    expect(tester.takeException(), isNull);
  });
}

class _PieceRow extends StatelessWidget {
  const _PieceRow();

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (final color in PieceColor.values)
        for (final type in PieceType.values)
          PieceGlyph(Piece(type, color), size: 40),
    ],
  );
}
