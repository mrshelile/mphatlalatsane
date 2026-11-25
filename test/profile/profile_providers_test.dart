import 'package:data_layer/data_layer.dart' hide profileRepositoryProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_edit_controller.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_providers.dart';

import '../auth/fake_auth_repository.dart';
import 'fake_profile_repository.dart';

void main() {
  test('signed out loads the existing demo profile', () async {
    final auth = FakeAuthRepository();
    final profiles = _profileRepository(auth);
    final container = _container(auth, profiles);
    addTearDown(container.dispose);
    addTearDown(auth.dispose);

    final profile = await container.read(myProfileProvider.future);

    expect(profile.username, 'Thabo_M');
    expect(profile.rating, 1342);
    expect(profiles.getProfileCalls, 0);
  });

  test(
    'signed in loads the remote profile for the authenticated user',
    () async {
      final auth = FakeAuthRepository(
        currentUser: const AuthUser(id: 'user-a', email: 'a@example.com'),
      );
      final profiles = _profileRepository(
        auth,
        profiles: {'user-a': _profile('user-a', 'remote_a')},
      );
      final container = _container(auth, profiles);
      addTearDown(container.dispose);
      addTearDown(auth.dispose);

      final profile = await container.read(myProfileProvider.future);

      expect(profile.id, 'user-a');
      expect(profile.username, 'remote_a');
      expect(profile.hasPlayerStats, isFalse);
      expect(profiles.getProfileCalls, 1);
    },
  );

  test(
    'sign-out then another sign-in never exposes the prior user profile',
    () async {
      final auth = FakeAuthRepository(
        currentUser: const AuthUser(id: 'user-a', email: 'a@example.com'),
      );
      final profiles = _profileRepository(
        auth,
        profiles: {
          'user-a': _profile('user-a', 'private_a'),
          'user-b': _profile('user-b', 'private_b'),
        },
      );
      final container = _container(auth, profiles);
      final states = <AsyncValue<PlayerProfile>>[];
      final subscription = container.listen(myProfileProvider, (_, state) {
        states.add(state);
      });
      addTearDown(subscription.close);
      addTearDown(container.dispose);
      addTearDown(auth.dispose);

      expect(
        (await container.read(myProfileProvider.future)).username,
        'private_a',
      );

      await auth.signOut();
      expect(
        (await container.read(myProfileProvider.future)).username,
        'Thabo_M',
      );

      states.clear();
      auth.signInResult = const AuthUser(id: 'user-b', email: 'b@example.com');
      await auth.signIn(email: 'b@example.com', password: 'password');
      final profileB = await container.read(myProfileProvider.future);

      expect(profileB.username, 'private_b');
      expect(
        states
            .where((state) => state.hasValue)
            .map((state) => state.requireValue.id),
        isNot(contains('user-a')),
      );
    },
  );

  test(
    'signed-in fetch failure is AsyncError and never shows the demo profile',
    () async {
      final auth = FakeAuthRepository(
        currentUser: const AuthUser(id: 'user-a', email: 'a@example.com'),
      );
      final profiles = _profileRepository(auth)
        ..fetchFailure = const ProfileFailure(
          message: 'Remote profile unavailable.',
        );
      final container = _container(auth, profiles);
      addTearDown(container.dispose);
      addTearDown(auth.dispose);

      await expectLater(
        container.read(myProfileProvider.future),
        throwsA(isA<ProfileFailure>()),
      );

      final state = container.read(myProfileProvider);
      expect(state.hasError, isTrue);
      expect(state.asError!.error, isA<ProfileFailure>());
      expect(
        (state.asError!.error as ProfileFailure).message,
        'Remote profile unavailable.',
      );
      expect(state.valueOrNull?.username, isNot('Thabo_M'));
    },
  );

  test('successful save refreshes the current profile', () async {
    final auth = FakeAuthRepository(
      currentUser: const AuthUser(id: 'user-a', email: 'a@example.com'),
    );
    final profiles = _profileRepository(
      auth,
      profiles: {'user-a': _profile('user-a', 'before')},
    );
    final container = _container(auth, profiles);
    addTearDown(container.dispose);
    addTearDown(auth.dispose);

    await container.read(myProfileProvider.future);
    await container
        .read(profileEditControllerProvider.notifier)
        .save(
          username: 'after',
          displayName: 'Updated Player',
          countryCode: 'LS',
          avatarUrl: null,
        );
    final refreshed = await container.read(myProfileProvider.future);

    expect(refreshed.username, 'after');
    expect(refreshed.displayName, 'Updated Player');
    expect(profiles.updateMyProfileCalls, 1);
    expect(profiles.getProfileCalls, 2);
  });

  test(
    'username-taken failure leaves the existing profile unchanged',
    () async {
      final auth = FakeAuthRepository(
        currentUser: const AuthUser(id: 'user-a', email: 'a@example.com'),
      );
      final profiles =
          _profileRepository(
              auth,
              profiles: {'user-a': _profile('user-a', 'before')},
            )
            ..updateFailure = const ProfileFailure(
              message: 'That username is already taken.',
            );
      final container = _container(auth, profiles);
      addTearDown(container.dispose);
      addTearDown(auth.dispose);

      final before = await container.read(myProfileProvider.future);
      await expectLater(
        container
            .read(profileEditControllerProvider.notifier)
            .save(
              username: 'taken',
              displayName: 'Changed',
              countryCode: 'ZA',
              avatarUrl: null,
            ),
        throwsA(isA<ProfileFailure>()),
      );
      final after = await container.read(myProfileProvider.future);
      final editState = container.read(profileEditControllerProvider);

      expect(after, before);
      expect(profiles.profiles['user-a'], before);
      expect(editState.hasError, isTrue);
      expect(
        (editState.asError!.error as ProfileFailure).message,
        'That username is already taken.',
      );
    },
  );
}

ProviderContainer _container(
  FakeAuthRepository auth,
  FakeProfileRepository profiles,
) => ProviderContainer(
  overrides: [
    authRepositoryProvider.overrideWithValue(auth),
    supabaseProfileRepositoryProvider.overrideWithValue(profiles),
  ],
);

FakeProfileRepository _profileRepository(
  FakeAuthRepository auth, {
  Map<String, PlayerProfile>? profiles,
}) => FakeProfileRepository(
  currentUserId: () => auth.currentUser?.id,
  profiles: profiles,
);

PlayerProfile _profile(String id, String username) => PlayerProfile(
  id: id,
  username: username,
  displayName: username,
  country: 'Lesotho',
  countryCode: 'LS',
  playerNumber: '',
  rating: 0,
  gamesPlayed: 0,
  wins: 0,
  losses: 0,
  draws: 0,
  memberSince: DateTime.utc(2026),
  onboarded: true,
  hasPlayerStats: false,
);
