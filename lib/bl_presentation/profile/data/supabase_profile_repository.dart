import 'package:data_layer/data_layer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const profileSelectColumns =
    'id, username, display_name, avatar_url, country, onboarded, created_at';

const _usernamePattern = r'^[a-z0-9_]{3,20}$';
const _countryCodePattern = r'^[A-Z]{2}$';

const _notFoundMessage = 'Your profile could not be found. Please retry.';
const _notSignedInMessage = 'Sign in to access your profile.';
const _usernameTakenMessage = 'That username is already taken.';
const _invalidFormatMessage = 'Please check the profile details and try again.';
const _genericFailureMessage =
    'We could not load or update your profile. Please try again.';

String normalizeProfileUsername(String username) {
  final normalized = username.trim().toLowerCase();
  if (!RegExp(_usernamePattern).hasMatch(normalized)) {
    throw const ProfileFailure(message: _invalidFormatMessage);
  }
  return normalized;
}

String? normalizeProfileCountryCode(String? countryCode) {
  final normalized = countryCode?.trim().toUpperCase();
  if (normalized == null || normalized.isEmpty) return null;
  if (!RegExp(_countryCodePattern).hasMatch(normalized)) {
    throw const ProfileFailure(message: _invalidFormatMessage);
  }
  return normalized;
}

String? normalizeProfileDisplayName(String? displayName) {
  final normalized = displayName?.trim();
  if (normalized == null || normalized.isEmpty) return null;
  if (normalized.length > 40) {
    throw const ProfileFailure(message: _invalidFormatMessage);
  }
  return normalized;
}

ProfileFailure profileFailureForCode(String? code) => switch (code) {
  '23505' => const ProfileFailure(message: _usernameTakenMessage),
  '23514' => const ProfileFailure(message: _invalidFormatMessage),
  _ => const ProfileFailure(message: _genericFailureMessage),
};

PlayerProfile profileFromSupabaseRow(Map<String, dynamic> row) {
  final username = row['username'] as String;
  final countryCode = row['country'] as String?;
  final displayName = row['display_name'] as String?;
  final createdAt = DateTime.parse(row['created_at'] as String);

  return PlayerProfile(
    id: row['id'] as String,
    username: username,
    displayName: displayName ?? username,
    countryCode: countryCode,
    country: profileCountryName(countryCode),
    avatarUrl: row['avatar_url'] as String?,
    onboarded: row['onboarded'] as bool,
    memberSince: createdAt,
    playerNumber: '',
    rating: 0,
    gamesPlayed: 0,
    wins: 0,
    losses: 0,
    draws: 0,
    hasPlayerStats: false,
  );
}

String profileCountryName(String? countryCode) => switch (countryCode) {
  'LS' => 'Lesotho',
  'ZA' => 'South Africa',
  'BW' => 'Botswana',
  'NA' => 'Namibia',
  'SZ' => 'Eswatini',
  'ZW' => 'Zimbabwe',
  'MZ' => 'Mozambique',
  'US' => 'United States',
  'GB' => 'United Kingdom',
  null || '' => '',
  _ => countryCode,
};

class SupabaseProfileRepository implements ProfileRepository {
  // Use the configured Supabase singleton as in the auth repository.
  // ignore: unnecessary_type_name_in_constructor
  SupabaseProfileRepository() : _client = Supabase.instance.client;

  final SupabaseClient _client;

  @override
  Future<PlayerProfile> getMyProfile() async {
    final userId = _currentUserId;
    if (userId == null) {
      throw const ProfileFailure(message: _notSignedInMessage);
    }

    try {
      final row = await _client
          .from('profiles')
          .select(profileSelectColumns)
          .eq('id', userId)
          .maybeSingle();
      return _profileFromNullableRow(row);
    } on ProfileFailure {
      rethrow;
    } on PostgrestException catch (error) {
      throw profileFailureForCode(error.code);
    } on Exception {
      throw const ProfileFailure(message: _genericFailureMessage);
    }
  }

  @override
  Future<PlayerProfile> getProfile(String id) async {
    try {
      final row = await _client
          .from('profiles')
          .select(profileSelectColumns)
          .eq('id', id)
          .maybeSingle();
      return _profileFromNullableRow(row);
    } on ProfileFailure {
      rethrow;
    } on PostgrestException catch (error) {
      throw profileFailureForCode(error.code);
    } on Exception {
      throw const ProfileFailure(message: _genericFailureMessage);
    }
  }

  @override
  Future<PlayerProfile> updateMyProfile({
    required String username,
    required String displayName,
    required String countryCode,
    required String? avatarUrl,
  }) async {
    final userId = _currentUserId;
    if (userId == null) {
      throw const ProfileFailure(message: _notSignedInMessage);
    }

    final normalizedUsername = normalizeProfileUsername(username);
    final normalizedCountryCode = normalizeProfileCountryCode(countryCode);
    final normalizedDisplayName = normalizeProfileDisplayName(displayName);
    final normalizedAvatarUrl = _normalizeOptionalValue(avatarUrl);

    try {
      final row = await _client
          .from('profiles')
          .update({
            'display_name': normalizedDisplayName,
            'country': normalizedCountryCode,
            'avatar_url': normalizedAvatarUrl,
            'username': normalizedUsername,
            'onboarded': true,
          })
          .eq('id', userId)
          .select(profileSelectColumns)
          .maybeSingle();
      return _profileFromNullableRow(row);
    } on ProfileFailure {
      rethrow;
    } on PostgrestException catch (error) {
      throw profileFailureForCode(error.code);
    } on Exception {
      throw const ProfileFailure(message: _genericFailureMessage);
    }
  }

  @override
  Future<bool> isUsernameAvailable(String username) async {
    final normalizedUsername = normalizeProfileUsername(username);
    try {
      final row = await _client
          .from('profiles')
          .select('username')
          .eq('username', normalizedUsername)
          .maybeSingle();
      return row == null;
    } on PostgrestException catch (error) {
      throw profileFailureForCode(error.code);
    } on Exception {
      throw const ProfileFailure(message: _genericFailureMessage);
    }
  }

  String? get _currentUserId => _client.auth.currentSession?.user.id;

  PlayerProfile _profileFromNullableRow(Map<String, dynamic>? row) {
    if (row == null) {
      throw const ProfileFailure(message: _notFoundMessage);
    }
    return profileFromSupabaseRow(row);
  }

  String? _normalizeOptionalValue(String? value) {
    final normalized = value?.trim();
    return normalized == null || normalized.isEmpty ? null : normalized;
  }
}
