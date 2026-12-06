import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../core/widgets/form_error_text.dart';
import '../../../../core/widgets/submit_button.dart';
import '../../model/auth_error_message.dart';
import '../auth_navigation.dart';
import '../../model/auth_validators.dart';
import 'confirm_sign_up_controller.dart';
import '../pending_account.dart';

/// What is wrong with the code itself, if that is what failed.
String? _codeError(Object? error) => switch (error) {
  CodeMismatchException() =>
    "That code isn't right. Check it or request a new one.",
  ExpiredCodeException() => 'That code has expired. Request a new one.',
  _ => null,
};

class ConfirmSignUpScreen extends ConsumerStatefulWidget {
  const ConfirmSignUpScreen({super.key});

  @override
  ConsumerState<ConfirmSignUpScreen> createState() =>
      _ConfirmSignUpScreenState();
}

class _ConfirmSignUpScreenState extends ConsumerState<ConfirmSignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();

  /// The field is only judged from the first submit on.
  var _submitted = false;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit(PendingAccount account) async {
    setState(() => _submitted = true);
    ref.read(resendCodeControllerProvider.notifier).clearError();
    if (!_form.currentState!.validate()) return;
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final next = await ref
        .read(confirmSignUpControllerProvider.notifier)
        .submit(account, _code.text.trim());
    if (mounted) followNewAccountStep(next, router, messenger);
  }

  Future<void> _resend(PendingAccount account) async {
    final messenger = ScaffoldMessenger.of(context);
    ref.read(confirmSignUpControllerProvider.notifier).clearError();
    final sent = await ref
        .read(resendCodeControllerProvider.notifier)
        .submit(account.email);
    if (!sent || !mounted) return;
    // The old code is no use any more.
    setState(() => _submitted = false);
    _form.currentState!.reset();
    messenger.showSnackBar(
      SnackBar(content: Text('We sent a new code to ${account.email}.')),
    );
  }

  void _useDifferentEmail() {
    final router = GoRouter.of(context);
    ref.read(pendingAccountProvider.notifier).clear();
    router.go(Routes.signUp);
  }

  @override
  Widget build(BuildContext context) {
    final account = ref.watch(pendingAccountProvider);
    final confirmation = ref.watch(confirmSignUpControllerProvider);
    final resend = ref.watch(resendCodeControllerProvider);
    final confirming = confirmation.isLoading;
    final resending = resend.isLoading;
    final busy = confirming || resending;
    final confirmError = confirming ? null : confirmation.error;
    final codeError = _codeError(confirmError);
    final formError = switch ((confirmError, resending ? null : resend.error)) {
      (final error?, _) when codeError == null => authErrorMessage(
        error,
        fallback:
            "We couldn't confirm your email. Try again, or sign in if you've "
            'already confirmed it.',
      ),
      (_, final error?) => authErrorMessage(
        error,
        fallback: "We couldn't send a new code. Try again.",
      ),
      _ => null,
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm your email')),
      // The router only comes here with an account waiting; it is gone for the
      // moment between signing in and leaving.
      body: account == null
          ? null
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _form,
                autovalidateMode: _submitted
                    ? AutovalidateMode.always
                    : AutovalidateMode.disabled,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Enter the confirmation code emailed to ${account.email}',
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _code,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      decoration: const InputDecoration(
                        labelText: 'Confirmation code',
                        errorMaxLines: 2,
                      ),
                      validator: validateCode,
                      forceErrorText: codeError,
                      onChanged: (_) => ref
                          .read(confirmSignUpControllerProvider.notifier)
                          .clearError(),
                      onFieldSubmitted: (_) => _submit(account),
                    ),
                    if (formError != null) ...[
                      const SizedBox(height: 16),
                      FormErrorText(formError),
                    ],
                    const SizedBox(height: 24),
                    SubmitButton(
                      label: 'Confirm',
                      busyLabel: 'Confirming',
                      busy: confirming,
                      onPressed: resending ? null : () => _submit(account),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: busy ? null : () => _resend(account),
                      child: Text(resending ? 'Sending…' : 'Send a new code'),
                    ),
                    TextButton(
                      onPressed: busy ? null : _useDifferentEmail,
                      child: const Text('Use a different email'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
