import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/account/me_provider.dart';
import 'about_you_form.dart';
import 'hold_icon.dart';
import 'onboarding_scaffold.dart';

/// Offers a correction of the date of birth and nothing else. The router moves
/// an adult on.
class Under18Screen extends ConsumerWidget {
  const Under18Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OnboardingScaffold(
      title: 'Running Tutor',
      onboarding: ref.watch(meProvider).value?.onboarding,
      builder: (onboarding) => [
        const HoldIcon(Icons.cake_outlined),
        const SizedBox(height: 16),
        Text(
          'No plan is offered under 18',
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        const Text(
          'If your date of birth is wrong, correct it here.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        AboutYouForm(
          onboarding: onboarding,
          submitLabel: 'Correct date of birth',
        ),
      ],
    );
  }
}
