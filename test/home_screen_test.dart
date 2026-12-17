import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/bl_presentation/play/views/home_screen.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('home stays readable at 320 dp and 1.5 text scale', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(320, 800);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final theme in [MphTheme.light(), MphTheme.dark()]) {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            locale: const Locale('en'),
            theme: theme,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: MediaQuery(
              data: const MediaQueryData(
                size: Size(320, 800),
                textScaler: TextScaler.linear(1.5),
              ),
              child: const HomeScreen(),
            ),
          ),
        ),
      );
      await tester.pump();

      final english = lookupAppLocalizations(const Locale('en'));
      expect(find.text(english.readyForGame), findsOneWidget);
      expect(find.text(english.startAGame), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('online entry opens the lobby route', (tester) async {
    final router = GoRouter(
      initialLocation: AppRoutes.home,
      routes: [
        GoRoute(path: AppRoutes.home, builder: (_, _) => const HomeScreen()),
        GoRoute(
          path: AppRoutes.online,
          builder: (_, _) => const Scaffold(body: Text('Online lobby route')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          locale: const Locale('en'),
          theme: MphTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );

    final onlineEntry = find.text(
      lookupAppLocalizations(const Locale('en')).onlineMatchmaking,
    );
    for (
      var attempt = 0;
      attempt < 6 && onlineEntry.evaluate().isEmpty;
      attempt++
    ) {
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(onlineEntry);
    await tester.tap(onlineEntry);
    await tester.pumpAndSettle();

    expect(find.text('Online lobby route'), findsOneWidget);
  });

  testWidgets('demo wallet entry is locked for beta testing', (tester) async {
    final router = GoRouter(
      initialLocation: AppRoutes.home,
      routes: [
        GoRoute(path: AppRoutes.home, builder: (_, _) => const HomeScreen()),
        GoRoute(
          path: AppRoutes.wallet,
          builder: (_, _) => const Scaffold(body: Text('Wallet route')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          locale: const Locale('en'),
          theme: MphTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final walletLabel = find.text(
      lookupAppLocalizations(const Locale('en')).wallet,
    );
    await tester.ensureVisible(walletLabel);
    await tester.pumpAndSettle();
    final walletTile = find.ancestor(
      of: walletLabel,
      matching: find.byType(InkWell),
    );

    expect(tester.widget<InkWell>(walletTile.first).onTap, isNull);
    expect(find.byIcon(Icons.lock_outline_rounded), findsWidgets);
  });
}
