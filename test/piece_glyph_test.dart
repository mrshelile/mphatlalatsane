import 'package:chess_engine/chess_engine.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/partials/piece_glyph.dart';

void main() {
  testWidgets('all chess pieces paint without opaque image tiles', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: MphTheme.light(),
        home: Scaffold(
          body: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final type in PieceType.values)
                PieceGlyph(Piece(type, PieceColor.white), size: 40),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(CustomPaint), findsNWidgets(PieceType.values.length));
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
