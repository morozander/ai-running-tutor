import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/account/me_provider.dart';
import '../../../core/auth/sign_out_button.dart';

/// Also where a signed-in runner waits until `me` has answered: the router opens
/// no other screen before then.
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
              : _Account(name: user.fullName, email: user.email),
          loading: () => const CircularProgressIndicator(),
          error: (_, _) =>
              _AccountError(onRetry: () => ref.invalidate(meProvider)),
        ),
      ),
    );
  }
}

class _Account extends StatelessWidget {
  const _Account({required this.name, required this.email});

  /// Empty for accounts created with an email only.
  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name.isEmpty ? 'Hello' : 'Hello, $name',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(email),
      ],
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
