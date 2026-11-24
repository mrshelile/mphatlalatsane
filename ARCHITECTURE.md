# MPHATLALATSANE architecture

This document describes the implementation currently in the repository. The
README has older architecture notes (including Spanish localization and a
`MainShell`) that do not match the current source.

## Overview

MPHATLALATSANE is a Flutter app centered on local, two-player pass-and-play
chess. The code is organized around a Flutter presentation layer and three
local Dart packages:

```text
Flutter entry points
        |
        v
bootstrap -> MphApp / GoRouter -> feature screens
                                   |
                                   v
                            Riverpod state/providers
                              /              \
                    chess_engine          data_layer
                    (pure Dart)       (repositories, Isar)
                                          |
                                          v
                                 local game database

core -> shared palette, Material themes, widgets, and illustrations
```

The app has no separate use-case/service layer. Screens consume Riverpod
providers and controllers, which call the chess engine or repository
interfaces as needed.

## Repository map

| Location | Responsibility |
| --- | --- |
| [`lib/main_development.dart`](./lib/main_development.dart), [`lib/main_staging.dart`](./lib/main_staging.dart), [`lib/main_production.dart`](./lib/main_production.dart) | Environment entry points; each launches the same `MphApp` through `bootstrap`. |
| [`lib/bootstrap.dart`](./lib/bootstrap.dart) | Flutter initialization, error logging, Isar startup, and root `ProviderScope`. |
| [`lib/bl_presentation/app.dart`](./lib/bl_presentation/app.dart) | `MaterialApp.router`, app-level locale and theme-mode state, themes, and localization delegates. |
| [`lib/bl_presentation/common/routing/router.dart`](./lib/bl_presentation/common/routing/router.dart) | GoRouter path definitions and screen construction. |
| `lib/bl_presentation/<feature>/` | Feature screens, controllers, and view partials for chess, play, history, profile, wallet, and settings. |
| [`lib/l10n/arb/`](./lib/l10n/arb) and [`lib/l10n/l10n.dart`](./lib/l10n/l10n.dart) | English/Sesotho source strings and the `BuildContext` localization helpers. |
| [`packages/chess_engine/`](./packages/chess_engine) | Pure-Dart pieces, moves, positions, move generation, and game outcomes. |
| [`packages/data_layer/`](./packages/data_layer) | Freezed models, repository interfaces/implementations, Isar schema, and providers. |
| [`packages/core/`](./packages/core) | Brand palette, Material themes, reusable widgets, gradients, and Basotho-inspired illustrations. |

The app depends on the local packages through path dependencies in the root
[`pubspec.yaml`](./pubspec.yaml).

## Startup and routing

Each environment entry point calls `bootstrap(() => const MphApp())`. Bootstrap
initializes Flutter, installs a `FlutterError.onError` logger, opens Isar in the
application documents directory, then starts the app with a `ProviderScope`
that overrides `isarProvider` with the opened database. Database startup is a
launch prerequisite; there is no in-memory fallback if opening Isar fails.

`MphApp` watches the app-level locale and Material theme mode and builds a
`MaterialApp.router`. Its router comes from `routerProvider`:

| Route | Screen |
| --- | --- |
| `/home` | `HomeScreen` |
| `/play` | `HomeScreen` (same screen as `/home`) |
| `/chess` | `ChessScreen` |
| `/history` | `HistoryScreen` |
| `/wallet` | `WalletScreen` |
| `/profile` | `ProfileScreen` |
| `/settings` | `SettingsScreen` |

There is no shell route in the current router; navigation is performed by
screen actions using GoRouter.

## Main user flows

### Start and play a game

1. The router opens the home screen.
2. The user can open the game-setup bottom sheet or start immediately.
3. Setup updates `gameSettingsProvider` with player names, clock, increment,
   and whether black's pieces should face the opposite player.
4. Opening `/chess` creates a fresh `ChessController` and initial position.
5. Board taps are sent to the controller. It asks `Position` for legal moves,
   updates selection/highlights, or applies the chosen move. A promotion
   candidate opens a dialog before the move is applied.
6. The controller handles clocks, captures, SAN notation, repetition, and
   terminal outcomes. Finished games are saved and exposed in history/profile.

The default setup is Player 1 versus Player 2, ten minutes per side, no
increment, and black-piece rotation enabled. A zero-minute clock means an
untimed game.

### Finish and save a game

Checkmate, stalemate, insufficient material, the 50-move rule, threefold
repetition, timeout, resignation, and an agreed draw end the active game. The
controller creates a `GameRecord` containing player names, result, outcome,
SAN move list, timestamp, and time control, then calls `GameRepository`.
Successful records are stored in Isar. A save failure is reflected in chess
state and shown as a retryable snackbar.

### Settings and supporting screens

- Settings changes the Material theme mode, language, and piece artwork.
- The custom Nkhono Mantsopa painter is the default piece style; the
  traditional style uses PNG assets in `assets/chess/pieces/`.
- History and recent profile games subscribe to the local game-record stream.
- Profile data and wallet balances/transactions are supplied by mock
  repositories; the wallet explicitly presents demo data.
- Online matchmaking, Morabaraba, and tournaments are home-screen placeholders,
  not implemented game services.

## State and data ownership

| Provider/controller | State and lifetime |
| --- | --- |
| `localeProvider` | App locale; defaults to English. |
| `themeModeProvider` | Light/dark/system selection; defaults to system. |
| `chessPieceThemeProvider` | Nkhono Mantsopa or classic piece rendering; defaults to Nkhono Mantsopa. |
| `gameSettingsProvider` | Pass-and-play names and options, shared within the current provider container. |
| `chessControllerProvider` | Auto-disposed active-game state, including position, clocks, moves, captures, promotion, and outcome. |
| `recentGamesProvider` | Auto-disposed stream of the newest local game records. |
| `myProfileProvider` | Auto-disposed future for the mock player profile. |
| `walletBalanceProvider`, `walletTransactionsProvider` | Auto-disposed futures for mock wallet data. |
| `isarProvider` | Isar instance injected by bootstrap; its default implementation throws if bootstrap has not overridden it. |

Locale, theme mode, piece theme, and game setup are held in Riverpod state; they
are not currently persisted between app launches. The active chess position
also is not persisted, so leaving/discarding the chess route loses an unfinished
game. Only completed game records survive app restarts.

## Chess domain

`packages/chess_engine` has no Flutter dependency. `Position` represents the
board and side-to-move state and returns a new position from `apply`. It
generates pseudo-legal moves, filters moves that leave the moving king in
check, and supports castling, en passant, promotion, FEN initialization, and
SAN notation. `Position.evaluate` detects checkmate, stalemate, insufficient
material, and the 50-move rule. Repetition is tracked by the presentation-layer
controller using position keys.

`ChessState` is an immutable Freezed state object around the engine position
and UI/game-session data. `ChessController` owns the timer and observes app
lifecycle changes: timed games stop ticking while backgrounded and resume when
the app returns. The board view renders an 8-by-8 grid, coordinates, legal
target hints, selection, last move, and check indication.

## Persistence and repository boundaries

`packages/data_layer` exports models, providers, repositories, and Isar
database/schema code:

- `GameRecord` is the immutable app model; `GameRecordCollection` is its Isar
  representation.
- `IsarGameRepository` writes completed records, watches the latest 20 ordered
  by played time, and clears history.
- `ProfileRepository` and `WalletRepository` are interfaces with mock
  implementations registered by default. They can be replaced at the provider
  boundary without changing the screens.
- No remote API, authentication, payment processing, or real-money wallet
  integration is present in the current data layer.

Freezed and Isar generated files are produced by the repository's build-runner
scripts; edit their source model/schema files rather than generated outputs.

## Data schemas

The only durable application collection is `GameRecordCollection`. Profile
and wallet objects are currently in-memory mock data; they are not Isar
collections.

### Persisted schema

`GameRecordCollection` is an Isar `@collection`. Its `id` is assigned by
`Isar.autoIncrement`; the remaining fields are stored directly:

| Field | Type | Meaning |
| --- | --- | --- |
| `id` | Isar `Id` | Local auto-increment primary key. |
| `whiteName` | `String` | White player's display name. |
| `blackName` | `String` | Black player's display name. |
| `result` | `String` | Chess result, normally `1-0`, `0-1`, or `1/2-1/2`. |
| `outcome` | `String` | `GameOutcome.name`, such as `checkmate` or `timeout`. |
| `moves` | `List<String>` | SAN move sequence. |
| `playedAt` | `DateTime` | Completion timestamp; queries sort newest first. |
| `timeControlSeconds` | `int` | Initial clock allotment in seconds; zero means untimed. |

No profile/wallet collection, relation, or secondary index is declared in the
current Isar schema. `GameRecord` is the Freezed app-facing counterpart; its
`id` is nullable before persistence and populated when rows are read back.

### Repository models

These are immutable Freezed models, but only `GameRecord` is currently backed
by durable storage.

| Model | Fields |
| --- | --- |
| `PlayerProfile` | `id`, `username`, `displayName`, `country`, `playerNumber`, `rating`, `gamesPlayed`, `wins`, `losses`, `draws`, `memberSince`, `badges` (defaults to an empty string list). |
| `WalletBalance` | `cash`, `credits`, `tournament`, `pending` (all `double`), `currency` (defaults to `LSL`). The balance buckets are intentionally separate. |
| `WalletTransaction` | `id`, `type`, `amount`, `currency`, `provider`, `status`, `description`, `createdAt`. `type` is deposit/entry fee/prize/purchase/withdrawal; `status` is completed/pending/failed. |

The mock profile and wallet repositories construct these values at runtime.
Replacing them with API-backed implementations would require mapping remote
data into these models, but no network client or remote schema exists yet.

### Runtime chess state (not persisted)

`ChessState` contains the live session:

- `position: Position`, player names, initial time control, and each player's
  remaining seconds.
- SAN moves, position keys for repetition detection, captures by each side,
  selected square, legal moves, last move, and pending promotion choices.
- Outcome, optional winner, and a save-failure flag used by the UI retry path.

`Position` is the chess-engine state: a 64-entry nullable-piece board, side to
move, four castling-right flags, optional en-passant square, halfmove clock,
and fullmove number. A `Piece` is a color/type pair. A `Move` stores source and
destination square indices plus optional promotion, castling, and en-passant
flags. Applying a move returns a new `Position`; none of these live fields are
written to Isar. Completed records retain the SAN list rather than a snapshot
of the final board or enough data to resume an unfinished game.

## Themes and localization

`packages/core` is the shared design system. `MphTheme.light()` and
`MphTheme.dark()` create Material 3 themes and attach an `MphPalette` theme
extension. Widgets read that palette for surfaces, outlines, brand colors, and
board squares. `MphColors` retains static brand/board constants, while common
spacing, radii, shadows, and motion tokens live in `design_tokens.dart`.

Reusable core components include `MphCard`, `BlanketButton`,
`BlanketChoiceChip`, and the progress bar. Gradients, blanket patterns, the
Mokorotlo hat, and Morabaraba illustrations provide the visual identity.
Piece-specific visuals live with the chess presentation feature rather than
the core package.

App text is generated from `lib/l10n/arb/app_en.arb` and `app_st.arb` through
Flutter localization generation. The locale provider controls
`MaterialApp.router`; a Sesotho Material-localizations fallback covers common
framework labels in addition to the app's translated strings.

## Tests and generated code

- Root `test/` covers app startup, screen behavior, localization, and shared
  widgets.
- `packages/chess_engine/test/perft_test.dart` exercises move-generation
  counts.
- `packages/core/test/palette_contrast_test.dart` checks palette contrast.
- The data layer currently has no dedicated test directory.

Run `flutter gen-l10n` after changing ARB source strings. For Freezed/Isar
generation, use [`scripts/gen.ps1`](./scripts/gen.ps1) on Windows or
[`scripts/gen.sh`](./scripts/gen.sh) on Unix-like systems; these scripts resolve
dependencies and run `build_runner` in the data-layer package and app root.
