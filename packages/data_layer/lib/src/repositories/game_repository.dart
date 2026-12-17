import 'package:isar_community/isar.dart';

import '../database/collections/game_record_collection.dart';
import '../models/game_record.dart';

abstract class GameRepository {
  Future<void> saveGame(GameRecord record);
  Stream<List<GameRecord>> watchGames({int limit = 20});
  Future<void> clear();
}

/// Local persistence of finished games using Isar.
class IsarGameRepository implements GameRepository {
  IsarGameRepository(this._isar);

  final Isar _isar;

  @override
  Future<void> saveGame(GameRecord r) => _isar.writeTxn(() async {
    final collection = _isar.gameRecordCollections;
    Id? existingId;
    if (r.onlineGameId != null) {
      final records = await collection.where().findAll();
      for (final record in records) {
        if (record.onlineGameId == r.onlineGameId) {
          existingId = record.id;
          break;
        }
      }
    }

    final storedRecord = GameRecordCollection()
      ..whiteName = r.whiteName
      ..blackName = r.blackName
      ..result = r.result
      ..outcome = r.outcome
      ..moves = r.moves
      ..playedAt = r.playedAt
      ..timeControlSeconds = r.timeControlSeconds
      ..onlineGameId = r.onlineGameId;
    final id = r.id ?? existingId;
    if (id != null) storedRecord.id = id;
    await collection.put(storedRecord);
  });

  @override
  Stream<List<GameRecord>> watchGames({int limit = 20}) => _isar
      .gameRecordCollections
      .where()
      .sortByPlayedAtDesc()
      .limit(limit)
      .watch(fireImmediately: true)
      .map(
        (rows) => rows
            .map(
              (c) => GameRecord(
                id: c.id,
                whiteName: c.whiteName,
                blackName: c.blackName,
                result: c.result,
                outcome: c.outcome,
                moves: c.moves,
                playedAt: c.playedAt,
                timeControlSeconds: c.timeControlSeconds,
                onlineGameId: c.onlineGameId,
              ),
            )
            .toList(),
      );

  @override
  Future<void> clear() =>
      _isar.writeTxn(() => _isar.gameRecordCollections.clear());
}
