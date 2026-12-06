import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_repository.dart';
import '../clears_error.dart';
import '../pending_account.dart';

/// The state of the sign-in submission: idle, in flight or failed.
class SignInController extends AsyncNotifier<void> with ClearsError {
  @override
  FutureOr<void> build() {}

  /// True when the account still has to confirm its email.
  Future<bool> submit(String email, String password) async {
    if (state.isLoading) return false;
    final auth = ref.read(authStateProvider.notifier);
    final pending = ref.read(pendingAccountProvider.notifier);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() => auth.signIn(email, password));
    // Success redirects away, which may already have disposed this controller.
    if (!ref.mounted) return false;
    state = result;
    if (result.value != AuthStep.confirmSignUp) return false;
    pending.waitFor((email: email, password: password));
    return true;
  }
}

final signInControllerProvider =
    AsyncNotifierProvider.autoDispose<SignInController, void>(
      SignInController.new,
    );
