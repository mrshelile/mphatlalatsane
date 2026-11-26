import 'dart:async';

import 'package:data_layer/data_layer.dart';
import 'package:flutter/foundation.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/online_game_reconciliation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const gameActionFunctionSlug = 'game-action';

const _gameSelectColumns =
    'id, game_type, status, white_id, black_id, base_seconds, '
    'increment_seconds, fen, turn, ply, white_ms, black_ms, last_move_at, '
    'result, termination, created_at, started_at, finished_at';
const _moveSelectColumns =
    'game_id, ply, uci, san, fen_after, white_ms, black_ms';
const _playerSelectColumns = 'id, username, display_name, avatar_url, country';

const _notFoundMessage = 'This game could not be found.';
const _connectionMessage =
    'Connection problem. Check your internet connection and try again.';
const _genericMessage = 'The game could not be loaded. Please try again.';
const _actionRejectedMessage =
    'Your action was rejected. Refresh the game and try again.';

String onlineGameColorRpcValue(OnlineGameColor color) => switch (color) {
  OnlineGameColor.white => 'white',
  OnlineGameColor.black => 'black',
  OnlineGameColor.random => 'random',
};

OnlineGameRepositoryFailure onlineGameFailureForPostgrestError({
  required String? code,
  required String message,
  required String operation,
}) {
  final normalized = message.toLowerCase().replaceAll('_', ' ').trim();
  final String mappedMessage;
  if (code == '28000' || normalized.contains('authentication required')) {
    mappedMessage = 'Please sign in again.';
  } else if (code == '22023' || normalized.contains('invalid time control')) {
    mappedMessage = 'Invalid time control.';
  } else if (normalized.contains('profile') &&
          (normalized.contains('missing') ||
              normalized.contains('not found') ||
              normalized.contains('required')) ||
      (operation == 'create_game RPC' || operation == 'join_game RPC') &&
          code == '23503') {
    mappedMessage = 'Please complete your profile before playing online.';
  } else if (operation == 'create_game RPC' && code == '23514') {
    mappedMessage = 'Invalid time control.';
  } else if (((normalized.contains('waiting game') ||
              normalized.contains('open game')) &&
          (normalized.contains('already') || normalized.contains('open'))) ||
      operation == 'create_game RPC' && code == '23505') {
    mappedMessage = 'You already have a waiting game.';
  } else if (code == '42501' ||
      normalized.contains('permission denied') ||
      normalized.contains('not permitted')) {
    mappedMessage = 'You cannot perform this action.';
  } else if (code == 'PGRST202' ||
      code == '42883' ||
      normalized.contains('schema cache') ||
      normalized.contains('could not find the function')) {
    mappedMessage = 'Online gaming is temporarily unavailable.';
  } else if (operation == 'join_game RPC' &&
      (normalized.contains('not waiting') ||
          normalized.contains('not available') ||
          normalized.contains('already has') ||
          normalized.contains('game is active'))) {
    mappedMessage = 'This game is no longer available.';
  } else if (operation == 'respond_draw_offer RPC' &&
      normalized.contains('own draw offer')) {
    mappedMessage = 'You cannot respond to your own draw offer.';
  } else if (operation == 'offer_draw RPC' &&
      (code == '23505' || normalized.contains('draw offer already pending'))) {
    mappedMessage = 'A draw offer is already pending.';
  } else if ((operation == 'offer_draw RPC' ||
          operation == 'respond_draw_offer RPC') &&
      (normalized.contains('draw offer is no longer pending') ||
          normalized.contains('draw offer already pending'))) {
    mappedMessage = 'This draw offer is no longer available.';
  } else if ((operation == 'offer_draw RPC' ||
          operation == 'respond_draw_offer RPC') &&
      normalized.contains('game is not active')) {
    mappedMessage = 'This game is no longer active.';
  } else if (normalized.contains('expired')) {
    mappedMessage = 'This game has expired.';
  } else if (normalized.contains('cancelled') ||
      normalized.contains('canceled')) {
    mappedMessage = 'This game has already been canceled.';
  } else {
    mappedMessage = _genericMessage;
  }
  return OnlineGameRepositoryFailure(message: mappedMessage);
}

OnlineGameConnectionStatus onlineGameConnectionStatusFor(
  RealtimeSubscribeStatus status,
) => switch (status) {
  RealtimeSubscribeStatus.subscribed => OnlineGameConnectionStatus.subscribed,
  RealtimeSubscribeStatus.channelError =>
    OnlineGameConnectionStatus.channelError,
  RealtimeSubscribeStatus.closed => OnlineGameConnectionStatus.closed,
  RealtimeSubscribeStatus.timedOut => OnlineGameConnectionStatus.timedOut,
};

OnlineGame onlineGameFromRow(Map<String, dynamic> row) => OnlineGame(
  id: _requiredString(row, 'id'),
  gameType: _requiredString(row, 'game_type'),
  status: _gameStatus(row['status']),
  whiteId: _optionalString(row, 'white_id'),
  blackId: _optionalString(row, 'black_id'),
  baseSeconds: _requiredInt(row, 'base_seconds'),
  incrementSeconds: _requiredInt(row, 'increment_seconds'),
  fen: _requiredString(row, 'fen'),
  turn: _gameTurn(row['turn']),
  ply: _requiredInt(row, 'ply'),
  whiteMs: _optionalInt(row, 'white_ms'),
  blackMs: _optionalInt(row, 'black_ms'),
  lastMoveAt: _optionalDateTime(row, 'last_move_at'),
  result: _gameResult(row['result']),
  termination: _optionalString(row, 'termination'),
  createdAt: _requiredDateTime(row, 'created_at'),
  startedAt: _optionalDateTime(row, 'started_at'),
  finishedAt: _optionalDateTime(row, 'finished_at'),
);

OnlineGameMove onlineGameMoveFromRow(Map<String, dynamic> row) =>
    OnlineGameMove(
      gameId: _requiredString(row, 'game_id'),
      ply: _requiredInt(row, 'ply'),
      uci: _requiredString(row, 'uci'),
      san: _requiredString(row, 'san'),
      fenAfter: _requiredString(row, 'fen_after'),
      whiteMs: _requiredInt(row, 'white_ms'),
      blackMs: _requiredInt(row, 'black_ms'),
    );

OnlineDrawOffer onlineDrawOfferFromRow(Map<String, dynamic> row) =>
    OnlineDrawOffer(
      id: _requiredString(row, 'id'),
      gameId: _requiredString(row, 'game_id'),
      offeredBy: _requiredString(row, 'offered_by'),
      status: _drawOfferStatus(row['status']),
      createdAt: _requiredDateTime(row, 'created_at'),
      resolvedAt: _optionalDateTime(row, 'resolved_at'),
    );

OnlinePlayerSummary onlinePlayerSummaryFromRow(Map<String, dynamic> row) {
  final username = _requiredString(row, 'username');
  return OnlinePlayerSummary(
    id: _requiredString(row, 'id'),
    username: username,
    displayName: _optionalString(row, 'display_name') ?? username,
    avatarUrl: _optionalString(row, 'avatar_url'),
    country: _optionalString(row, 'country'),
  );
}

OnlineGameActionResult onlineGameActionResultFromJson(
  Map<String, dynamic> json,
) => OnlineGameActionResult(
  accepted: _optionalBool(json, 'accepted'),
  ply: _optionalInt(json, 'ply'),
  status: _gameStatus(json['status']),
  result: _gameResult(json['result']),
  termination: _optionalString(json, 'termination'),
  whiteMs: _optionalInt(json, 'white_ms'),
  blackMs: _optionalInt(json, 'black_ms'),
);

OnlineGameRepositoryFailure onlineGameFailureForFunctionException(
  FunctionException exception,
) {
  if (exception is FunctionsFetchException) {
    return const OnlineGameRepositoryFailure(message: _connectionMessage);
  }

  final details = exception.details;
  final error = details is Map ? details['error'] : null;
  final reason = details is Map ? details['reason'] : null;
  if (error is! String) {
    return const OnlineGameRepositoryFailure(message: _genericMessage);
  }

  final message = switch (error) {
    'illegal_move' => 'That move is not legal.',
    'rejected' => _rejectionMessage(reason),
    'not_found' => _notFoundMessage,
    'bad_request' => 'The game action could not be completed.',
    'server_error' => 'The server could not complete the action. Try again.',
    _ => _genericMessage,
  };
  return OnlineGameRepositoryFailure(message: message);
}

String _rejectionMessage(Object? reason) {
  final normalized = reason is String
      ? reason.toLowerCase().replaceAll('_', ' ').replaceAll('-', ' ').trim()
      : '';
  return switch (normalized) {
    'not your turn' => 'It is not your turn.',
    'stale move' => 'The game changed. Refresh and try again.',
    'game is not active' ||
    'game not active' => 'This game is no longer active.',
    'clock has not expired' ||
    'clock not expired' => 'The clock has not expired.',
    _ => _actionRejectedMessage,
  };
}

class SupabaseOnlineGameRepository implements OnlineGameRepository {
  // Keep the named constructor for optional client injection.
  // ignore: unnecessary_type_name_in_constructor
  SupabaseOnlineGameRepository({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  int _channelSequence = 0;
  Duration _serverTimeOffset = Duration.zero;

  @override
  Duration get serverTimeOffset => _serverTimeOffset;

  @override
  Future<List<OnlineGame>> getWaitingGames() =>
      _guard('get waiting games', () async {
        final rows = await _client
            .from('games')
            .select(_gameSelectColumns)
            .eq('status', 'waiting')
            .order('created_at', ascending: false);
        return (rows as List)
            .map(
              (row) => onlineGameFromRow(Map<String, dynamic>.from(row as Map)),
            )
            .toList();
      });

  @override
  Future<List<OnlineGame>> getMyActiveGames() =>
      _guard('get active games', () async {
        final userId = _client.auth.currentUser?.id;
        if (userId == null) return const <OnlineGame>[];
        final rows = await _client
            .from('games')
            .select(_gameSelectColumns)
            .eq('status', 'active')
            .or('white_id.eq.$userId,black_id.eq.$userId')
            .order('started_at', ascending: false);
        return (rows as List)
            .map(
              (row) => onlineGameFromRow(Map<String, dynamic>.from(row as Map)),
            )
            .toList();
      });

  @override
  Future<Map<String, OnlinePlayerSummary>> getPlayersByIds(
    Iterable<String> userIds,
  ) => _guard('get player summaries', () async {
    final ids = userIds.toSet().toList();
    if (ids.isEmpty) return <String, OnlinePlayerSummary>{};

    final rows = await _client
        .from('profiles')
        .select(_playerSelectColumns)
        .inFilter('id', ids);
    return {
      for (final row in rows)
        (row['id'] as String): onlinePlayerSummaryFromRow(
          Map<String, dynamic>.from(row as Map),
        ),
    };
  });

  @override
  Future<OnlineGame> getGame(String gameId) => _guard('get game', () async {
    final row = await _client
        .from('games')
        .select(_gameSelectColumns)
        .eq('id', gameId)
        .maybeSingle();
    if (row == null) {
      throw const OnlineGameRepositoryFailure(message: _notFoundMessage);
    }
    return onlineGameFromRow(row);
  });

  @override
  Future<List<OnlineGameMove>> getMoves(String gameId) =>
      _guard('get game moves', () async {
        final rows = await _client
            .from('moves')
            .select(_moveSelectColumns)
            .eq('game_id', gameId)
            .order('ply');
        return (rows as List)
            .map(
              (row) =>
                  onlineGameMoveFromRow(Map<String, dynamic>.from(row as Map)),
            )
            .toList();
      });

  @override
  Future<OnlineDrawOffer?> getLatestDrawOffer(String gameId) =>
      _guard('get latest draw offer', () async {
        final row = await _client
            .from('draw_offers')
            .select('id, game_id, offered_by, status, created_at, resolved_at')
            .eq('game_id', gameId)
            .order('created_at', ascending: false)
            .limit(1)
            .maybeSingle();
        return row == null ? null : onlineDrawOfferFromRow(row);
      });

  @override
  OnlineGameWatch watchLobby() => _watchChanges(
    'online-lobby',
    (channel, emit) => channel.onPostgresChanges(
      event: PostgresChangeEvent.all,
      schema: 'public',
      table: 'games',
      callback: (_) => emit(),
    ),
  );

  @override
  OnlineGameWatch watchGame(String gameId) => _watchChanges(
    'online-game-$gameId',
    (channel, emit) => channel
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'games',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'id',
            value: gameId,
          ),
          callback: (_) => emit(),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'moves',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'game_id',
            value: gameId,
          ),
          callback: (_) => emit(),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'draw_offers',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'game_id',
            value: gameId,
          ),
          callback: (_) => emit(),
        ),
  );

  @override
  Future<String> createGame({
    required OnlineGameColor color,
    required int baseSeconds,
    required int incrementSeconds,
  }) => _guard('create_game RPC', () async {
    return await _client.rpc<String>(
      'create_game',
      params: {
        'p_color': onlineGameColorRpcValue(color),
        'p_base_seconds': baseSeconds,
        'p_increment_seconds': incrementSeconds,
      },
    );
  });

  @override
  Future<void> joinGame(String gameId) => _guard('join_game RPC', () async {
    await _client.rpc<void>('join_game', params: {'p_game_id': gameId});
  });

  @override
  Future<void> cancelGame(String gameId) => _guard('cancel_game RPC', () async {
    await _client.rpc<void>('cancel_game', params: {'p_game_id': gameId});
  });

  @override
  Future<DateTime> getServerTime() => _guard('server_time RPC', () async {
    final requestStartedAt = DateTime.now().toUtc();
    final value = await _client.rpc<String>('server_time');
    final responseReceivedAt = DateTime.now().toUtc();
    final serverTime = DateTime.parse(value).toUtc();
    _serverTimeOffset = serverTimeOffsetForRoundTrip(
      requestStartedAt: requestStartedAt,
      responseReceivedAt: responseReceivedAt,
      serverTime: serverTime,
    );
    return serverTime;
  });

  @override
  Future<OnlineGameActionResult> submitMove({
    required String gameId,
    required String uci,
    required int expectedPly,
  }) => _invokeAction({
    'action': 'move',
    'gameId': gameId,
    'uci': uci,
    'expectedPly': expectedPly,
  });

  @override
  Future<OnlineGameActionResult> resign(String gameId) async {
    try {
      final data = await _guard('resign_game RPC', () async {
        return await _client.rpc<dynamic>(
          'resign_game',
          params: {'p_game_id': gameId},
        );
      });
      if (data is Map) {
        final json = Map<String, dynamic>.from(data);
        return onlineGameActionResultFromJson(json);
      }
      final game = await getGame(gameId);
      return OnlineGameActionResult(
        accepted: true,
        status: game.status,
        result: game.result,
        termination: game.termination,
        whiteMs: game.whiteMs,
        blackMs: game.blackMs,
      );
    } on PostgrestException catch (error) {
      if (error.code == 'PGRST202' ||
          error.code == '42883' ||
          error.message.toLowerCase().contains('could not find the function')) {
        return await _invokeAction({'action': 'resign', 'gameId': gameId});
      }
      rethrow;
    }
  }

  @override
  Future<OnlineGameActionResult> claimTimeout(String gameId) =>
      _invokeAction({'action': 'claim_timeout', 'gameId': gameId});

  @override
  Future<OnlineDrawOffer> offerDraw(String gameId) =>
      _guard('offer_draw RPC', () async {
        final value = await _client.rpc<dynamic>(
          'offer_draw',
          params: {'p_game_id': gameId},
        );
        if (value is! Map) {
          throw const OnlineGameRepositoryFailure(message: _genericMessage);
        }
        return onlineDrawOfferFromRow(Map<String, dynamic>.from(value));
      });

  @override
  Future<OnlineGameActionResult> respondToDraw({
    required String offerId,
    required bool accept,
  }) => _guard('respond_draw_offer RPC', () async {
    final value = await _client.rpc<dynamic>(
      'respond_draw_offer',
      params: {'p_offer_id': offerId, 'p_accept': accept},
    );
    if (value is! Map) {
      throw const OnlineGameRepositoryFailure(message: _genericMessage);
    }
    return onlineGameActionResultFromJson(Map<String, dynamic>.from(value));
  });

  Future<OnlineGameActionResult> _invokeAction(Map<String, Object?> body) =>
      _guard('${body['action']} Edge Function', () async {
        final response = await _client.functions.invoke(
          gameActionFunctionSlug,
          body: body,
        );
        final data = response.data;
        if (data is! Map) {
          throw const OnlineGameRepositoryFailure(message: _genericMessage);
        }
        return onlineGameActionResultFromJson(Map<String, dynamic>.from(data));
      });

  OnlineGameWatch _watchChanges(
    String channelPrefix,
    RealtimeChannel Function(RealtimeChannel, void Function()) bind,
  ) {
    RealtimeChannel? channel;
    var changesListened = false;
    var statusListened = false;
    var disposed = false;

    late final StreamController<void> changes;
    late final StreamController<OnlineGameConnectionStatus> statuses;

    Future<void> removeChannel(RealtimeChannel target) async {
      if (!identical(channel, target)) return;
      channel = null;
      await _client.removeChannel(target);
    }

    void start() {
      if (disposed || channel != null) return;
      final nextChannel = _client.channel(
        '$channelPrefix-${_channelSequence++}',
      );
      channel = nextChannel;
      bind(nextChannel, () {
        if (!changes.isClosed) changes.add(null);
      });
      nextChannel.subscribe((status, _) {
        if (disposed || !identical(channel, nextChannel)) return;
        final connectionStatus = onlineGameConnectionStatusFor(status);
        if (!statuses.isClosed) statuses.add(connectionStatus);
        if (connectionStatus != OnlineGameConnectionStatus.subscribed) {
          unawaited(removeChannel(nextChannel));
        }
      });
    }

    Future<void> removeWhenUnused() async {
      if (changesListened || statusListened) return;
      final current = channel;
      if (current != null) await removeChannel(current);
    }

    changes = StreamController<void>.broadcast(
      onListen: () {
        changesListened = true;
        start();
      },
      onCancel: () {
        changesListened = false;
        unawaited(removeWhenUnused());
      },
    );
    statuses = StreamController<OnlineGameConnectionStatus>.broadcast(
      onListen: () {
        statusListened = true;
        start();
      },
      onCancel: () {
        statusListened = false;
        unawaited(removeWhenUnused());
      },
    );

    return OnlineGameWatch(
      changes: changes.stream,
      connectionStatus: statuses.stream,
      onCancel: () async {
        if (disposed) return;
        disposed = true;
        final current = channel;
        channel = null;
        if (current != null) await _client.removeChannel(current);
        await changes.close();
        await statuses.close();
      },
    );
  }

  Future<T> _guard<T>(String operation, Future<T> Function() action) async {
    try {
      return await action();
    } on OnlineGameRepositoryFailure catch (error, stackTrace) {
      _logOnlineRepositoryError(operation, error, stackTrace);
      rethrow;
    } on FunctionsFetchException catch (error, stackTrace) {
      _logOnlineRepositoryError(operation, error, stackTrace);
      throw onlineGameFailureForFunctionException(error);
    } on FunctionException catch (error, stackTrace) {
      _logOnlineRepositoryError(operation, error, stackTrace);
      throw onlineGameFailureForFunctionException(error);
    } on PostgrestException catch (error, stackTrace) {
      _logOnlineRepositoryError(operation, error, stackTrace);
      throw onlineGameFailureForPostgrestError(
        code: error.code,
        message: error.message,
        operation: operation,
      );
    } on Object catch (error, stackTrace) {
      _logOnlineRepositoryError(operation, error, stackTrace);
      rethrow;
    }
  }
}

void _logOnlineRepositoryError(
  String operation,
  Object error,
  StackTrace stackTrace,
) {
  if (!kDebugMode) return;

  final details = switch (error) {
    PostgrestException() => [
      'code=${_safeDiagnosticText(error.code)}',
      'message=${_safeDiagnosticText(error.message)}',
    ].join(', '),
    FunctionException() =>
      'status=${error.status}, response=${_safeFunctionDetails(error.details)}',
    OnlineGameRepositoryFailure() =>
      'message=${_safeDiagnosticText(error.message)}',
    _ => 'type=${error.runtimeType}: ${_safeDiagnosticText(error)}',
  };
  debugPrint('[OnlineGameRepository] $operation failed: $details');
  debugPrintStack(
    stackTrace: stackTrace,
    label: '[OnlineGameRepository] $operation stack',
  );
}

String _safeFunctionDetails(Object? details) {
  if (details is! Map) return 'structured response unavailable';
  const knownErrors = {
    'illegal_move',
    'rejected',
    'not_found',
    'bad_request',
    'server_error',
  };
  const knownReasons = {
    'not your turn',
    'stale move',
    'game is not active',
    'game not active',
    'clock has not expired',
    'clock not expired',
  };
  final error = details['error'];
  final reason = details['reason'];
  final safeError = error is String && knownErrors.contains(error)
      ? error
      : 'unknown';
  final safeReason = reason is String && knownReasons.contains(reason)
      ? reason
      : 'unknown';
  return 'error=$safeError, reason=$safeReason';
}

String _safeDiagnosticText(Object? value) {
  final text = value?.toString() ?? 'none';
  final credentialPattern = RegExp(
    'sb_(?:publishable|secret)_[A-Za-z0-9_-]+|'
    r'eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+',
  );
  final labeledSecretPattern = RegExp(
    '(anon[_-]?key|publishable[_-]?key|api[_-]?key|access[_-]?token|'
    r'refresh[_-]?token|password)\s*[:=]\s*[^,\s;]+',
    caseSensitive: false,
  );
  return text
      .replaceAll(credentialPattern, '[REDACTED]')
      .replaceAllMapped(
        labeledSecretPattern,
        (match) => '${match[1]}=[REDACTED]',
      );
}

OnlineGameStatus _gameStatus(Object? value) => switch (value) {
  'waiting' => OnlineGameStatus.waiting,
  'active' => OnlineGameStatus.active,
  'finished' => OnlineGameStatus.finished,
  'aborted' => OnlineGameStatus.aborted,
  _ => throw const OnlineGameRepositoryFailure(message: _genericMessage),
};

OnlineGameTurn _gameTurn(Object? value) => switch (value) {
  'w' => OnlineGameTurn.white,
  'b' => OnlineGameTurn.black,
  _ => throw const OnlineGameRepositoryFailure(message: _genericMessage),
};

OnlineGameResult? _gameResult(Object? value) => switch (value) {
  null => null,
  'white' => OnlineGameResult.white,
  'black' => OnlineGameResult.black,
  'draw' => OnlineGameResult.draw,
  _ => throw const OnlineGameRepositoryFailure(message: _genericMessage),
};

OnlineDrawOfferStatus _drawOfferStatus(Object? value) => switch (value) {
  'pending' => OnlineDrawOfferStatus.pending,
  'accepted' => OnlineDrawOfferStatus.accepted,
  'declined' => OnlineDrawOfferStatus.declined,
  'invalidated' => OnlineDrawOfferStatus.invalidated,
  _ => throw const OnlineGameRepositoryFailure(message: _genericMessage),
};

String _requiredString(Map<String, dynamic> row, String key) {
  final value = row[key];
  if (value is String) return value;
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}

String? _optionalString(Map<String, dynamic> row, String key) {
  final value = row[key];
  if (value == null || value is String) return value as String?;
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}

int _requiredInt(Map<String, dynamic> row, String key) {
  final value = row[key];
  if (value is int) return value;
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}

int? _optionalInt(Map<String, dynamic> row, String key) {
  final value = row[key];
  if (value == null || value is int) return value as int?;
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}

bool? _optionalBool(Map<String, dynamic> row, String key) {
  final value = row[key];
  if (value == null || value is bool) return value as bool?;
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}

DateTime _requiredDateTime(Map<String, dynamic> row, String key) {
  final value = _requiredString(row, key);
  final parsed = DateTime.tryParse(value);
  if (parsed != null) return parsed.toUtc();
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}

DateTime? _optionalDateTime(Map<String, dynamic> row, String key) {
  final value = _optionalString(row, key);
  if (value == null) return null;
  final parsed = DateTime.tryParse(value);
  if (parsed != null) return parsed.toUtc();
  throw const OnlineGameRepositoryFailure(message: _genericMessage);
}
