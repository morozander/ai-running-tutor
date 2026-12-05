import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_repository.dart';

/// The state of the sign-in submission: idle, in flight or failed.
class SignInController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> submit(String email, String password) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref.read(authStateProvider.notifier).signIn(email, password),
    );
    // Success redirects away, which may already have disposed this controller.
    if (ref.mounted) state = result;
  }
}

final signInControllerProvider =
    AsyncNotifierProvider.autoDispose<SignInController, void>(
      SignInController.new,
    );
