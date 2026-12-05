import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../data/__generated__/save_about_you.req.gql.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'onboarding_validators.dart';
import 'step_form.dart';

/// The About you step's one question, the date of birth.
class AboutYouForm extends StatefulWidget {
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
  State<AboutYouForm> createState() => _AboutYouFormState();
}

class _AboutYouFormState extends State<AboutYouForm> {
  late final _dateOfBirth = TextEditingController(
    text: widget.onboarding.profile?.dateOfBirth,
  );

  @override
  void dispose() {
    _dateOfBirth.dispose();
    super.dispose();
  }

  Future<bool> _send(OnboardingSaveController save) => save.save(
    GSaveAboutYouReq(
      (b) => b..vars.input.dateOfBirth = _dateOfBirth.text.trim(),
    ),
    (data) => data.saveAboutYou,
  );

  @override
  Widget build(BuildContext context) {
    return StepForm(
      step: OnboardingStep.aboutYou,
      submitLabel: widget.submitLabel,
      hasPlaceFor: (field) => field == 'dateOfBirth',
      send: _send,
      onSaved: widget.onSaved,
      questions: (fields) => [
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
          forceErrorText: fields.ruleFor('dateOfBirth'),
          onChanged: (_) => fields.changed(),
          onFieldSubmitted: (_) => fields.submit(),
        ),
      ],
    );
  }
}
