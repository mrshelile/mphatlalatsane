import 'package:data_layer/data_layer.dart' hide profileRepositoryProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_providers.dart';

const _saveFailureMessage = 'We could not save your profile. Please try again.';

class ProfileEditController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData<void>(null);

  Future<PlayerProfile> save({
    required String username,
    required String displayName,
    required String countryCode,
    required String? avatarUrl,
  }) async {
    state = const AsyncLoading<void>();
    final userId = ref.read(currentUserProvider)?.id;

    try {
      final profile = await ref
          .read(profileRepositoryProvider)
          .updateMyProfile(
            username: username,
            displayName: displayName,
            countryCode: countryCode,
            avatarUrl: avatarUrl,
          );
      state = const AsyncData<void>(null);
      ref.invalidate(myProfileProvider);
      if (userId != null) {
        ref.invalidate(profileForUserProvider(userId));
      }
      return profile;
    } on ProfileFailure catch (failure, stackTrace) {
      state = AsyncError<void>(failure, stackTrace);
      Error.throwWithStackTrace(failure, stackTrace);
    } on Exception catch (_, stackTrace) {
      const failure = ProfileFailure(message: _saveFailureMessage);
      state = AsyncError<void>(failure, stackTrace);
      Error.throwWithStackTrace(failure, stackTrace);
    }
  }
}

final profileEditControllerProvider =
    NotifierProvider<ProfileEditController, AsyncValue<void>>(
      ProfileEditController.new,
    );
