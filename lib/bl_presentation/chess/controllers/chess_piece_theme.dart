import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ChessPieceTheme { nkhonoMantsopa, classic }

final chessPieceThemeProvider = StateProvider<ChessPieceTheme>(
  (_) => ChessPieceTheme.nkhonoMantsopa,
);
