import 'package:core/core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/l10n/gen/app_localizations.dart';

final localeProvider = StateProvider<Locale>((_) => const Locale('en'));
final themeModeProvider = StateProvider<ThemeMode>((_) => ThemeMode.system);

class MphApp extends ConsumerWidget {
  const MphApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'MPHATLALATSANE',
      debugShowCheckedModeBanner: false,
      theme: MphTheme.light(),
      darkTheme: MphTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
