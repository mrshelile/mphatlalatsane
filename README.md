# MPHATLALATSANE – Chess MVP (Pass & Play)

A two-player chess MVP for one phone. Wallet and profile features use mock repositories.

## Project structure

```text
lib/bl_presentation/     UI and Riverpod controllers (chess, play, wallet, profile, common)
packages/core            Brand colours and theme
packages/chess_engine   Pure Dart chess rules engine and perft tests
packages/data_layer     Freezed models, Isar collection, repositories, providers
```

## Setup

If the `android` or `ios` folders are missing, create the platform folders:

```powershell
flutter create . --platforms=android,ios
```

Then generate Freezed and Isar code and run the app:

```powershell
.\scripts\gen.ps1
flutter run
```

Run the chess engine tests with:

```powershell
cd packages/chess_engine
dart test
```

## Swapping mock repositories for real implementations

To connect wallet and profile to APIs, update `profileRepositoryProvider` and
`walletRepositoryProvider` in `packages/data_layer/lib/src/providers.dart` to
use the API implementations.
