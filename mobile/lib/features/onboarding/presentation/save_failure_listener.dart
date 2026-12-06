import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';

const saveFailedMessage = "We couldn't save your answer. Try again.";

/// Announces that the server refused the whole of [step], which moves the runner
/// on and takes the screen with it. To be called from `build`.
void listenForRefusedStep(
  BuildContext context,
  WidgetRef ref,
  OnboardingStep step,
) {
  ref.listen(onboardingSaveProvider(step), (_, next) {
    if (next.error case StepRefused(:final message) when !next.isLoading) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  });
}
