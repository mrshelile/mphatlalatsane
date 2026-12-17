import 'package:data_layer/data_layer.dart';

class FakeGameHistoryRepository implements GameRepository {
  final List<GameRecord> records = [];

  @override
  Future<void> saveGame(GameRecord record) async {
    final onlineGameId = record.onlineGameId;
    if (onlineGameId != null) {
      records.removeWhere((existing) => existing.onlineGameId == onlineGameId);
    }
    records.add(record);
  }

  @override
  Stream<List<GameRecord>> watchGames({int limit = 20}) =>
      Stream.value(records.take(limit).toList());

  @override
  Future<void> clear() async => records.clear();
}
