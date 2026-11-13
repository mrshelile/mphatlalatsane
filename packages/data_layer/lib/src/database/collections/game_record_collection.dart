import 'package:isar/isar.dart';

part 'game_record_collection.g.dart';

@collection
class GameRecordCollection {
  Id id = Isar.autoIncrement;

  late String whiteName;
  late String blackName;
  late String result;
  late String outcome;
  late List<String> moves;
  late DateTime playedAt;
  late int timeControlSeconds;
}
