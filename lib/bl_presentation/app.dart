import 'package:core/core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
        _SesothoMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
        _SesothoCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(routerProvider),
    );
  }
}

class _SesothoMaterialLocalizations
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _SesothoMaterialLocalizations();

  static const delegate = _SesothoMaterialLocalizations();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'st';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(_SesothoMaterialLocalizations old) => false;
}

class _SesothoCupertinoLocalizations
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _SesothoCupertinoLocalizations();

  static const delegate = _SesothoCupertinoLocalizations();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'st';

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      DefaultCupertinoLocalizations.load(locale);

  @override
  bool shouldReload(_SesothoCupertinoLocalizations old) => false;
}
