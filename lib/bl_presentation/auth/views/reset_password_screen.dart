import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/auth_form_helpers.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  // Keep the widget constructor style consistent with existing screens.
  // ignore: unnecessary_type_name_in_constructor
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _passwordController = TextEditingController();
  late final _confirmPasswordController = TextEditingController();
  bool _updated = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final result = await AsyncValue.guard(
      () => ref
          .read(authControllerProvider.notifier)
          .updatePassword(_passwordController.text),
    );
    if (!mounted || result.hasError) {
      return;
    }
    setState(() => _updated = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authState = ref.watch(authControllerProvider);
    final loading = authState.isLoading;
    final errorMessage = authErrorMessage(authState, l10n);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.authResetPasswordTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const BlanketStrip(height: 6),
          const SizedBox(height: 16),
          MphCard(
            padding: const EdgeInsets.all(16),
            child: _updated
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Semantics(
                        liveRegion: true,
                        child: Text(
                          l10n.authPasswordUpdated,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      const SizedBox(height: 16),
                      BlanketButton(
                        label: l10n.authReturnHome,
                        icon: Icons.home_rounded,
                        expand: true,
                        onPressed: () => context.go(AppRoutes.home),
                      ),
                    ],
                  )
                : Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.authResetPasswordTitle,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 16),
                        Semantics(
                          label: l10n.authNewPassword,
                          textField: true,
                          child: TextFormField(
                            controller: _passwordController,
                            obscureText: true,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.newPassword],
                            decoration: InputDecoration(
                              labelText: l10n.authNewPassword,
                            ),
                            validator: (value) =>
                                validateAuthPassword(value, l10n),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Semantics(
                          label: l10n.authConfirmPassword,
                          textField: true,
                          child: TextFormField(
                            controller: _confirmPasswordController,
                            obscureText: true,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.newPassword],
                            decoration: InputDecoration(
                              labelText: l10n.authConfirmPassword,
                            ),
                            validator: (value) =>
                                validateAuthPasswordConfirmation(
                                  value,
                                  _passwordController.text,
                                  l10n,
                                ),
                            onFieldSubmitted: (_) => _submit(),
                          ),
                        ),
                        if (errorMessage != null) ...[
                          const SizedBox(height: 12),
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              errorMessage,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        BlanketButton(
                          label: l10n.authResetPasswordAction,
                          icon: Icons.lock_reset_rounded,
                          expand: true,
                          loading: loading,
                          onPressed: loading ? null : _submit,
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
