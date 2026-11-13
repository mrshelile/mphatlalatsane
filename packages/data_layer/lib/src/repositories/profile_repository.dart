import '../models/player_profile.dart';

abstract class ProfileRepository {
  Future<PlayerProfile> getMyProfile();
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
      playerNumber: 'MPH-000142',
      rating: 1342,
      gamesPlayed: 58,
      wins: 31,
      losses: 22,
      draws: 5,
      memberSince: DateTime(2026, 3, 14),
      badges: const ['Early Adopter', 'First Win', '10-Game Streak'],
    );
  }
}
