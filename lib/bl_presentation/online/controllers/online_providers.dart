import 'package:data_layer/data_layer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/online/data/supabase_online_game_repository.dart';

final Provider<OnlineGameRepository> onlineGameRepositoryProvider =
    Provider<OnlineGameRepository>((ref) => SupabaseOnlineGameRepository());

final Provider<DateTime Function()> onlineNowProvider =
    Provider<DateTime Function()>((ref) => DateTime.now);

final AutoDisposeStateProviderFamily<int?, String> connectionCountdownProvider =
    StateProvider.autoDispose.family<int?, String>((ref, _) => null);
