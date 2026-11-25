// Freezed factory declarations require class names despite this lint.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/player_profile.dart';

part 'profile_repository.freezed.dart';

abstract interface class ProfileRepository {
  Future<PlayerProfile> getMyProfile();

  Future<PlayerProfile?> getProfile(String id);

  Future<PlayerProfile> updateMyProfile({
    required String username,
    required String displayName,
    required String countryCode,
    required String? avatarUrl,
  });

  Future<bool> isUsernameAvailable(String username);
}

@freezed
abstract class ProfileFailure with _$ProfileFailure implements Exception {
  const factory ProfileFailure({required String message}) = _ProfileFailure;
}

/// Mock data. Swap for an API-backed implementation later.
class MockProfileRepository implements ProfileRepository {
  @override
  Future<PlayerProfile> getMyProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return PlayerProfile(
      id: 'usr_001',
      username: 'Thabo_M',
      displayName: 'Thabo Mokoena',
      country: 'Lesotho',
      countryCode: 'LS',
      playerNumber: 'MPH-000142',
      rating: 1342,
      gamesPlayed: 58,
      wins: 31,
      losses: 22,
      draws: 5,
      memberSince: DateTime(2026, 3, 14),
      badges: const ['Early Adopter', 'First Win', '10-Game Streak'],
      onboarded: true,
    );
  }

  @override
  Future<PlayerProfile?> getProfile(String id) async {
    final profile = await getMyProfile();
    return profile.id == id ? profile : null;
  }

  @override
  Future<PlayerProfile> updateMyProfile({
    required String username,
    required String displayName,
    required String countryCode,
    required String? avatarUrl,
  }) {
    throw const ProfileFailure(
      message: 'Profile editing is unavailable while signed out.',
    );
  }

  @override
  Future<bool> isUsernameAvailable(String username) {
    throw const ProfileFailure(
      message: 'Username availability is unavailable while signed out.',
    );
  }
}
