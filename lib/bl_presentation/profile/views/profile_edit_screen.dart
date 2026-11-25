import 'dart:async';

import 'package:core/core.dart';
import 'package:data_layer/data_layer.dart' hide profileRepositoryProvider;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_edit_controller.dart';
import 'package:mphatlalatsane/bl_presentation/profile/controllers/profile_providers.dart';
import 'package:mphatlalatsane/bl_presentation/profile/views/profile_country_options.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class ProfileEditScreen extends ConsumerWidget {
  // Keep the screen constructor style consistent with existing screens.
  // ignore: unnecessary_type_name_in_constructor
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(myProfileProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileEditTitle)),
      body: profile.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => _ProfileLoadFailure(
          onRetry: () {
            final userId = ref.read(currentUserProvider)?.id;
            if (userId != null) {
              ref.invalidate(profileForUserProvider(userId));
            }
            ref.invalidate(myProfileProvider);
          },
        ),
        data: (profile) => _ProfileEditForm(profile: profile),
      ),
    );
  }
}

class _ProfileLoadFailure extends StatelessWidget {
  // Keep the private widget constructor explicit for required arguments.
  // ignore: unnecessary_type_name_in_constructor
  const _ProfileLoadFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: MphCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.profileLoadFailed, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(l10n.profileRetryAction),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileEditForm extends ConsumerStatefulWidget {
  // Keep the private widget constructor explicit for required arguments.
  // ignore: unnecessary_type_name_in_constructor
  const _ProfileEditForm({required this.profile});

  final PlayerProfile profile;

  @override
  ConsumerState<_ProfileEditForm> createState() => _ProfileEditFormState();
}

class _ProfileEditFormState extends ConsumerState<_ProfileEditForm> {
  static final _usernamePattern = RegExp(r'^[a-z0-9_]{3,20}$');

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _usernameController;
  late final TextEditingController _displayNameController;
  late final String _initialUsername;
  String? _countryCode;
  Timer? _availabilityTimer;
  int _availabilityRequest = 0;
  bool _checkingAvailability = false;
  bool? _usernameAvailable;
  bool _availabilityCheckFailed = false;
  String? _saveError;

  bool get _usernameIsValid =>
      _usernamePattern.hasMatch(_usernameController.text);

  bool get _displayNameIsValid {
    final displayName = _displayNameController.text.trim();
    return displayName.isEmpty || displayName.length <= 40;
  }

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(text: widget.profile.username);
    _displayNameController = TextEditingController(
      text: widget.profile.displayName,
    );
    _initialUsername = widget.profile.username.toLowerCase();
    _countryCode = widget.profile.countryCode;
  }

  @override
  void dispose() {
    _availabilityTimer?.cancel();
    _usernameController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }

  void _scheduleAvailabilityCheck(String value) {
    _availabilityTimer?.cancel();
    final request = ++_availabilityRequest;
    final username = value.toLowerCase();
    setState(() {
      _checkingAvailability = false;
      _usernameAvailable = null;
      _availabilityCheckFailed = false;
    });

    if (!_usernamePattern.hasMatch(username) || username == _initialUsername) {
      return;
    }

    _availabilityTimer = Timer(const Duration(milliseconds: 500), () {
      unawaited(_checkUsernameAvailability(username, request));
    });
  }

  Future<void> _checkUsernameAvailability(String username, int request) async {
    setState(() => _checkingAvailability = true);
    try {
      final available = await ref
          .read(profileRepositoryProvider)
          .isUsernameAvailable(username);
      if (!mounted || request != _availabilityRequest) return;
      setState(() {
        _checkingAvailability = false;
        _usernameAvailable = available;
      });
    } on Exception {
      if (!mounted || request != _availabilityRequest) return;
      setState(() {
        _checkingAvailability = false;
        _availabilityCheckFailed = true;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saveError = null);

    try {
      await ref
          .read(profileEditControllerProvider.notifier)
          .save(
            username: _usernameController.text,
            displayName: _displayNameController.text.trim(),
            countryCode: _countryCode ?? '',
            avatarUrl: widget.profile.avatarUrl,
          );
      if (mounted) context.pop();
    } on ProfileFailure catch (failure) {
      if (mounted) setState(() => _saveError = failure.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saveState = ref.watch(profileEditControllerProvider);
    final loading = saveState.isLoading;
    final canSave = _usernameIsValid && _displayNameIsValid && !loading;
    const countries = profileCountryOptions;
    final hasCurrentCountry =
        _countryCode != null &&
        countries.any((country) => country.code == _countryCode);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const BlanketStrip(height: 6),
        const SizedBox(height: 12),
        MphCard(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  label: l10n.profileAvatarPlaceholder,
                  image: true,
                  child: CircleAvatar(radius: 36, child: Text(_initials())),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.profileEditSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                Semantics(
                  label: l10n.profileUsernameLabel,
                  textField: true,
                  child: TextFormField(
                    controller: _usernameController,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      TextInputFormatter.withFunction((_, next) {
                        final lower = next.text.toLowerCase();
                        return next.copyWith(
                          text: lower,
                          selection: next.selection,
                          composing: TextRange.empty,
                        );
                      }),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.profileUsernameLabel,
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) => _usernamePattern.hasMatch(value ?? '')
                        ? null
                        : l10n.profileUsernameInvalid,
                    onChanged: _scheduleAvailabilityCheck,
                  ),
                ),
                if (_checkingAvailability ||
                    _usernameAvailable != null ||
                    _availabilityCheckFailed)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        _checkingAvailability
                            ? l10n.profileUsernameChecking
                            : _availabilityCheckFailed
                            ? l10n.profileUsernameCheckUnavailable
                            : _usernameAvailable!
                            ? l10n.profileUsernameAvailable
                            : l10n.profileUsernameMayBeTaken,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
                Semantics(
                  label: l10n.profileDisplayNameLabel,
                  textField: true,
                  child: TextFormField(
                    controller: _displayNameController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: l10n.profileDisplayNameLabel,
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      final displayName = value?.trim() ?? '';
                      return displayName.isEmpty || displayName.length <= 40
                          ? null
                          : l10n.profileDisplayNameInvalid;
                    },
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(height: 16),
                Semantics(
                  label: l10n.profileCountryLabel,
                  child: DropdownButtonFormField<String>(
                    initialValue: _countryCode ?? '',
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.profileCountryLabel,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: '',
                        child: Text(l10n.profileCountryNone),
                      ),
                      if (!hasCurrentCountry && _countryCode != null)
                        DropdownMenuItem(
                          value: _countryCode,
                          child: Text(_countryCode!),
                        ),
                      for (final country in countries)
                        DropdownMenuItem(
                          value: country.code,
                          child: Text(country.name),
                        ),
                    ],
                    onChanged: (value) => setState(
                      () => _countryCode = value == null || value.isEmpty
                          ? null
                          : value,
                    ),
                  ),
                ),
                if (_saveError != null) ...[
                  const SizedBox(height: 12),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      _saveError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                BlanketButton(
                  label: l10n.profileSaveAction,
                  icon: Icons.check_rounded,
                  expand: true,
                  loading: loading,
                  onPressed: canSave ? _save : null,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _initials() {
    final displayName = _displayNameController.text.trim();
    final source = displayName.isEmpty
        ? _usernameController.text.trim()
        : displayName;
    final parts = source.split(RegExp(r'\s+')).where((part) => part.isNotEmpty);
    final names = parts.toList();
    if (names.isEmpty) return '?';
    if (names.length == 1) {
      return names.first.characters.take(2).toString().toUpperCase();
    }
    return '${names.first.characters.first}${names.last.characters.first}'
        .toUpperCase();
  }
}
