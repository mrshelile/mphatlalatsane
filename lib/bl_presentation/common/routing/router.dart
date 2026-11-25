import 'package:data_layer/data_layer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/forgot_password_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/login_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/register_screen.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/reset_password_screen.dart';
import 'package:mphatlalatsane/bl_presentation/chess/views/chess_screen.dart';
import 'package:mphatlalatsane/bl_presentation/history/views/history_screen.dart';
import 'package:mphatlalatsane/bl_presentation/online/views/online_game_screen.dart';
import 'package:mphatlalatsane/bl_presentation/online/views/online_lobby_screen.dart';
import 'package:mphatlalatsane/bl_presentation/play/views/home_screen.dart';
import 'package:mphatlalatsane/bl_presentation/profile/views/profile_edit_screen.dart';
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
  static const online = '/online';
  static const onlineGame = '/online/game/:id';
  static const profileEdit = '/profile/edit';
  static const authLogin = '/auth/login';
  static const authRegister = '/auth/register';
  static const authForgotPassword = '/auth/forgot-password';
  static const authResetPassword = '/auth/reset-password';

  static String onlineGamePath(String id) => '/online/game/$id';
}

// The requested redirect contract is intentionally positional.
// ignore: avoid_positional_boolean_parameters
String? authRedirect(AuthUser? user, bool recovering, String location) {
  final uri = Uri.parse(location);
  final path = uri.path;
  final isResetCallback =
      uri.scheme == 'mphatlalatsane' && uri.host == 'reset-callback';
  if (isResetCallback) {
    return '${AppRoutes.authResetPassword}?recovery_callback=true';
  }
  final isRecoveryRoute =
      path == AppRoutes.authResetPassword &&
      uri.queryParameters['recovery_callback'] == 'true';
  if (recovering && path != AppRoutes.authResetPassword) {
    return AppRoutes.authResetPassword;
  }
  if (user == null &&
      (_isRouteOrChild(path, '/online') ||
          _isRouteOrChild(path, '/account') ||
          _isRouteOrChild(path, AppRoutes.profileEdit))) {
    return AppRoutes.authLogin;
  }
  if (user != null &&
      path.startsWith('/auth/') &&
      !((recovering || isRecoveryRoute) &&
          path == AppRoutes.authResetPassword)) {
    return AppRoutes.home;
  }
  return null;
}

bool _isRouteOrChild(String path, String route) =>
    path == route || path.startsWith('$route/');

class _AuthRouterRefreshListenable extends ChangeNotifier {
  bool recovering = false;

  void update(AuthEvent event) {
    recovering = event == const AuthEvent.passwordRecovery();
    notifyListeners();
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refreshListenable = _AuthRouterRefreshListenable();
  ref
    ..listen(authEventsProvider, (_, next) {
      final event = next.asData?.value;
      if (event != null) {
        refreshListenable.update(event);
      }
    })
    ..onDispose(refreshListenable.dispose);

  return GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: refreshListenable,
    redirect: (_, state) => authRedirect(
      ref.read(currentUserProvider),
      refreshListenable.recovering,
      state.uri.toString(),
    ),
    routes: [
      GoRoute(path: AppRoutes.home, builder: (_, _) => const HomeScreen()),
      GoRoute(path: AppRoutes.play, builder: (_, _) => const HomeScreen()),
      GoRoute(
        path: AppRoutes.history,
        builder: (_, _) => const HistoryScreen(),
      ),
      GoRoute(path: AppRoutes.wallet, builder: (_, _) => const WalletScreen()),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileEdit,
        builder: (_, _) => const ProfileEditScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, _) => const SettingsScreen(),
      ),
      GoRoute(path: AppRoutes.chess, builder: (_, _) => const ChessScreen()),
      GoRoute(
        path: AppRoutes.online,
        builder: (_, _) => const OnlineLobbyScreen(),
      ),
      GoRoute(
        path: AppRoutes.onlineGame,
        builder: (_, state) =>
            OnlineGameScreen(gameId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.authLogin,
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.authRegister,
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.authForgotPassword,
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.authResetPassword,
        builder: (_, _) => const ResetPasswordScreen(),
      ),
    ],
  );
});
