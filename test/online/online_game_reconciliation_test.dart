import 'package:data_layer/data_layer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/online_game_reconciliation.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/supabase_online_game_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('shouldApplyGameUpdate', () {
    test('applies a higher ply', () {
      expect(
        shouldApplyGameUpdate(
          _game(ply: 2, status: OnlineGameStatus.active),
          _game(ply: 3, status: OnlineGameStatus.active),
        ),
        isTrue,
      );
    });

    test('ignores a lower ply', () {
      expect(
        shouldApplyGameUpdate(
          _game(ply: 3, status: OnlineGameStatus.active),
          _game(ply: 2, status: OnlineGameStatus.active),
        ),
        isFalse,
      );
    });

    test('applies same-ply status transitions moving forward', () {
      expect(
        shouldApplyGameUpdate(_game(), _game(status: OnlineGameStatus.active)),
        isTrue,
      );
      expect(
        shouldApplyGameUpdate(
          _game(status: OnlineGameStatus.active),
          _game(status: OnlineGameStatus.finished),
        ),
        isTrue,
      );
      expect(
        shouldApplyGameUpdate(_game(), _game(status: OnlineGameStatus.aborted)),
        isTrue,
      );
    });

    test('ignores duplicates and prevents terminal games reverting', () {
      expect(
        shouldApplyGameUpdate(
          _game(status: OnlineGameStatus.active),
          _game(status: OnlineGameStatus.active),
        ),
        isFalse,
      );
      expect(
        shouldApplyGameUpdate(
          _game(status: OnlineGameStatus.finished),
          _game(ply: 1, status: OnlineGameStatus.active),
        ),
        isFalse,
      );
      expect(
        shouldApplyGameUpdate(
          _game(status: OnlineGameStatus.aborted),
          _game(status: OnlineGameStatus.finished),
        ),
        isFalse,
      );
    });
  });

  group('mergeMoves', () {
    test('deduplicates by ply, uses incoming moves, and sorts', () {
      final result = mergeMoves(
        [_move(2, 'old'), _move(1, 'first')],
        [_move(2, 'updated'), _move(3, 'third')],
      );

      expect(result.moves.map((move) => move.ply), [1, 2, 3]);
      expect(result.moves[1].uci, 'updated');
      expect(result.shouldRefetchAll, isFalse);
    });

    test('signals a refetch when a ply is missing', () {
      final result = mergeMoves([_move(1, 'first')], [_move(3, 'third')]);

      expect(result.moves.map((move) => move.ply), [1, 3]);
      expect(result.shouldRefetchAll, isTrue);
    });
  });

  test('computes server offset from the request midpoint', () {
    final requestStartedAt = DateTime.utc(2026, 11, 25, 12);
    final responseReceivedAt = requestStartedAt.add(const Duration(seconds: 2));
    final serverTime = requestStartedAt.add(const Duration(seconds: 5));

    expect(
      serverTimeOffsetForRoundTrip(
        requestStartedAt: requestStartedAt,
        responseReceivedAt: responseReceivedAt,
        serverTime: serverTime,
      ),
      const Duration(seconds: 4),
    );
  });

  test('maps all realtime connection statuses', () {
    expect(
      onlineGameConnectionStatusFor(RealtimeSubscribeStatus.subscribed),
      OnlineGameConnectionStatus.subscribed,
    );
    expect(
      onlineGameConnectionStatusFor(RealtimeSubscribeStatus.channelError),
      OnlineGameConnectionStatus.channelError,
    );
    expect(
      onlineGameConnectionStatusFor(RealtimeSubscribeStatus.closed),
      OnlineGameConnectionStatus.closed,
    );
    expect(
      onlineGameConnectionStatusFor(RealtimeSubscribeStatus.timedOut),
      OnlineGameConnectionStatus.timedOut,
    );
  });
}

OnlineGame _game({
  int ply = 0,
  OnlineGameStatus status = OnlineGameStatus.waiting,
}) => OnlineGame(
  id: 'game-1',
  gameType: 'chess',
  status: status,
  whiteId: 'white-player',
  blackId: 'black-player',
  baseSeconds: 300,
  incrementSeconds: 0,
  fen: 'start-fen',
  turn: OnlineGameTurn.white,
  ply: ply,
  createdAt: DateTime.utc(2026),
);

OnlineGameMove _move(int ply, String uci) => OnlineGameMove(
  gameId: 'game-1',
  ply: ply,
  uci: uci,
  san: uci,
  fenAfter: 'fen-$ply',
  whiteMs: 300000,
  blackMs: 300000,
);
