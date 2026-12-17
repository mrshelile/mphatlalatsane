import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/auth_form_helpers.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class LoginScreen extends ConsumerStatefulWidget {
  // Keep the widget constructor style consistent with existing screens.
  // ignore: unnecessary_type_name_in_constructor
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _emailController = TextEditingController();
  late final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await AsyncValue.guard(() async {
      await ref
          .read(authControllerProvider.notifier)
          .signIn(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
      if (mounted) context.go(AppRoutes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authState = ref.watch(authControllerProvider);
    final loading = authState.isLoading;
    final errorMessage = authErrorMessage(authState, l10n);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.authSignInTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const BlanketStrip(height: 6),
          const SizedBox(height: 16),
          MphCard(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.authSignInTitle,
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
                      autofillHints: const [AutofillHints.email],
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
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      decoration: InputDecoration(labelText: l10n.authPassword),
                      validator: (value) => validateAuthPassword(value, l10n),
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
                    label: l10n.authSignInAction,
                    icon: Icons.login_rounded,
                    expand: true,
                    loading: loading,
                    onPressed: loading ? null : _submit,
                  ),
                  TextButton(
                    onPressed: () => context.push(AppRoutes.authForgotPassword),
                    child: Text(l10n.authForgotPasswordLink),
                  ),
                  TextButton(
                    onPressed: () => context.push(AppRoutes.authRegister),
                    child: Text(l10n.authRegisterPrompt),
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
