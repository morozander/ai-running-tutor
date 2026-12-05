import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../data/__generated__/finish_onboarding.req.gql.dart';
import '../data/__generated__/save_extras.req.gql.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'step_form.dart';

/// The optional facts, and Finish.
class ExtrasForm extends StatefulWidget {
  const ExtrasForm({required this.onboarding, super.key});

  final GOnboardingFields onboarding;

  @override
  State<ExtrasForm> createState() => _ExtrasFormState();
}

class _ExtrasFormState extends State<ExtrasForm> {
  /// The answers are saved first, since no step is accepted after Finish.
  Future<bool> _send(OnboardingSaveController save) async {
    final saved = await save.save(GSaveExtrasReq(), (data) => data.saveExtras);
    // A runner who left the step meanwhile has not asked to finish from here.
    if (!saved || !mounted) return false;
    return save.save(GFinishOnboardingReq(), (data) => data.finishOnboarding);
  }

  @override
  Widget build(BuildContext context) {
    return StepForm(
      step: OnboardingStep.extras,
      submitLabel: 'Finish',
      hasPlaceFor: (field) => false,
      send: _send,
      questions: (fields) => const [
        Text(
          'Everything here is optional. Leave blank what you would rather skip.',
        ),
      ],
    );
  }
}
