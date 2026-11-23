import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../chess/views/chess_screen.dart';
import '../../play/views/home_screen.dart';
import '../../profile/views/profile_screen.dart';
import '../../wallet/views/wallet_screen.dart';
import '../layouts/main_shell.dart';

abstract final class AppRoutes {
  static const play = '/play';
  static const wallet = '/wallet';
  static const profile = '/profile';
  static const chess = '/chess';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.play,
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            MainShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(path: AppRoutes.play, builder: (_, __) => const HomeScreen()),
          GoRoute(
            path: AppRoutes.wallet,
            builder: (_, __) => const WalletScreen(),
          ),
          GoRoute(
            path: AppRoutes.profile,
            builder: (_, __) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(path: AppRoutes.chess, builder: (_, __) => const ChessScreen()),
    ],
  );
});
