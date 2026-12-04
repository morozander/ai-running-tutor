import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/graphql/client.dart';
import '../data/__generated__/me.data.gql.dart';
import '../data/__generated__/me.req.gql.dart';

final meProvider = FutureProvider.autoDispose<GMeData_me>((ref) async {
  final response = await ref
      .watch(graphqlClientProvider)
      .request(GMeReq())
      .first;
  final me = response.data?.me;
  if (me == null) {
    throw StateError(
      response.linkException?.toString() ?? 'Could not load profile',
    );
  }
  return me;
});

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
          data: (user) => Text('Hello, ${user.fullName}'),
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text('$e'),
        ),
      ),
    );
  }
}
