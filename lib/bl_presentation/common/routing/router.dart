import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../chess/views/chess_screen.dart';
import '../../play/views/home_screen.dart';
import '../../profile/views/profile_screen.dart';
import '../../wallet/views/wallet_screen.dart';
import '../../history/views/history_screen.dart';
import '../../settings/views/settings_screen.dart';

abstract final class AppRoutes {
  static const home = '/home';
  static const play = '/play';
  static const history = '/history';
  static const wallet = '/wallet';
  static const profile = '/profile';
  static const settings = '/settings';
  static const chess = '/chess';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(path: AppRoutes.home, builder: (_, __) => const HomeScreen()),
      GoRoute(path: AppRoutes.play, builder: (_, __) => const HomeScreen()),
      GoRoute(
        path: AppRoutes.history,
        builder: (_, __) => const HistoryScreen(),
      ),
      GoRoute(path: AppRoutes.wallet, builder: (_, __) => const WalletScreen()),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, __) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(path: AppRoutes.chess, builder: (_, __) => const ChessScreen()),
    ],
  );
});
