import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'collections/game_record_collection.dart';

abstract final class IsarDatabase {
  static Future<Isar> open() async {
    final dir = await getApplicationDocumentsDirectory();
    return Isar.open(
      [GameRecordCollectionSchema],
      directory: dir.path,
      name: 'mphatlalatsane',
    );
  }
}
