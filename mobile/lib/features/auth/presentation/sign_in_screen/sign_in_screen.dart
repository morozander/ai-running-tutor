import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../core/widgets/form_error_text.dart';
import '../../../../core/widgets/submit_button.dart';
import '../../model/auth_error_message.dart';
import '../../model/auth_validators.dart';
import 'sign_in_controller.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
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
    final needsCode = await ref
        .read(signInControllerProvider.notifier)
        .submit(_email.text.trim(), _password.text);
    if (needsCode && mounted) router.go(Routes.confirmSignUp);
  }

  void _edited(String _) =>
      ref.read(signInControllerProvider.notifier).clearError();

  @override
  Widget build(BuildContext context) {
    final submission = ref.watch(signInControllerProvider);
    final busy = submission.isLoading;
    final error = busy ? null : submission.error;
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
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
                  onChanged: _edited,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  autofillHints: const [AutofillHints.password],
                  decoration: const InputDecoration(labelText: 'Password'),
                  validator: validateCurrentPassword,
                  onChanged: _edited,
                  onFieldSubmitted: (_) => _submit(),
                ),
                if (error != null) ...[
                  const SizedBox(height: 16),
                  FormErrorText(signInErrorMessage(error)),
                ],
                const SizedBox(height: 24),
                SubmitButton(
                  label: 'Sign in',
                  busyLabel: 'Signing in',
                  busy: busy,
                  onPressed: _submit,
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: busy ? null : () => context.go(Routes.signUp),
                  child: const Text('Create an account'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
