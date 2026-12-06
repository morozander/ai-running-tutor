import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/account/me_provider.dart';
import 'onboarding_scaffold.dart';
import 'onboarding_steps.dart';
import 'step_content.dart';

/// One step in the wizard's frame: where the runner is, how far is left, and the
/// way back.
class WizardStepScreen extends ConsumerWidget {
  const WizardStepScreen({required this.step, super.key});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboarding = ref.watch(meProvider).value?.onboarding;
    final previous = step.previous;
    final total = OnboardingStep.values.length;
    final position = step.index + 1;
    final router = GoRouter.of(context);

    // The phone's back goes a step back, and leaves the app from the first.
    return PopScope(
      canPop: previous == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && previous != null) router.go(previous.path);
      },
      child: OnboardingScaffold(
        title: step.title,
        // Null only on the way out of the account.
        onboarding: onboarding,
        builder: (GOnboardingFields onboarding) => [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: position / total,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Step $position of $total, ${total - position} to go',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          StepContent(
            step: step,
            onboarding: onboarding,
            onSaved: () {
              if (step.next case final next?) router.go(next.path);
            },
          ),
          if (previous != null) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () => router.go(previous.path),
              icon: const Icon(Icons.chevron_left),
              label: const Text('Back'),
            ),
          ],
        ],
      ),
    );
  }
}
