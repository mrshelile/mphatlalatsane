import 'package:data_layer/data_layer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/profile/data/supabase_profile_repository.dart';

void main() {
  group('normalizeProfileUsername', () {
    test('trims and lowercases a valid username', () {
      expect(normalizeProfileUsername('  Player_9  '), 'player_9');
    });

    test('rejects usernames outside the database format', () {
      expect(
        () => normalizeProfileUsername('ab'),
        throwsA(isA<ProfileFailure>()),
      );
      expect(
        () => normalizeProfileUsername('not valid'),
        throwsA(isA<ProfileFailure>()),
      );
    });
  });

  group('normalizeProfileCountryCode', () {
    test('uppercases a valid country code', () {
      expect(normalizeProfileCountryCode(' ls '), 'LS');
    });

    test('allows an empty optional country and rejects invalid values', () {
      expect(normalizeProfileCountryCode(' '), isNull);
      expect(
        () => normalizeProfileCountryCode('LSS'),
        throwsA(isA<ProfileFailure>()),
      );
    });
  });

  group('normalizeProfileDisplayName', () {
    test('trims values and maps an empty optional value to null', () {
      expect(normalizeProfileDisplayName('  Player Name  '), 'Player Name');
      expect(normalizeProfileDisplayName(' '), isNull);
    });

    test('rejects display names longer than 40 characters', () {
      expect(
        () => normalizeProfileDisplayName('x' * 41),
        throwsA(isA<ProfileFailure>()),
      );
    });
  });

  group('profileFailureForCode', () {
    test('maps username uniqueness violation to a friendly failure', () {
      expect(
        profileFailureForCode('23505').message,
        'That username is already taken.',
      );
    });

    test('maps check violations and unknown failures safely', () {
      expect(
        profileFailureForCode('23514').message,
        'Please check the profile details and try again.',
      );
      expect(
        profileFailureForCode('other').message,
        'We could not load or update your profile. Please try again.',
      );
    });
  });

  test('profileFromSupabaseRow maps available fields without demo stats', () {
    final profile = profileFromSupabaseRow({
      'id': 'user-id',
      'username': 'player_9',
      'display_name': null,
      'avatar_url': null,
      'country': 'LS',
      'onboarded': true,
      'created_at': '2026-03-14T10:30:00.000Z',
    });

    expect(profile.id, 'user-id');
    expect(profile.username, 'player_9');
    expect(profile.displayName, 'player_9');
    expect(profile.countryCode, 'LS');
    expect(profile.country, 'Lesotho');
    expect(profile.avatarUrl, isNull);
    expect(profile.onboarded, isTrue);
    expect(profile.memberSince, DateTime.utc(2026, 3, 14, 10, 30));
    expect(profile.hasPlayerStats, isFalse);
    expect(profile.playerNumber, isEmpty);
    expect(profile.rating, 0);
    expect(profile.gamesPlayed, 0);
    expect(profile.badges, isEmpty);
  });
}
