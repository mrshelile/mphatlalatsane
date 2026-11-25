import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart' hide profileRepositoryProvider;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_providers.dart';
import 'package:mphatlalatsane/bl_presentation/profile/views/profile_edit_screen.dart';
import 'package:mphatlalatsane/bl_presentation/profile/views/profile_screen.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

import '../auth/fake_auth_repository.dart';
import 'fake_profile_repository.dart';

void main() {
  testWidgets('invalid username shows an error and disables Save', (
    tester,
  ) async {
    final auth = _signedInAuth();
    final profiles = _profileRepository(auth);
    await _pumpProfileApp(tester, auth, profiles);

    await _openEditScreen(tester);
    await tester.enterText(find.byType(TextFormField).first, 'Bad!');
    await tester.pump();

    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.profileUsernameInvalid), findsOneWidget);
    expect(
      tester.widget<BlanketButton>(find.byType(BlanketButton).last).onPressed,
      isNull,
    );
    expect(profiles.updateMyProfileCalls, 0);
  });

  testWidgets('username-taken failure keeps the entered username', (
    tester,
  ) async {
    final auth = _signedInAuth();
    final profiles = _profileRepository(auth)
      ..updateFailure = const ProfileFailure(
        message: 'That username is already taken.',
      );
    await _pumpProfileApp(tester, auth, profiles);

    await _openEditScreen(tester);
    await tester.enterText(find.byType(TextFormField).first, 'taken_name');
    await tester.pump(const Duration(milliseconds: 550));
    await tester.pumpAndSettle();
    await tester.tap(
      find.text(lookupAppLocalizations(const Locale('en')).profileSaveAction),
    );
    await tester.pumpAndSettle();

    expect(find.text('That username is already taken.'), findsOneWidget);
    expect(
      tester
          .widget<TextFormField>(find.byType(TextFormField).first)
          .controller!
          .text,
      'taken_name',
    );
  });

  testWidgets('availability check is debounced and advisory', (tester) async {
    final auth = _signedInAuth();
    final profiles = _profileRepository(auth)..usernameAvailable = false;
    await _pumpProfileApp(tester, auth, profiles);

    await _openEditScreen(tester);
    await tester.enterText(find.byType(TextFormField).first, 'NEW_NAME');
    await tester.pump(const Duration(milliseconds: 499));
    expect(profiles.usernameAvailabilityCalls, 0);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();

    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(profiles.usernameAvailabilityCalls, 1);
    expect(profiles.lastCheckedUsername, 'new_name');
    expect(find.text(l10n.profileUsernameMayBeTaken), findsOneWidget);
    expect(
      tester.widget<BlanketButton>(find.byType(BlanketButton).last).onPressed,
      isNotNull,
    );
  });

  testWidgets('successful profile save returns to Profile', (tester) async {
    final auth = _signedInAuth();
    final profiles = _profileRepository(auth);
    await _pumpProfileApp(tester, auth, profiles);

    await _openEditScreen(tester);
    await tester.enterText(find.byType(TextFormField).first, 'fresh_name');
    await tester.tap(
      find.text(lookupAppLocalizations(const Locale('en')).profileSaveAction),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ProfileEditScreen), findsNothing);
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.text('@fresh_name · Lesotho'), findsOneWidget);
  });

  testWidgets('onboarding prompt is shown only when profile is not onboarded', (
    tester,
  ) async {
    final auth = _signedInAuth();
    final profiles = _profileRepository(
      auth,
      profile: _profile(onboarded: false),
    );
    await _pumpProfileApp(tester, auth, profiles);

    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.profileChooseUsernameTitle), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    final onboardedAuth = _signedInAuth();
    final onboardedProfiles = _profileRepository(
      onboardedAuth,
      profile: _profile(),
    );
    await _pumpProfileApp(tester, onboardedAuth, onboardedProfiles);

    expect(find.text(l10n.profileChooseUsernameTitle), findsNothing);
  });

  testWidgets('profile fetch failure shows Retry and retries the fetch', (
    tester,
  ) async {
    final auth = _signedInAuth();
    final profiles = _profileRepository(auth)
      ..fetchFailure = const ProfileFailure(message: 'Private fetch detail.');
    await _pumpProfileApp(tester, auth, profiles);

    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(find.text(l10n.profileLoadFailed), findsOneWidget);
    expect(find.text('Private fetch detail.'), findsNothing);

    profiles.fetchFailure = null;
    await tester.tap(find.text(l10n.profileRetryAction));
    await tester.pumpAndSettle();

    expect(find.text('@player_one · Lesotho'), findsOneWidget);
    expect(profiles.getProfileCalls, 2);
  });

  testWidgets(
    'profiles without stats hide rating, stats, badges and player ID',
    (tester) async {
      final auth = _signedInAuth();
      final profiles = _profileRepository(
        auth,
        profile: _profile(
          playerNumber: 'NOT-AVAILABLE',
          badges: const ['First Win'],
        ),
      );
      await _pumpProfileApp(tester, auth, profiles);

      final l10n = lookupAppLocalizations(const Locale('en'));
      expect(find.text(l10n.rating), findsNothing);
      expect(find.text(l10n.gamesPlayed), findsNothing);
      expect(find.text(l10n.wins), findsNothing);
      expect(find.text(l10n.losses), findsNothing);
      expect(find.text(l10n.draws), findsNothing);
      expect(find.text(l10n.badgeFirstWin), findsNothing);
      expect(find.text('NOT-AVAILABLE'), findsNothing);
      expect(find.text('private@example.com'), findsNothing);
    },
  );
}

FakeAuthRepository _signedInAuth() => FakeAuthRepository(
  currentUser: const AuthUser(id: 'profile-user', email: 'private@example.com'),
);

FakeProfileRepository _profileRepository(
  FakeAuthRepository auth, {
  PlayerProfile? profile,
}) => FakeProfileRepository(
  currentUserId: () => auth.currentUser?.id,
  profiles: {'profile-user': profile ?? _profile()},
);

PlayerProfile _profile({
  bool onboarded = true,
  bool hasPlayerStats = false,
  String playerNumber = '',
  List<String> badges = const [],
}) => PlayerProfile(
  id: 'profile-user',
  username: 'player_one',
  displayName: 'Player One',
  country: 'Lesotho',
  countryCode: 'LS',
  playerNumber: playerNumber,
  rating: 0,
  gamesPlayed: 0,
  wins: 0,
  losses: 0,
  draws: 0,
  memberSince: DateTime.utc(2026),
  badges: badges,
  onboarded: onboarded,
  hasPlayerStats: hasPlayerStats,
);

Future<void> _pumpProfileApp(
  WidgetTester tester,
  FakeAuthRepository auth,
  FakeProfileRepository profiles,
) async {
  addTearDown(auth.dispose);
  final router = GoRouter(
    initialLocation: AppRoutes.profile,
    redirect: (_, state) =>
        authRedirect(auth.currentUser, false, state.uri.toString()),
    routes: [
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileEdit,
        builder: (_, _) => const ProfileEditScreen(),
      ),
      GoRoute(
        path: AppRoutes.authLogin,
        builder: (_, _) => const Scaffold(body: Text('Sign in screen')),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        supabaseProfileRepositoryProvider.overrideWithValue(profiles),
        recentGamesProvider.overrideWith(
          (ref) => Stream<List<GameRecord>>.value(const []),
        ),
      ],
      child: MaterialApp.router(
        theme: MphTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _openEditScreen(WidgetTester tester) async {
  await tester.tap(
    find.text(lookupAppLocalizations(const Locale('en')).profileEditAction),
  );
  await tester.pumpAndSettle();
  expect(find.byType(ProfileEditScreen), findsOneWidget);
}
