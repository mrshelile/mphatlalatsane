import 'move.dart';
import 'piece.dart';

enum GameOutcome {
  ongoing,
  checkmate,
  stalemate,
  insufficientMaterial,
  fiftyMove,
  repetition,
  drawAgreed,
  timeout,
  resignation;

  bool get isDraw =>
      this == stalemate ||
      this == insufficientMaterial ||
      this == fiftyMove ||
      this == repetition ||
      this == drawAgreed;
}

/// Immutable chess position. [apply] returns a new position.
class Position {
  Position({
    required this.board,
    required this.turn,
    this.whiteKingSide = true,
    this.whiteQueenSide = true,
    this.blackKingSide = true,
    this.blackQueenSide = true,
    this.enPassant,
    this.halfmove = 0,
    this.fullmove = 1,
  });

  factory Position.initial() => Position.fromFen(
      'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1');

  factory Position.fromFen(String fen) {
    final parts = fen.trim().split(RegExp(r'\s+'));
    final b = List<Piece?>.filled(64, null);
    var i = 0;
    for (final ch in parts[0].split('')) {
      if (ch == '/') continue;
      final n = int.tryParse(ch);
      if (n != null) {
        i += n;
        continue;
      }
      final color =
          ch == ch.toUpperCase() ? PieceColor.white : PieceColor.black;
      final type = switch (ch.toLowerCase()) {
        'k' => PieceType.king,
        'q' => PieceType.queen,
        'r' => PieceType.rook,
        'b' => PieceType.bishop,
        'n' => PieceType.knight,
        _ => PieceType.pawn,
      };
      b[i++] = Piece(type, color);
    }
    final castling = parts.length > 2 ? parts[2] : '-';
    int? ep;
    if (parts.length > 3 && parts[3] != '-') {
      ep = (8 - int.parse(parts[3][1])) * 8 + 'abcdefgh'.indexOf(parts[3][0]);
    }
    return Position(
      board: b,
      turn: parts[1] == 'w' ? PieceColor.white : PieceColor.black,
      whiteKingSide: castling.contains('K'),
      whiteQueenSide: castling.contains('Q'),
      blackKingSide: castling.contains('k'),
      blackQueenSide: castling.contains('q'),
      enPassant: ep,
      halfmove: parts.length > 4 ? int.parse(parts[4]) : 0,
      fullmove: parts.length > 5 ? int.parse(parts[5]) : 1,
    );
  }

  final List<Piece?> board;
  final PieceColor turn;
  final bool whiteKingSide;
  final bool whiteQueenSide;
  final bool blackKingSide;
  final bool blackQueenSide;
  final int? enPassant;
  final int halfmove;
  final int fullmove;

  static const _knight = [
    [-2, -1],
    [-2, 1],
    [-1, -2],
    [-1, 2],
    [1, -2],
    [1, 2],
    [2, -1],
    [2, 1]
  ];
  static const _king = [
    [-1, -1],
    [-1, 0],
    [-1, 1],
    [0, -1],
    [0, 1],
    [1, -1],
    [1, 0],
    [1, 1]
  ];
  static const _diag = [
    [-1, -1],
    [-1, 1],
    [1, -1],
    [1, 1]
  ];
  static const _orth = [
    [-1, 0],
    [1, 0],
    [0, -1],
    [0, 1]
  ];

  static bool _on(int r, int c) => r >= 0 && r < 8 && c >= 0 && c < 8;

  // ---------------------------------------------------------------- attacks

  bool isAttacked(int sq, PieceColor by) {
    final r = sq ~/ 8, c = sq % 8;

    final pr = by == PieceColor.white ? r + 1 : r - 1;
    for (final dc in const [-1, 1]) {
      final pc = c + dc;
      if (_on(pr, pc)) {
        final p = board[pr * 8 + pc];
        if (p != null && p.color == by && p.type == PieceType.pawn) {
          return true;
        }
      }
    }
    for (final d in _knight) {
      final rr = r + d[0], cc = c + d[1];
      if (_on(rr, cc)) {
        final p = board[rr * 8 + cc];
        if (p != null && p.color == by && p.type == PieceType.knight) {
          return true;
        }
      }
    }
    for (final d in _king) {
      final rr = r + d[0], cc = c + d[1];
      if (_on(rr, cc)) {
        final p = board[rr * 8 + cc];
        if (p != null && p.color == by && p.type == PieceType.king) {
          return true;
        }
      }
    }
    bool slide(List<List<int>> dirs, PieceType a, PieceType b) {
      for (final d in dirs) {
        var rr = r + d[0], cc = c + d[1];
        while (_on(rr, cc)) {
          final p = board[rr * 8 + cc];
          if (p != null) {
            if (p.color == by && (p.type == a || p.type == b)) return true;
            break;
          }
          rr += d[0];
          cc += d[1];
        }
      }
      return false;
    }

    return slide(_diag, PieceType.bishop, PieceType.queen) ||
        slide(_orth, PieceType.rook, PieceType.queen);
  }

  int kingSquare(PieceColor color) {
    for (var i = 0; i < 64; i++) {
      final p = board[i];
      if (p != null && p.type == PieceType.king && p.color == color) return i;
    }
    return -1;
  }

  bool inCheck(PieceColor color) {
    final k = kingSquare(color);
    return k >= 0 && isAttacked(k, color.opposite);
  }

  // ------------------------------------------------------------- generation

  List<Move> _pseudo(int sq) {
    final p = board[sq]!;
    final r = sq ~/ 8, c = sq % 8;
    final out = <Move>[];
    final opp = p.color.opposite;

    switch (p.type) {
      case PieceType.pawn:
        final dir = p.color == PieceColor.white ? -1 : 1;
        final start = p.color == PieceColor.white ? 6 : 1;
        final last = p.color == PieceColor.white ? 0 : 7;
        void addPawn(int to, {bool ep = false}) {
          if (to ~/ 8 == last) {
            for (final t in const [
              PieceType.queen,
              PieceType.rook,
              PieceType.bishop,
              PieceType.knight
            ]) {
              out.add(Move(from: sq, to: to, promotion: t));
            }
          } else {
            out.add(Move(from: sq, to: to, isEnPassant: ep));
          }
        }

        final fr = r + dir;
        if (_on(fr, c) && board[fr * 8 + c] == null) {
          addPawn(fr * 8 + c);
          if (r == start && board[(r + 2 * dir) * 8 + c] == null) {
            out.add(Move(from: sq, to: (r + 2 * dir) * 8 + c));
          }
        }
        for (final dc in const [-1, 1]) {
          final cc = c + dc;
          if (!_on(fr, cc)) continue;
          final to = fr * 8 + cc;
          final target = board[to];
          if (target != null && target.color == opp) {
            addPawn(to);
          } else if (target == null && to == enPassant) {
            addPawn(to, ep: true);
          }
        }
      case PieceType.knight:
        for (final d in _knight) {
          final rr = r + d[0], cc = c + d[1];
          if (!_on(rr, cc)) continue;
          final t = board[rr * 8 + cc];
          if (t == null || t.color == opp) {
            out.add(Move(from: sq, to: rr * 8 + cc));
          }
        }
      case PieceType.king:
        for (final d in _king) {
          final rr = r + d[0], cc = c + d[1];
          if (!_on(rr, cc)) continue;
          final t = board[rr * 8 + cc];
          if (t == null || t.color == opp) {
            out.add(Move(from: sq, to: rr * 8 + cc));
          }
        }
        final white = p.color == PieceColor.white;
        final home = white ? 60 : 4;
        if (sq == home && !isAttacked(sq, opp)) {
          final ownRook = Piece(PieceType.rook, p.color);
          final ks = white ? whiteKingSide : blackKingSide;
          final qs = white ? whiteQueenSide : blackQueenSide;
          if (ks &&
              board[home + 3] == ownRook &&
              board[home + 1] == null &&
              board[home + 2] == null &&
              !isAttacked(home + 1, opp) &&
              !isAttacked(home + 2, opp)) {
            out.add(Move(from: sq, to: home + 2, isCastle: true));
          }
          if (qs &&
              board[home - 4] == ownRook &&
              board[home - 1] == null &&
              board[home - 2] == null &&
              board[home - 3] == null &&
              !isAttacked(home - 1, opp) &&
              !isAttacked(home - 2, opp)) {
            out.add(Move(from: sq, to: home - 2, isCastle: true));
          }
        }
      case PieceType.bishop || PieceType.rook || PieceType.queen:
        final dirs = [
          if (p.type != PieceType.rook) ..._diag,
          if (p.type != PieceType.bishop) ..._orth,
        ];
        for (final d in dirs) {
          var rr = r + d[0], cc = c + d[1];
          while (_on(rr, cc)) {
            final t = board[rr * 8 + cc];
            if (t == null) {
              out.add(Move(from: sq, to: rr * 8 + cc));
            } else {
              if (t.color == opp) out.add(Move(from: sq, to: rr * 8 + cc));
              break;
            }
            rr += d[0];
            cc += d[1];
          }
        }
    }
    return out;
  }

  /// Legal moves for the piece on [sq] (empty if it is not that side's turn).
  List<Move> legalMovesFrom(int sq) {
    final p = board[sq];
    if (p == null || p.color != turn) return const [];
    return _pseudo(sq).where((m) => !apply(m).inCheck(turn)).toList();
  }

  List<Move> allLegalMoves() => [
        for (var i = 0; i < 64; i++)
          if (board[i]?.color == turn) ...legalMovesFrom(i),
      ];

  bool get hasLegalMove {
    for (var i = 0; i < 64; i++) {
      if (board[i]?.color == turn && legalMovesFrom(i).isNotEmpty) return true;
    }
    return false;
  }

  // ------------------------------------------------------------------ apply

  Position apply(Move m) {
    final b = List<Piece?>.of(board);
    final p = b[m.from]!;
    final captured = b[m.to];

    b[m.from] = null;
    if (m.isEnPassant) b[(m.from ~/ 8) * 8 + m.to % 8] = null;
    b[m.to] = m.promotion != null ? Piece(m.promotion!, p.color) : p;
    if (m.isCastle) {
      if (m.to > m.from) {
        b[m.from + 1] = b[m.from + 3];
        b[m.from + 3] = null;
      } else {
        b[m.from - 1] = b[m.from - 4];
        b[m.from - 4] = null;
      }
    }

    var wk = whiteKingSide, wq = whiteQueenSide;
    var bk = blackKingSide, bq = blackQueenSide;
    if (p.type == PieceType.king) {
      if (p.color == PieceColor.white) {
        wk = wq = false;
      } else {
        bk = bq = false;
      }
    }
    void touch(int s) {
      if (s == 63) wk = false;
      if (s == 56) wq = false;
      if (s == 7) bk = false;
      if (s == 0) bq = false;
    }

    touch(m.from);
    touch(m.to);

    int? ep;
    if (p.type == PieceType.pawn && (m.to - m.from).abs() == 16) {
      ep = (m.from + m.to) ~/ 2;
    }
    final reset = p.type == PieceType.pawn || captured != null || m.isEnPassant;

    return Position(
      board: b,
      turn: turn.opposite,
      whiteKingSide: wk,
      whiteQueenSide: wq,
      blackKingSide: bk,
      blackQueenSide: bq,
      enPassant: ep,
      halfmove: reset ? 0 : halfmove + 1,
      fullmove: turn == PieceColor.black ? fullmove + 1 : fullmove,
    );
  }

  // ----------------------------------------------------------------- status

  bool get insufficientMaterial {
    final minors = <(Piece, int)>[];
    for (var i = 0; i < 64; i++) {
      final p = board[i];
      if (p == null || p.type == PieceType.king) continue;
      if (p.type == PieceType.pawn ||
          p.type == PieceType.rook ||
          p.type == PieceType.queen) {
        return false;
      }

      minors.add((p, i));
    }
    if (minors.length <= 1) return true;
    // Only bishops, all on the same square colour.
    if (minors.every((e) => e.$1.type == PieceType.bishop)) {
      final first = ((minors.first.$2 ~/ 8) + (minors.first.$2 % 8)) % 2;
      return minors.every((e) => ((e.$2 ~/ 8) + (e.$2 % 8)) % 2 == first);
    }
    return false;
  }

  bool hasMatingMaterial(PieceColor color) {
    var hasKing = false;
    var minorPieces = 0;
    for (final p in board) {
      if (p == null || p.color != color) continue;
      if (p.type == PieceType.king) {
        hasKing = true;
      } else if (p.type == PieceType.queen ||
          p.type == PieceType.rook ||
          p.type == PieceType.pawn) {
        return true;
      } else {
        minorPieces++;
      }
    }
    return hasKing && minorPieces >= 2;
  }

  /// Outcome after the last move (repetition is tracked by the caller).
  GameOutcome evaluate() {
    if (!hasLegalMove) {
      return inCheck(turn) ? GameOutcome.checkmate : GameOutcome.stalemate;
    }
    if (insufficientMaterial) return GameOutcome.insufficientMaterial;
    if (halfmove >= 150) return GameOutcome.fiftyMove;
    return GameOutcome.ongoing;
  }

  /// Key used for threefold-repetition detection.
  String get key {
    final sb = StringBuffer();
    for (final p in board) {
      if (p == null) {
        sb.write('.');
      } else {
        final ch = switch (p.type) {
          PieceType.king => 'k',
          PieceType.queen => 'q',
          PieceType.rook => 'r',
          PieceType.bishop => 'b',
          PieceType.knight => 'n',
          PieceType.pawn => 'p',
        };
        sb.write(p.color == PieceColor.white ? ch.toUpperCase() : ch);
      }
    }
    sb
      ..write(turn.name[0])
      ..write(whiteKingSide ? 'K' : '')
      ..write(whiteQueenSide ? 'Q' : '')
      ..write(blackKingSide ? 'k' : '')
      ..write(blackQueenSide ? 'q' : '')
      ..write(_legalEnPassantKey);
    return sb.toString();
  }

  String get _legalEnPassantKey {
    final ep = enPassant;
    if (ep == null) return '';
    if (allLegalMoves().any((m) => m.isEnPassant && m.to == ep))
      return ep.toString();
    return '';
  }

  // -------------------------------------------------------------------- SAN

  String toSan(Move m) {
    final p = board[m.from]!;
    final after = apply(m);
    String s;
    if (m.isCastle) {
      s = m.to > m.from ? 'O-O' : 'O-O-O';
    } else {
      final capture = board[m.to] != null || m.isEnPassant;
      final file = 'abcdefgh'[m.from % 8];
      if (p.type == PieceType.pawn) {
        s = capture ? '${file}x' : '';
        s += squareName(m.to);
        if (m.promotion != null) s += '=${Piece(m.promotion!, p.color).letter}';
      } else {
        var dis = '';
        final others = allLegalMoves().where((o) =>
            o.to == m.to && o.from != m.from && board[o.from]!.type == p.type);
        if (others.isNotEmpty) {
          final sameFile = others.any((o) => o.from % 8 == m.from % 8);
          final sameRank = others.any((o) => o.from ~/ 8 == m.from ~/ 8);
          final rank = '${8 - m.from ~/ 8}';
          dis = !sameFile ? file : (!sameRank ? rank : '$file$rank');
        }
        s = '${p.letter}$dis${capture ? 'x' : ''}${squareName(m.to)}';
      }
    }
    if (after.inCheck(after.turn)) s += after.hasLegalMove ? '+' : '#';
    return s;
  }
}
