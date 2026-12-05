import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/auth/sign_out_button.dart';
import '../../../core/widgets/form_error_text.dart';
import '../../../core/widgets/submit_button.dart';
import '../data/__generated__/report_pain_stopped.req.gql.dart';
import 'onboarding_save_controller.dart';
import 'onboarding_steps.dart';
import 'save_failure_listener.dart';

/// Takes the wizard's place while sharp pain is reported. It names no cause and
/// clears nobody to run. The router moves on a runner whose pain has stopped.
class StopScreen extends ConsumerWidget {
  const StopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Reporting that pain has stopped changes the Health step's facts.
    final report = onboardingSaveProvider(OnboardingStep.health);
    listenForRefusedStep(context, ref, OnboardingStep.health);
    final submission = ref.watch(report);
    final busy = submission.isLoading;
    final failed =
        !busy && submission.hasError && submission.error is! StepRefused;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Running Tutor'),
        actions: const [SignOutButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Stop running and see a clinician',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            const Text('You reported sharp pain.'),
            if (failed) ...[
              const SizedBox(height: 16),
              const FormErrorText(saveFailedMessage),
            ],
            const SizedBox(height: 24),
            SubmitButton(
              label: 'My pain has stopped',
              busyLabel: 'Saving',
              busy: busy,
              onPressed: () => ref
                  .read(report.notifier)
                  .save(
                    GReportPainStoppedReq(),
                    (data) => data.reportPainStopped,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
