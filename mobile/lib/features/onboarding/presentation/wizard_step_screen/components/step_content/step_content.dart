import 'package:material_ui/material_ui.dart';

import '../../../../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../about_you_form.dart';
import 'components/availability_form.dart';
import 'components/extras_form/extras_form.dart';
import 'components/goal_form.dart';
import 'components/health_form/health_form.dart';
import '../../../onboarding_steps.dart';
import 'components/running_now_form.dart';

/// What each step shows inside the wizard's frame. A step's form calls [onSaved]
/// once the server has accepted its answers.
class StepContent extends StatelessWidget {
  const StepContent({
    required this.step,
    required this.onboarding,
    required this.onSaved,
    super.key,
  });

  final OnboardingStep step;
  final GOnboardingFields onboarding;
  final VoidCallback onSaved;

  @override
  Widget build(BuildContext context) {
    return switch (step) {
      OnboardingStep.aboutYou => AboutYouForm(
        onboarding: onboarding,
        submitLabel: 'Continue',
        onSaved: onSaved,
      ),
      OnboardingStep.runningNow => RunningNowForm(
        onboarding: onboarding,
        onSaved: onSaved,
      ),
      OnboardingStep.availability => AvailabilityForm(
        onboarding: onboarding,
        onSaved: onSaved,
      ),
      OnboardingStep.health => HealthForm(
        onboarding: onboarding,
        onSaved: onSaved,
      ),
      OnboardingStep.goal => GoalForm(onboarding: onboarding, onSaved: onSaved),
      // Finishing makes onboarding complete, and the router then leads home.
      OnboardingStep.extras => ExtrasForm(onboarding: onboarding),
    };
  }
}
