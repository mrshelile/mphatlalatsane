import 'package:data_layer/data_layer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_clock.dart';

void main() {
  test('waiting game displays each effective clock without ticking', () {
    final reading = calculateOnlineClock(
      game: _game(
        status: OnlineGameStatus.waiting,
        whiteMs: null,
        blackMs: null,
      ),
      serverTimeOffset: Duration.zero,
      localNow: DateTime.utc(2026, 11, 25, 12),
      userId: 'white',
    );

    expect(reading.whiteMs, 60000);
    expect(reading.blackMs, 60000);
    expect(reading.moverTimeExpired, isFalse);
    expect(reading.canClaimTimeout, isFalse);
  });

  test('active mover clock uses server-adjusted fake current time', () {
    var fakeNow = DateTime.utc(2026, 11, 25, 12, 0, 5);
    DateTime readFakeClock() => fakeNow;

    final reading = calculateOnlineClock(
      game: _game(
        status: OnlineGameStatus.active,
        whiteMs: 60000,
        blackMs: 45000,
        lastMoveAt: DateTime.utc(2026, 11, 25, 12),
      ),
      serverTimeOffset: const Duration(seconds: 2),
      localNow: readFakeClock(),
      userId: 'white',
    );

    expect(reading.whiteMs, 53000);
    expect(reading.blackMs, 45000);
    expect(reading.moverTimeExpired, isFalse);
    expect(reading.canClaimTimeout, isFalse);

    fakeNow = fakeNow.add(const Duration(seconds: 10));
    final later = calculateOnlineClock(
      game: _game(
        status: OnlineGameStatus.active,
        whiteMs: 60000,
        blackMs: 45000,
        lastMoveAt: DateTime.utc(2026, 11, 25, 12),
      ),
      serverTimeOffset: const Duration(seconds: 2),
      localNow: readFakeClock(),
      userId: 'black',
    );

    expect(later.whiteMs, 43000);
    expect(later.blackMs, 45000);
  });

  test('expired mover exposes claim eligibility only to the opponent', () {
    final game = _game(
      status: OnlineGameStatus.active,
      whiteMs: 1000,
      blackMs: 45000,
      lastMoveAt: DateTime.utc(2026, 11, 25, 12),
    );
    final now = DateTime.utc(2026, 11, 25, 12, 0, 1);

    final mover = calculateOnlineClock(
      game: game,
      serverTimeOffset: Duration.zero,
      localNow: now,
      userId: 'white',
    );
    final opponent = calculateOnlineClock(
      game: game,
      serverTimeOffset: Duration.zero,
      localNow: now,
      userId: 'black',
    );

    expect(mover.whiteMs, 0);
    expect(mover.moverTimeExpired, isTrue);
    expect(mover.canClaimTimeout, isFalse);
    expect(opponent.canClaimTimeout, isTrue);
  });

  test('finished game displays stored values without ticking', () {
    final reading = calculateOnlineClock(
      game: _game(
        status: OnlineGameStatus.finished,
        whiteMs: 0,
        blackMs: 12000,
        lastMoveAt: DateTime.utc(2026, 11, 25, 11),
      ),
      serverTimeOffset: const Duration(hours: 1),
      localNow: DateTime.utc(2026, 11, 25, 12),
      userId: 'black',
    );

    expect(reading.whiteMs, 0);
    expect(reading.blackMs, 12000);
    expect(reading.moverTimeExpired, isFalse);
    expect(reading.canClaimTimeout, isFalse);
  });
}

OnlineGame _game({
  required OnlineGameStatus status,
  required int? whiteMs,
  required int? blackMs,
  DateTime? lastMoveAt,
}) => OnlineGame(
  id: 'game-1',
  gameType: 'chess',
  status: status,
  whiteId: 'white',
  blackId: 'black',
  baseSeconds: 60,
  incrementSeconds: 0,
  fen: 'start-fen',
  turn: OnlineGameTurn.white,
  ply: 1,
  whiteMs: whiteMs,
  blackMs: blackMs,
  lastMoveAt: lastMoveAt,
  createdAt: DateTime.utc(2026),
);
