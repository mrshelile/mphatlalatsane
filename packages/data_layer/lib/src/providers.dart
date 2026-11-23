import 'package:isar_community/isar.dart';
import 'package:riverpod/riverpod.dart';

import 'repositories/repositories.dart';

/// Must be overridden in `bootstrap()` with the opened Isar instance.
final isarProvider = Provider<Isar>(
  (ref) => throw UnimplementedError('Override isarProvider in bootstrap()'),
);

final gameRepositoryProvider = Provider<GameRepository>(
  (ref) => IsarGameRepository(ref.watch(isarProvider)),
);

// Mock for now. Replace with API-backed implementations later.
final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => MockProfileRepository(),
);

final walletRepositoryProvider = Provider<WalletRepository>(
  (ref) => MockWalletRepository(),
);
