import 'package:data_layer/data_layer.dart';

class FakeProfileRepository implements ProfileRepository {
  // Keep the fixture's named constructor explicit for initialized arguments.
  // ignore: unnecessary_type_name_in_constructor
  FakeProfileRepository({
    required this.currentUserId,
    Map<String, PlayerProfile>? profiles,
  }) : profiles = profiles ?? {};

  final String? Function() currentUserId;
  final Map<String, PlayerProfile> profiles;

  ProfileFailure? fetchFailure;
  ProfileFailure? updateFailure;
  int getMyProfileCalls = 0;
  int getProfileCalls = 0;
  int updateMyProfileCalls = 0;
  int usernameAvailabilityCalls = 0;
  String? lastCheckedUsername;
  bool usernameAvailable = true;

  @override
  Future<PlayerProfile> getMyProfile() async {
    getMyProfileCalls++;
    final userId = currentUserId();
    final profile = userId == null ? null : profiles[userId];
    if (profile == null) {
      throw const ProfileFailure(message: 'Profile missing.');
    }
    return profile;
  }

  @override
  Future<PlayerProfile?> getProfile(String id) async {
    getProfileCalls++;
    final failure = fetchFailure;
    if (failure != null) throw failure;
    return profiles[id];
  }

  @override
  Future<PlayerProfile> updateMyProfile({
    required String username,
    required String displayName,
    required String countryCode,
    required String? avatarUrl,
  }) async {
    updateMyProfileCalls++;
    final failure = updateFailure;
    if (failure != null) throw failure;
    final userId = currentUserId();
    final existing = userId == null ? null : profiles[userId];
    if (userId == null || existing == null) {
      throw const ProfileFailure(message: 'Profile missing.');
    }
    final updated = existing.copyWith(
      username: username,
      displayName: displayName,
      country: countryCode,
      countryCode: countryCode,
      avatarUrl: avatarUrl,
      onboarded: true,
    );
    profiles[userId] = updated;
    return updated;
  }

  @override
  Future<bool> isUsernameAvailable(String username) async {
    usernameAvailabilityCalls++;
    lastCheckedUsername = username;
    return usernameAvailable;
  }
}
