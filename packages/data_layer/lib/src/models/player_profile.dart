import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_profile.freezed.dart';

@freezed
abstract class PlayerProfile with _$PlayerProfile {
  const factory PlayerProfile({
    required String id,
    required String username,
    required String displayName,
    required String country,
    required String playerNumber,
    required int rating,
    required int gamesPlayed,
    required int wins,
    required int losses,
    required int draws,
    required DateTime memberSince,
    @Default(<String>[]) List<String> badges,
    String? countryCode,
    String? avatarUrl,
    @Default(false) bool onboarded,
    @Default(true) bool hasPlayerStats,
  }) = _PlayerProfile;
}
