import 'package:material_ui/material_ui.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/auth/sign_out_button.dart';

/// The page every onboarding screen is laid out on.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    required this.title,
    required this.onboarding,
    required this.builder,
    super.key,
  });

  final String title;

  /// Null while there is no account to show.
  final GOnboardingFields? onboarding;
  final List<Widget> Function(GOnboardingFields onboarding) builder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: const [SignOutButton()]),
      body: switch (onboarding) {
        null => const Center(child: CircularProgressIndicator()),
        final onboarding => SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: builder(onboarding),
          ),
        ),
      },
    );
  }
}
