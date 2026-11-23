import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../routing/router.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _tabs = [
    (
      AppRoutes.play,
      Icons.sports_esports_outlined,
      Icons.sports_esports,
      'Play',
    ),
    (
      AppRoutes.wallet,
      Icons.account_balance_wallet_outlined,
      Icons.account_balance_wallet,
      'Wallet',
    ),
    (AppRoutes.profile, Icons.person_outline, Icons.person, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final index = _tabs.indexWhere((t) => location.startsWith(t.$1));
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: index < 0 ? 0 : index,
        onDestinationSelected: (i) => context.go(_tabs[i].$1),
        destinations: [
          for (final t in _tabs)
            NavigationDestination(
              icon: Icon(t.$2),
              selectedIcon: Icon(t.$3),
              label: t.$4,
            ),
        ],
      ),
    );
  }
}
