import 'package:data_layer/data_layer.dart';

class OnlineClockReading {
  // Keep the explicit type name for this public constructor.
  // ignore: unnecessary_type_name_in_constructor
  const OnlineClockReading({
    required this.whiteMs,
    required this.blackMs,
    required this.moverTimeExpired,
    required this.canClaimTimeout,
  });

  final int whiteMs;
  final int blackMs;
  final bool moverTimeExpired;
  final bool canClaimTimeout;
}

OnlineClockReading calculateOnlineClock({
  required OnlineGame game,
  required Duration serverTimeOffset,
  required DateTime localNow,
  required String? userId,
}) {
  var whiteMs = game.effectiveWhiteMs;
  var blackMs = game.effectiveBlackMs;
  var moverTimeExpired = false;
  var canClaimTimeout = false;

  if (game.status == OnlineGameStatus.active) {
    final moverIsWhite = game.turn == OnlineGameTurn.white;
    if (game.lastMoveAt != null) {
      final serverNow = localNow.add(serverTimeOffset);
      final elapsed = serverNow.difference(game.lastMoveAt!).inMilliseconds;
      final remaining = (moverIsWhite ? whiteMs : blackMs) - elapsed;
      if (moverIsWhite) {
        whiteMs = remaining < 0 ? 0 : remaining;
      } else {
        blackMs = remaining < 0 ? 0 : remaining;
      }
    }

    moverTimeExpired = (moverIsWhite ? whiteMs : blackMs) == 0;
    final userColor = userId == null ? null : game.colorOf(userId);
    final moverColor = moverIsWhite
        ? OnlineGameColor.white
        : OnlineGameColor.black;
    canClaimTimeout =
        moverTimeExpired && userColor != null && userColor != moverColor;
  }

  return OnlineClockReading(
    whiteMs: whiteMs,
    blackMs: blackMs,
    moverTimeExpired: moverTimeExpired,
    canClaimTimeout: canClaimTimeout,
  );
}
