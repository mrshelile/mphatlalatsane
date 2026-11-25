import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/chess_screen.dart';
import 'package:mphatlalatsane/bl_presentation/history/views/history_screen.dart';
import 'package:mphatlalatsane/bl_presentation/play/views/home_screen.dart';
import 'package:mphatlalatsane/bl_presentation/profile/views/profile_screen.dart';
import 'package:mphatlalatsane/bl_presentation/settings/views/settings_screen.dart';
import 'package:mphatlalatsane/bl_presentation/wallet/views/wallet_screen.dart';

abstract final class AppRoutes {
  static const home = '/home';
  static const play = '/play';
  static const wallet = '/wallet';
  static const profile = '/profile';
  static const settings = '/settings';
  static const chess = '/chess';
  static const history = '/history';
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
