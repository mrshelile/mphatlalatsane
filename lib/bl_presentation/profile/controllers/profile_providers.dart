import 'package:data_layer/data_layer.dart' hide profileRepositoryProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/profile/data/supabase_profile_repository.dart';

final Provider<ProfileRepository> supabaseProfileRepositoryProvider =
    Provider<ProfileRepository>((ref) => SupabaseProfileRepository());

final Provider<ProfileRepository> profileRepositoryProvider =
    Provider<ProfileRepository>((ref) {
      final user = ref.watch(currentUserProvider);
      if (user == null) return MockProfileRepository();
      return ref.watch(supabaseProfileRepositoryProvider);
    });

final AutoDisposeFutureProviderFamily<PlayerProfile, String>
profileForUserProvider = FutureProvider.autoDispose
    .family<PlayerProfile, String>((ref, userId) {
      return ref.watch(profileRepositoryProvider).getProfile(userId).then((
        profile,
      ) {
        if (profile == null) {
          throw const ProfileFailure(
            message: 'Your profile could not be found. Please retry.',
          );
        }
        return profile;
      });
    });

final AutoDisposeFutureProvider<PlayerProfile> myProfileProvider =
    FutureProvider.autoDispose<PlayerProfile>((ref) {
      final user = ref.watch(currentUserProvider);
      if (user == null) {
        return ref.watch(profileRepositoryProvider).getMyProfile();
      }
      return ref.watch(profileForUserProvider(user.id).future);
    });

/// Pass-and-play games saved locally in Isar.
final recentGamesProvider = StreamProvider.autoDispose<List<GameRecord>>(
  (ref) => ref.watch(gameRepositoryProvider).watchGames(),
);
