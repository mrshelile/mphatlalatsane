// Unnamed Dart widget constructors must use their class names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'dart:async';

import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_controller_state.dart';
import 'package:mphatlalatsane/bl_presentation/online/controllers/online_lobby_controller.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class OnlineLobbyScreen extends ConsumerStatefulWidget {
  const OnlineLobbyScreen({super.key});

  @override
  ConsumerState<OnlineLobbyScreen> createState() => _OnlineLobbyScreenState();
}

class _OnlineLobbyScreenState extends ConsumerState<OnlineLobbyScreen> {
  OnlineGameColor _color = OnlineGameColor.random;
  _TimeControl _timeControl = _timeControls.first;
  String? _createdGameId;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onlineLobbyControllerProvider);
    final l10n = context.l10n;
    ref.listen(onlineLobbyControllerProvider, (previous, next) {
      final gameId = _createdGameId;
      if (gameId == null) return;
      OnlineGame? activeGame;
      for (final game in next.myActiveGames) {
        if (game.id == gameId) {
          activeGame = game;
          break;
        }
      }
      if (activeGame != null && mounted) {
        setState(() => _createdGameId = null);
        unawaited(context.push(AppRoutes.onlineGamePath(gameId)));
        return;
      }
      final wasWaiting =
          previous?.myWaitingGames.any((game) => game.id == gameId) ?? false;
      final isWaiting = next.myWaitingGames.any((game) => game.id == gameId);
      if (wasWaiting && !isWaiting && mounted) {
        setState(() => _createdGameId = null);
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.onlineLobbyTitle)),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(onlineLobbyControllerProvider.notifier).refresh(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.onlineLobbySubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            _createGameCard(context, state),
            if (_createdGameId != null) ...[
              const SizedBox(height: 12),
              _createdGameCard(state),
            ],
            if (state.actionErrorMessage case final message?) ...[
              const SizedBox(height: 12),
              _InlineMessage(message: message, isError: true),
            ],
            const SizedBox(height: 20),
            if (state.errorMessage case final message?) ...[
              _InlineMessage(message: message, isError: true),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: state.isLoading
                    ? null
                    : () => ref
                          .read(onlineLobbyControllerProvider.notifier)
                          .refresh(),
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ] else if (state.isLoading) ...[
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              ),
            ] else ...[
              _gameSection(
                title: l10n.onlineOpenGames,
                games: state.openGames,
                emptyMessage: l10n.onlineNoOpenGames,
                state: state,
                isWaitingList: false,
              ),
              const SizedBox(height: 16),
              if (_createdGameId == null)
                _gameSection(
                  title: l10n.onlineMyWaitingGames,
                  games: state.myWaitingGames,
                  emptyMessage: l10n.onlineNoWaitingGames,
                  state: state,
                  isWaitingList: true,
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _createGameCard(BuildContext context, OnlineLobbyState state) {
    final l10n = context.l10n;
    return MphCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.onlineCreateGame,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Text(l10n.onlineChooseColor),
          const SizedBox(height: 8),
          SegmentedButton<OnlineGameColor>(
            segments: [
              ButtonSegment(
                value: OnlineGameColor.white,
                label: Text(l10n.whiteSide),
              ),
              ButtonSegment(
                value: OnlineGameColor.black,
                label: Text(l10n.blackSide),
              ),
              ButtonSegment(
                value: OnlineGameColor.random,
                label: Text(l10n.onlineRandomColor),
              ),
            ],
            selected: {_color},
            onSelectionChanged: state.isActionLoading
                ? null
                : (selection) => setState(() => _color = selection.first),
          ),
          const SizedBox(height: 12),
          Text(l10n.timeControl),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final preset in _timeControls)
                ChoiceChip(
                  label: Text(preset.label),
                  selected: _timeControl == preset,
                  onSelected: state.isActionLoading
                      ? null
                      : (_) => setState(() => _timeControl = preset),
                ),
            ],
          ),
          const SizedBox(height: 14),
          BlanketButton(
            label: l10n.onlineCreateGame,
            icon: Icons.add_rounded,
            expand: true,
            loading: state.isActionLoading,
            onPressed: state.isActionLoading
                ? null
                : () => unawaited(_createGame()),
          ),
        ],
      ),
    );
  }

  Future<void> _createGame() async {
    final id = await ref
        .read(onlineLobbyControllerProvider.notifier)
        .createGame(
          color: _color,
          baseSeconds: _timeControl.baseSeconds,
          incrementSeconds: _timeControl.incrementSeconds,
        );
    if (id != null && mounted) {
      setState(() => _createdGameId = id);
    }
  }

  Widget _createdGameCard(OnlineLobbyState state) {
    final gameId = _createdGameId!;
    OnlineGame? createdGame;
    for (final game in state.myWaitingGames) {
      if (game.id == gameId) {
        createdGame = game;
        break;
      }
    }

    final creatorColor = createdGame?.whiteId != null
        ? context.l10n.whiteSide
        : createdGame?.blackId != null
        ? context.l10n.blackSide
        : switch (_color) {
            OnlineGameColor.white => context.l10n.whiteSide,
            OnlineGameColor.black => context.l10n.blackSide,
            OnlineGameColor.random => context.l10n.onlineRandomColor,
          };

    return MphCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Game created! Waiting for an opponent.',
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text('${context.l10n.timeControl}: ${_timeControl.label}'),
          Text('Your color: $creatorColor'),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: state.isActionLoading ? null : () => _cancelGame(gameId),
            child: Text(context.l10n.onlineCancelGame),
          ),
        ],
      ),
    );
  }

  Widget _gameSection({
    required String title,
    required List<OnlineGame> games,
    required String emptyMessage,
    required OnlineLobbyState state,
    required bool isWaitingList,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        if (games.isEmpty)
          _InlineMessage(message: emptyMessage)
        else
          for (final game in games)
            _gameCard(game, state, isWaitingList: isWaitingList),
      ],
    );
  }

  Widget _gameCard(
    OnlineGame game,
    OnlineLobbyState state, {
    required bool isWaitingList,
  }) {
    final l10n = context.l10n;
    final hostId = game.whiteId ?? game.blackId;
    final host = hostId == null ? null : state.playersById[hostId];
    final country = host?.country;
    final timeControl = '${game.baseSeconds ~/ 60}+${game.incrementSeconds}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: MphCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    host?.username ?? l10n.players,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  if (country != null && country.isNotEmpty)
                    Text(
                      '${l10n.onlineCountry}: $country',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  const SizedBox(height: 2),
                  Text('${l10n.timeControl}: $timeControl'),
                ],
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: state.isActionLoading
                  ? null
                  : () {
                      if (isWaitingList) {
                        unawaited(_cancelGame(game.id));
                      } else {
                        unawaited(_joinGame(game.id));
                      }
                    },
              child: Text(
                isWaitingList ? l10n.onlineCancelGame : l10n.onlineJoin,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _joinGame(String gameId) async {
    final joined = await ref
        .read(onlineLobbyControllerProvider.notifier)
        .joinGame(gameId);
    if (joined != null && mounted) {
      await context.push(AppRoutes.onlineGamePath(gameId));
    }
  }

  Future<void> _cancelGame(String gameId) async {
    final cancelled = await ref
        .read(onlineLobbyControllerProvider.notifier)
        .cancelGame(gameId);
    if (cancelled && mounted && _createdGameId == gameId) {
      setState(() => _createdGameId = null);
    }
  }
}

class _InlineMessage extends StatelessWidget {
  const _InlineMessage({required this.message, this.isError = false});

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final color = isError
        ? Theme.of(context).colorScheme.error
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(message, style: TextStyle(color: color)),
    );
  }
}

class _TimeControl {
  const _TimeControl(this.baseSeconds, this.incrementSeconds);

  final int baseSeconds;
  final int incrementSeconds;

  String get label => '${baseSeconds ~/ 60}+$incrementSeconds';
}

const _timeControls = [
  _TimeControl(180, 2),
  _TimeControl(300, 0),
  _TimeControl(600, 0),
  _TimeControl(900, 10),
];
