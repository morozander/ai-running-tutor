import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/auth/auth_repository.dart';
import 'router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkingSession = ref.watch(
      authStateProvider.select((auth) => auth.isLoading),
    );
    return MaterialApp.router(
      title: 'Running Tutor',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      routerConfig: ref.watch(routerProvider),
      // No screen is built until we know who is asking, so a signed-out launch
      // never shows (or fetches for) a guarded one.
      builder: (_, child) => checkingSession
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : child!,
    );
  }
}
