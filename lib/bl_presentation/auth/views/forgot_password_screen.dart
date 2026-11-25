import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mphatlalatsane/bl_presentation/auth/controllers/auth_controller.dart';
import 'package:mphatlalatsane/bl_presentation/auth/views/auth_form_helpers.dart';
import 'package:mphatlalatsane/bl_presentation/common/routing/router.dart';
import 'package:mphatlalatsane/l10n/l10n.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  // Keep the widget constructor style consistent with existing screens.
  // ignore: unnecessary_type_name_in_constructor
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _emailController = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _submitted = true);
    await AsyncValue.guard(
      () => ref
          .read(authControllerProvider.notifier)
          .sendReset(_emailController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authState = ref.watch(authControllerProvider);
    final loading = authState.isLoading;
    final errorMessage = _submitted
        ? authResetRequestErrorMessage(authState, l10n)
        : null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.authForgotPasswordTitle)),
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
                    l10n.authForgotPasswordTitle,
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
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.email],
                      decoration: InputDecoration(labelText: l10n.authEmail),
                      validator: (value) => validateAuthEmail(value, l10n),
                      onFieldSubmitted: (_) => _submit(),
                    ),
                  ),
                  if (_submitted) ...[
                    const SizedBox(height: 16),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        l10n.authResetNeutralMessage,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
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
                    label: l10n.authForgotPasswordAction,
                    icon: Icons.mark_email_unread_outlined,
                    expand: true,
                    loading: loading,
                    onPressed: loading ? null : _submit,
                  ),
                  TextButton(
                    onPressed: () => context.go(AppRoutes.authLogin),
                    child: Text(l10n.authBackToSignIn),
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
