import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';

class MphApp extends ConsumerWidget {
  const MphApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'MPHATLALATSANE',
      debugShowCheckedModeBanner: false,
      theme: MphTheme.light(),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
