import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final myProfileProvider = FutureProvider.autoDispose<PlayerProfile>(
    (ref) => ref.watch(profileRepositoryProvider).getMyProfile());

/// Pass-and-play games saved locally in Isar.
final recentGamesProvider = StreamProvider.autoDispose<List<GameRecord>>(
    (ref) => ref.watch(gameRepositoryProvider).watchGames());
