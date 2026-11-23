# MPHATLALATSANE

MPHATLALATSANE is a Flutter pass-and-play chess application for two players
sharing one phone. It includes legal chess move generation, clocks, promotions,
captured-piece summaries, local game-record persistence, mock wallet/profile
data, responsive navigation, and English/Spanish localization scaffolding.

The project is organized as a Flutter application with three local Dart
packages:

```text
lib/                    Presentation, routing, state, and app bootstrap
packages/core/          Brand colors and the Material theme
packages/chess_engine/  Pure-Dart chess rules and move generation
packages/data_layer/    Freezed models, Isar persistence, and repositories
test/                   Flutter and legacy test scaffolding
assets/                 Images and application assets
```

## Features

### Pass-and-play chess

- Two-player local games with configurable names
- Untimed games or 3-, 10-, or 30-minute clocks
- Optional face-to-face board orientation
- Piece selection and highlighted legal moves
- Pawn promotion dialogs
- Castling, en passant, captures, and check/checkmate detection
- Stalemate, insufficient-material, 50-move, repetition, resignation,
  agreement-draw, and timeout outcomes
- SAN move notation and a rolling move strip
- Automatic saving of completed games to Isar
- App-level routing for play, chess, wallet, and profile screens

### Supporting areas

- Wallet and profile providers currently expose mock repositories
- Game history is persisted locally rather than sent to a server
- The home screen presents online matchmaking, Morabaraba, and tournaments as
  disabled "coming soon" features
- The app theme is centralized in `packages/core`
- ARB localization files exist for English and Spanish

## Architecture

### Application layers

The app follows a presentation/domain/data split:

1. **Presentation** (`lib/bl_presentation`) contains screens, Riverpod
   controllers, routing, and reusable widgets.
2. **Chess domain** (`packages/chess_engine`) is an immutable pure-Dart rules
   engine with no Flutter dependency.
3. **Data** (`packages/data_layer`) defines models and repositories and owns
   the Isar database integration.
4. **Design system** (`packages/core`) contains shared colors and theme helpers.

### Color theme

The visual identity is implemented in `packages/core/lib/src/colors.dart` and
`packages/core/lib/src/mph_theme.dart`. The palette is derived from the
MPHATLALATSANE logo:

| Role | Hex | Usage |
| --- | --- | --- |
| Navy | `#073464` | Primary brand color, app bar, navigation, and major text surfaces |
| Navy deep | `#0A2A5C` | Deep text and move-notation accents |
| Red | `#C4161C` | Red logo swoosh, errors, resignation, and last-move treatment |
| Green | `#0A5C42` | Secondary brand color, primary actions, and board selection |
| Ink | `#0B1A33` | Primary on-surface text |
| Background | `#F6F8FC` | Scaffold background |
| Surface | `#FFFFFF` | Cards, sheets, navigation, and dialogs |

The board also has a dedicated palette:

| Board role | Hex |
| --- | --- |
| Light square | `#EAF0F8` |
| Dark square | `#4F72A8` |
| Selected square | `#990A5C42` |
| Last move | `#66C4161C` |
| Legal-move hint | `#AA0A5C42` |
| Check glow | `#CCC4161C` |

`MphTheme.light()` builds a Material 3 `ColorScheme` from navy and overrides
the primary, secondary, tertiary, surface, text, and error roles with the
brand palette. The theme defines:

- A navy app bar with white, centered title text
- Green, 52-pixel-high filled action buttons with 14-pixel rounded corners
- Navy selected chips and white chip text/checkmarks
- White navigation bars with a translucent navy indicator
- 12-pixel rounded input borders
- A standard 16-pixel rounded white card with a light blue-gray border
- White as the surface color and ink as the on-surface text color

The app uses `MphColors` directly for chess-board squares, pieces, player
panels, move highlights, check states, resign actions, and other domain-specific
UI. This keeps the logo-derived brand colors and board overlays centralized
rather than duplicating literal color values across widgets.

### Entry points and bootstrap

All environments use the same bootstrap:

```text
main_development.dart
main_staging.dart
main_production.dart
```

Each entry point initializes Flutter, opens the Isar database, and creates a
top-level Riverpod `ProviderScope`. `isarProvider` is overridden with the
opened database instance, so repositories receive the real Isar database only
after successful initialization.

### Routing

`routerProvider` uses GoRouter:

- `/play` - game setup and upcoming-feature placeholders
- `/wallet` - wallet UI backed by mock data
- `/profile` - profile UI backed by mock data
- `/chess` - the active pass-and-play board

The play, wallet, and profile screens are nested in `MainShell`; the chess
screen is outside the shell for a focused game experience.

### State management

Riverpod provides the application state:

- `gameSettingsProvider` stores names, clock length, and board orientation.
- `chessControllerProvider` owns the active position, clocks, selected square,
  move history, captures, promotion candidates, and outcome.
- `profileProvider` and `walletProvider` expose presentation-facing mock data.
- `gameRepositoryProvider` supplies the Isar-backed game repository.

The chess controller is an auto-disposed Riverpod notifier. It is recreated
when the chess route/provider lifecycle requires a fresh game.

## Chess engine

`Position` represents a 64-square board as `List<Piece?>`, with:

- Side to move
- Castling rights
- En passant target
- Halfmove clock
- Fullmove number

The engine generates pseudo-legal moves for all piece types, then filters
candidate moves that leave the mover's king in check. `Position.evaluate()`
checks:

1. Checkmate or stalemate
2. Insufficient material
3. 50-move rule

The controller separately tracks repeated position keys and ends a game on a
third occurrence. It also ends games through resignation, agreed draw, and
timeout.

The engine creates a fresh `Position` with `apply()` for each move. Captures,
promotion, en passant, castling, castling-right updates, and clocks are handled
in this immutable transition.

## Persistence

The data package uses Isar for completed game records:

- `GameRecord` is the Freezed application model.
- `GameRecordCollection` is the Isar collection.
- `IsarGameRepository` saves, streams, and clears game records.
- `watchGames()` returns the newest records first.

A record contains player names, chess result, outcome, SAN moves, played
timestamp, and time control.

Profile and wallet repositories are deliberately mock implementations. They can
be replaced through `profileRepositoryProvider` and `walletRepositoryProvider`
without changing the presentation screens.

## Generated code

Freezed and Isar require generated files. The project includes generated
outputs, but they should be regenerated after editing annotated classes or
Isar collections.

On Windows:

```powershell
.\scripts\gen.ps1
```

On Linux or macOS:

```bash
./scripts/gen.sh
```

The scripts run `flutter pub get` and Build Runner in the data package and
root application.

## Running

### Prerequisites

- Flutter SDK compatible with `flutter: ^3.47.0`
- Dart SDK `^3.13.0` (root and all local packages)
- Android, iOS, web, desktop, or an available device

Install dependencies:

```powershell
flutter pub get
```

Run a flavor:

```powershell
flutter run --flavor development --target lib/main_development.dart
flutter run --flavor staging --target lib/main_staging.dart
flutter run --flavor production --target lib/main_production.dart
```

Platform flavor names must exist in the native project configuration. The
repository contains Android and other platform folders, but rerun Flutter
platform setup if those folders are missing:

```powershell
flutter create . --platforms=android,ios
```

## Testing and validation

Run the root application tests:

```powershell
flutter test
```

Run static analysis:

```powershell
flutter analyze
```

Run the chess-engine package tests:

```powershell
cd packages\chess_engine
dart test
```

## Known issues and follow-up work

### Basotho cultural review

The Mokorotlo and blanket-inspired artwork in this application is original
geometric vector artwork. It is intentionally labelled as **Basotho-inspired**
rather than official or traditional. A Basotho cultural reviewer should approve
the artwork and Sesotho translations before public release.

The 75-move (150 half-move) rule is automatic. The engine does not implement
the optional 50-move claim as a player action.

The following items should be addressed before this project is considered
production-ready:

- The legacy `test/app/view/app_test.dart` imports
  `package:mphatlalatsane/app/app.dart` and
  `package:mphatlalatsane/counter/counter.dart`, which do not match the current
  `bl_presentation` structure. It should be replaced or removed.
- Several English/Spanish localization resources are generated from ARB files,
  but many widgets use literal strings and do not call generated localization
  getters yet.
- Completed-game saving is asynchronous and is started with `unawaited`; UI
  state updates correctly, but a persistence failure is not surfaced to the
  user.
- Leaving the active chess route uses a confirmation; pressing browser/system
  back behavior should be tested on each supported platform.
- Wallet and profile are mock features. There is no authentication, API client,
  secure storage, payments, or real balance mutation.
- Matchmaking, Morabaraba, and tournaments are placeholders only.
- The chess engine and app need broader automated coverage for every board
  rule, state transition, and platform-specific route behavior.
- The repetition key includes board, turn, castling rights, and en passant, but
  repetition tracking belongs in the engine/controller tests before edge-case
  changes are made.

## Key files

- `lib/bl_presentation/app.dart` - root `MaterialApp.router`
- `lib/bootstrap.dart` - Isar initialization and Riverpod scope
- `lib/bl_presentation/common/routing/router.dart` - GoRouter route map
- `lib/bl_presentation/play/views/home_screen.dart` - game setup
- `lib/bl_presentation/chess/views/chess_screen.dart` - chess UI
- `lib/bl_presentation/chess/controllers/chess_controller.dart` - game logic
- `lib/bl_presentation/chess/controllers/chess_state.dart` - immutable UI state
- `packages/chess_engine/lib/src/position.dart` - position and rules
- `packages/data_layer/lib/src/providers.dart` - repository providers
- `packages/data_layer/lib/src/repositories/game_repository.dart` - local game
  persistence
