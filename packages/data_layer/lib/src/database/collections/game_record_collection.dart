import 'package:isar_community/isar.dart';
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
  String? onlineGameId;
}
