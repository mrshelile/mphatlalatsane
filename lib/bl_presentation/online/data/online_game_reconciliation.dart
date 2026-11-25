import 'package:data_layer/data_layer.dart';

bool shouldApplyGameUpdate(OnlineGame current, OnlineGame incoming) {
  if (incoming.ply < current.ply) return false;

  final currentIsTerminal = _isTerminal(current.status);
  final incomingIsTerminal = _isTerminal(incoming.status);
  if (currentIsTerminal && !incomingIsTerminal) return false;

  if (incoming.ply > current.ply) return true;
  if (incoming.status == current.status) return false;

  return _statusRank(incoming.status) > _statusRank(current.status);
}

OnlineMoveMergeResult mergeMoves(
  List<OnlineGameMove> existing,
  List<OnlineGameMove> incoming,
) {
  final movesByPly = <int, OnlineGameMove>{
    for (final move in existing) move.ply: move,
    for (final move in incoming) move.ply: move,
  };
  final moves = movesByPly.values.toList()
    ..sort((first, second) => first.ply.compareTo(second.ply));

  var hasGap = false;
  for (var index = 0; index < moves.length; index++) {
    if (moves[index].ply != index + 1) {
      hasGap = true;
      break;
    }
  }
  return (moves: moves, shouldRefetchAll: hasGap);
}

Duration serverTimeOffsetForRoundTrip({
  required DateTime requestStartedAt,
  required DateTime responseReceivedAt,
  required DateTime serverTime,
}) {
  final midpoint = requestStartedAt.add(
    responseReceivedAt.difference(requestStartedAt) ~/ 2,
  );
  return serverTime.difference(midpoint);
}

bool _isTerminal(OnlineGameStatus status) =>
    status == OnlineGameStatus.finished || status == OnlineGameStatus.aborted;

int _statusRank(OnlineGameStatus status) => switch (status) {
  OnlineGameStatus.waiting => 0,
  OnlineGameStatus.active => 1,
  OnlineGameStatus.finished || OnlineGameStatus.aborted => 2,
};

typedef OnlineMoveMergeResult = ({
  List<OnlineGameMove> moves,
  bool shouldRefetchAll,
});
