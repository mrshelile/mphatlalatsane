import 'package:isar/isar.dart';
import 'package:riverpod/riverpod.dart';

import 'repositories/repositories.dart';

/// Must be overridden in `main()` with the opened Isar instance.
final isarProvider = Provider<Isar>(
  (ref) => throw UnimplementedError('Override isarProvider in main()'),
);

final gameRepositoryProvider = Provider<GameRepository>(
  (ref) => IsarGameRepository(ref.watch(isarProvider)),
);

// Mock for now. Replace with API-backed implementations later.
final profileRepositoryProvider =
    Provider<ProfileRepository>((ref) => MockProfileRepository());

final walletRepositoryProvider =
    Provider<WalletRepository>((ref) => MockWalletRepository());
