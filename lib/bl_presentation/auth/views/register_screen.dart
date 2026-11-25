import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/auth_form_helpers.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  // Keep the widget constructor style consistent with existing screens.
  // ignore: unnecessary_type_name_in_constructor
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _emailController = TextEditingController();
  late final _passwordController = TextEditingController();
  late final _confirmPasswordController = TextEditingController();
  bool _confirmationRequired = false;

  @override
  void dispose() {
    _emailController.dispose();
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
          .signUp(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
    );
    if (!mounted || result.hasError) {
      return;
    }
    if (result.requireValue.confirmationRequired) {
      setState(() => _confirmationRequired = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authState = ref.watch(authControllerProvider);
    final loading = authState.isLoading;
    final errorMessage = authErrorMessage(authState, l10n);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.authRegisterTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const BlanketStrip(height: 6),
          const SizedBox(height: 16),
          if (_confirmationRequired)
            MphCard(
              padding: const EdgeInsets.all(20),
              child: Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    Icon(
                      Icons.mark_email_read_outlined,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.authCheckInboxTitle,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w900),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.authCheckInboxMessage,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => context.go(AppRoutes.authLogin),
                      child: Text(l10n.authBackToSignIn),
                    ),
                  ],
                ),
              ),
            )
          else
            MphCard(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.authRegisterTitle,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 16),
                    Semantics(
                      label: l10n.authEmail,
                      textField: true,
                      child: TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.newUsername],
                        decoration: InputDecoration(labelText: l10n.authEmail),
                        validator: (value) => validateAuthEmail(value, l10n),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Semantics(
                      label: l10n.authPassword,
                      textField: true,
                      child: TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.newPassword],
                        decoration: InputDecoration(
                          labelText: l10n.authPassword,
                        ),
                        validator: (value) => validateAuthPassword(value, l10n),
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
                        validator: (value) => validateAuthPasswordConfirmation(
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
                      label: l10n.authRegisterAction,
                      icon: Icons.person_add_alt_1_rounded,
                      expand: true,
                      loading: loading,
                      onPressed: loading ? null : _submit,
                    ),
                    TextButton(
                      onPressed: () => context.push(AppRoutes.authLogin),
                      child: Text(l10n.authLoginPrompt),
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
