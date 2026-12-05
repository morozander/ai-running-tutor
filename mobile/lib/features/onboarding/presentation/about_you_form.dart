import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/widgets/form_error_text.dart';
import '../../../core/widgets/submit_button.dart';
import '../data/__generated__/save_about_you.req.gql.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'onboarding_validators.dart';

/// The About you step's one question, the date of birth.
class AboutYouForm extends ConsumerStatefulWidget {
  const AboutYouForm({
    required this.onboarding,
    required this.submitLabel,
    this.onSaved,
    super.key,
  });

  final GOnboardingFields onboarding;
  final String submitLabel;
  final VoidCallback? onSaved;

  @override
  ConsumerState<AboutYouForm> createState() => _AboutYouFormState();
}

class _AboutYouFormState extends ConsumerState<AboutYouForm> {
  final _form = GlobalKey<FormState>();
  late final _dateOfBirth = TextEditingController(
    text: widget.onboarding.profile?.dateOfBirth,
  );

  /// The field is only judged from the first submit on.
  var _submitted = false;

  final _save = onboardingSaveProvider(OnboardingStep.aboutYou);

  @override
  void dispose() {
    _dateOfBirth.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate()) return;
    final saved = await ref
        .read(_save.notifier)
        .save(
          GSaveAboutYouReq(
            (b) => b..vars.input.dateOfBirth = _dateOfBirth.text.trim(),
          ),
          (data) => data.saveAboutYou,
        );
    if (saved && mounted) widget.onSaved?.call();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(_save, (_, next) {
      if (next.error case StepRefused(:final message) when !next.isLoading) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    });
    final submission = ref.watch(_save);
    final busy = submission.isLoading;
    final error = busy ? null : submission.error;
    final dateOfBirthError = switch (error) {
      FieldRefused(field: 'dateOfBirth', :final message) => message,
      _ => null,
    };
    // A refused step is announced as the runner is moved on.
    final formFailed =
        error != null && error is! StepRefused && dateOfBirthError == null;
    return Form(
      key: _form,
      autovalidateMode: _submitted
          ? AutovalidateMode.always
          : AutovalidateMode.disabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _dateOfBirth,
            keyboardType: TextInputType.datetime,
            autofillHints: const [AutofillHints.birthday],
            decoration: const InputDecoration(
              labelText: 'Date of birth',
              helperText: 'YYYY-MM-DD',
              errorMaxLines: 3,
            ),
            validator: validateDateOfBirth,
            forceErrorText: dateOfBirthError,
            onChanged: (_) => ref.read(_save.notifier).clearError(),
            onFieldSubmitted: (_) => _submit(),
          ),
          if (formFailed) ...[
            const SizedBox(height: 16),
            const FormErrorText("We couldn't save your answer. Try again."),
          ],
          const SizedBox(height: 24),
          SubmitButton(
            label: widget.submitLabel,
            busyLabel: 'Saving',
            busy: busy,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
