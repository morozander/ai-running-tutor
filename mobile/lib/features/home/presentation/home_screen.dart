import 'package:ferry/ferry.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/graphql/client.dart';
import '../data/__generated__/me.data.gql.dart';
import '../data/__generated__/me.req.gql.dart';

/// The signed-in account. Asking for it is also what creates the account's user
/// row (ADR 0001), so it goes to the network every time: an earlier session's
/// cached answer never stands in.
final meProvider = FutureProvider.autoDispose<GMeData_me>(
  (ref) async {
    final response = await ref
        .watch(graphqlClientProvider)
        .request(GMeReq((b) => b.fetchPolicy = FetchPolicy.NetworkOnly))
        .first;
    final me = response.data?.me;
    if (me == null) throw const AccountUnavailable();
    return me;
  },
  // The screen offers the retry.
  retry: (_, _) => null,
);

class AccountUnavailable implements Exception {
  const AccountUnavailable();
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Running Tutor'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authStateProvider.notifier).signOut(),
          ),
        ],
      ),
      body: Center(
        child: me.when(
          skipLoadingOnRefresh: false,
          data: (user) => _Account(name: user.fullName, email: user.email),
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
