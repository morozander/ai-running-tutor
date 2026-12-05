import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_repository.dart';
import 'pending_account.dart';

/// The state of the code submission: idle, in flight or failed.
class ConfirmSignUpController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<NewAccountStep> submit(PendingAccount account, String code) async {
    if (state.isLoading) return NewAccountStep.none;
    final repository = ref.read(authRepositoryProvider);
    final auth = ref.read(authStateProvider.notifier);
    final pending = ref.read(pendingAccountProvider.notifier);
    state = const AsyncLoading();
    final confirmation = await AsyncValue.guard(
      () => repository.confirmSignUp(account.email, code),
    );
    if (!ref.mounted) return NewAccountStep.none;
    if (confirmation.hasError) {
      state = confirmation;
      return NewAccountStep.none;
    }
    final next = await signInNewAccount(auth, account);
    if (next == NewAccountStep.signIn) pending.clear();
    // Signing in redirects away, which may already have disposed this
    // controller.
    if (ref.mounted) state = const AsyncData(null);
    return next;
  }

  /// Forgets a failure once it no longer applies.
  void clearError() {
    if (state.hasError && !state.isLoading) state = const AsyncData(null);
  }
}

final confirmSignUpControllerProvider =
    AsyncNotifierProvider.autoDispose<ConfirmSignUpController, void>(
      ConfirmSignUpController.new,
    );

/// The state of a request for a new code: idle, in flight or failed.
class ResendCodeController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// True once a new code is on its way.
  Future<bool> submit(String email) async {
    if (state.isLoading) return false;
    final repository = ref.read(authRepositoryProvider);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => repository.resendSignUpCode(email),
    );
    if (!ref.mounted) return false;
    state = result;
    return !result.hasError;
  }

  void clearError() {
    if (state.hasError && !state.isLoading) state = const AsyncData(null);
  }
}

final resendCodeControllerProvider =
    AsyncNotifierProvider.autoDispose<ResendCodeController, void>(
      ResendCodeController.new,
    );
