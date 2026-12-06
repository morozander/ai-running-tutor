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
import 'sign_up_controller.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  /// Fields are only judged from the first submit on.
  var _submitted = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate()) return;
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final next = await ref
        .read(signUpControllerProvider.notifier)
        .submit(_email.text.trim(), _password.text);
    if (mounted) followNewAccountStep(next, router, messenger);
  }

  void _edited(String _) =>
      ref.read(signUpControllerProvider.notifier).clearError();

  @override
  Widget build(BuildContext context) {
    final submission = ref.watch(signUpControllerProvider);
    final busy = submission.isLoading;
    final error = busy ? null : submission.error;
    final emailError = error is UsernameExistsException
        ? 'An account with this email already exists. Sign in instead.'
        : null;
    final passwordError = error is InvalidPasswordException
        ? "This password doesn't meet the rules."
        : null;
    final formError =
        error == null || emailError != null || passwordError != null
        ? null
        : authErrorMessage(
            error,
            fallback: "We couldn't create your account. Try again.",
          );
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _form,
          autovalidateMode: _submitted
              ? AutovalidateMode.always
              : AutovalidateMode.disabled,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    errorMaxLines: 2,
                  ),
                  validator: validateEmail,
                  forceErrorText: emailError,
                  onChanged: _edited,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  autofillHints: const [AutofillHints.newPassword],
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    helperText: passwordRule,
                    helperMaxLines: 3,
                  ),
                  validator: validateNewPassword,
                  forceErrorText: passwordError,
                  onChanged: _edited,
                  onFieldSubmitted: (_) => _submit(),
                ),
                if (formError != null) ...[
                  const SizedBox(height: 16),
                  FormErrorText(formError),
                ],
                const SizedBox(height: 24),
                SubmitButton(
                  label: 'Sign up',
                  busyLabel: 'Creating account',
                  busy: busy,
                  onPressed: _submit,
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: busy ? null : () => context.go(Routes.signIn),
                  child: const Text('I already have an account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
