import 'package:data_layer/data_layer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/supabase_online_game_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('maps all creator color selections to RPC values', () {
    expect(onlineGameColorRpcValue(OnlineGameColor.white), 'white');
    expect(onlineGameColorRpcValue(OnlineGameColor.black), 'black');
    expect(onlineGameColorRpcValue(OnlineGameColor.random), 'random');
  });

  test('maps lobby RPC failures to user-safe messages', () {
    final cases = {
      ('22023', 'Invalid time control'): 'Invalid time control.',
      ('23514', 'Check constraint failed'): 'Invalid time control.',
      ('P0001', 'Profile is missing'):
          'Please complete your profile before playing online.',
      ('23503', 'Foreign key constraint failed'):
          'Please complete your profile before playing online.',
      ('P0001', 'You already have a waiting game.'):
          'You already have a waiting game.',
      ('28000', 'Authentication required'): 'Please sign in again.',
      ('42501', 'Permission denied'): 'You cannot perform this action.',
      ('PGRST202', 'Function not found in schema cache'):
          'Online gaming is temporarily unavailable.',
      ('P0001', 'This game has expired.'): 'This game has expired.',
      ('P0001', 'Game already canceled'):
          'This game has already been canceled.',
    };

    for (final entry in cases.entries) {
      expect(
        onlineGameFailureForPostgrestError(
          code: entry.key.$1,
          message: entry.key.$2,
          operation: 'create_game RPC',
        ).message,
        entry.value,
        reason: entry.key.toString(),
      );
    }
  });

  test('parses a waiting game with only white_id set', () {
    final game = onlineGameFromRow(_gameRow(whiteId: 'white-player'));

    expect(game.status, OnlineGameStatus.waiting);
    expect(game.whiteId, 'white-player');
    expect(game.blackId, isNull);
    expect(game.whiteMs, isNull);
    expect(game.blackMs, isNull);
    expect(game.effectiveWhiteMs, 300000);
    expect(game.effectiveBlackMs, 300000);
  });

  test('parses a waiting game with only black_id set', () {
    final game = onlineGameFromRow(_gameRow(blackId: 'black-player'));

    expect(game.status, OnlineGameStatus.waiting);
    expect(game.whiteId, isNull);
    expect(game.blackId, 'black-player');
    expect(game.whiteMs, isNull);
    expect(game.blackMs, isNull);
  });

  test('parses active games with both players and initialized clocks', () {
    final game = onlineGameFromRow(
      _gameRow(
        status: 'active',
        whiteId: 'white-player',
        blackId: 'black-player',
        whiteMs: 298000,
        blackMs: 300000,
        startedAt: '2026-11-25T10:00:00.000Z',
      ),
    );

    expect(game.status, OnlineGameStatus.active);
    expect(game.hasOpponent, isTrue);
    expect(game.whiteMs, 298000);
    expect(game.blackMs, 300000);
    expect(game.startedAt, DateTime.utc(2026, 11, 25, 10));
  });

  test('parses finished games and their outcome', () {
    final game = onlineGameFromRow(
      _gameRow(
        status: 'finished',
        whiteId: 'white-player',
        blackId: 'black-player',
        whiteMs: 298000,
        blackMs: 0,
        result: 'white',
        termination: 'checkmate',
        finishedAt: '2026-11-25T10:05:00.000Z',
      ),
    );

    expect(game.status, OnlineGameStatus.finished);
    expect(game.result, OnlineGameResult.white);
    expect(game.termination, 'checkmate');
    expect(game.finishedAt, DateTime.utc(2026, 11, 25, 10, 5));
  });

  test('keeps accepted-false timeout responses as unsuccessful actions', () {
    final result = onlineGameActionResultFromJson({
      'accepted': false,
      'ply': 7,
      'status': 'finished',
      'result': 'black',
      'termination': 'timeout',
      'white_ms': 0,
      'black_ms': 12000,
    });

    expect(result.accepted, isFalse);
    expect(result.status, OnlineGameStatus.finished);
    expect(result.termination, 'timeout');
  });

  test('maps function error bodies to safe messages', () {
    final illegalMove = onlineGameFailureForFunctionException(
      const FunctionsHttpException(
        status: 422,
        details: {'error': 'illegal_move'},
      ),
    );
    final staleMove = onlineGameFailureForFunctionException(
      const FunctionsHttpException(
        status: 409,
        details: {'error': 'rejected', 'reason': 'stale_move'},
      ),
    );
    final notFound = onlineGameFailureForFunctionException(
      const FunctionsHttpException(
        status: 404,
        details: {'error': 'not_found'},
      ),
    );
    final serverError = onlineGameFailureForFunctionException(
      const FunctionsHttpException(
        status: 500,
        details: {'error': 'server_error'},
      ),
    );
    final connectionError = onlineGameFailureForFunctionException(
      const FunctionsFetchException(details: 'private transport details'),
    );

    expect(illegalMove.message, 'That move is not legal.');
    expect(staleMove.message, 'The game changed. Refresh and try again.');
    expect(notFound.message, 'This game could not be found.');
    expect(
      serverError.message,
      'The server could not complete the action. Try again.',
    );
    expect(
      connectionError.message,
      'Connection problem. Check your internet connection and try again.',
    );
    expect(connectionError.message, isNot(contains('private transport')));
  });
}

Map<String, dynamic> _gameRow({
  String status = 'waiting',
  String? whiteId,
  String? blackId,
  int? whiteMs,
  int? blackMs,
  String? result,
  String? termination,
  String? startedAt,
  String? finishedAt,
}) => {
  'id': 'game-1',
  'game_type': 'chess',
  'status': status,
  'white_id': whiteId,
  'black_id': blackId,
  'base_seconds': 300,
  'increment_seconds': 0,
  'fen': 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
  'turn': 'w',
  'ply': 0,
  'white_ms': whiteMs,
  'black_ms': blackMs,
  'last_move_at': null,
  'result': result,
  'termination': termination,
  'created_at': '2026-11-25T09:00:00.000Z',
  'started_at': startedAt,
  'finished_at': finishedAt,
};
