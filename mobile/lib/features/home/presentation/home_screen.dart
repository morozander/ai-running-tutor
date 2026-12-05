import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/account/me_provider.dart';
import '../../../core/auth/sign_out_button.dart';

/// The home of a runner who is through onboarding, until there is a plan to
/// show. Also where a signed-in runner waits until `me` has answered: the router
/// opens no other screen before then.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Running Tutor'),
        actions: const [SignOutButton()],
      ),
      body: Center(
        child: me.when(
          skipLoadingOnRefresh: false,
          data: (user) => user == null
              ? const CircularProgressIndicator()
              : const _PlanBeingPrepared(),
          loading: () => const CircularProgressIndicator(),
          error: (_, _) =>
              _AccountError(onRetry: () => ref.invalidate(meProvider)),
        ),
      ),
    );
  }
}

class _PlanBeingPrepared extends StatelessWidget {
  const _PlanBeingPrepared();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(
              'Your plan is being prepared',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'You have finished onboarding.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _AccountError extends StatelessWidget {
  const _AccountError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          liveRegion: true,
          child: const Text('Could not load your account.'),
        ),
        const SizedBox(height: 16),
        FilledButton(onPressed: onRetry, child: const Text('Try again')),
      ],
    );
  }
}
