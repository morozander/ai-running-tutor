import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_repository.dart';
import 'pending_account.dart';

/// The state of the sign-up submission: idle, in flight or failed.
class SignUpController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<NewAccountStep> submit(String email, String password) async {
    if (state.isLoading) return NewAccountStep.none;
    final repository = ref.read(authRepositoryProvider);
    final auth = ref.read(authStateProvider.notifier);
    final pending = ref.read(pendingAccountProvider.notifier);
    final account = (email: email, password: password);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => repository.signUp(email, password),
    );
    if (!ref.mounted) return NewAccountStep.none;
    switch (result) {
      case AsyncData(value: AuthStep.confirmSignUp):
        state = const AsyncData(null);
        pending.waitFor(account);
        return NewAccountStep.confirm;
      case AsyncData(value: AuthStep.done):
        // Still loading: the submit stays pending until we know who is asking.
        final next = await signInNewAccount(auth, account);
        if (ref.mounted) state = const AsyncData(null);
        return next;
      default:
        state = result;
        return NewAccountStep.none;
    }
  }

  /// Forgets a failure once what caused it has been edited.
  void clearError() {
    if (state.hasError && !state.isLoading) state = const AsyncData(null);
  }
}

final signUpControllerProvider =
    AsyncNotifierProvider.autoDispose<SignUpController, void>(
      SignUpController.new,
    );
