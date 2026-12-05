import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_repository.dart';

/// An account waiting for its emailed code. The password stays in memory only,
/// to sign in once confirmed.
typedef PendingAccount = ({String email, String password});

class PendingAccountNotifier extends Notifier<PendingAccount?> {
  @override
  PendingAccount? build() {
    // Once anyone is signed in there is nothing left to wait for.
    ref.listen(authStateProvider, (_, auth) {
      if (auth.value ?? false) state = null;
    });
    return null;
  }

  void waitFor(PendingAccount account) => state = account;

  void clear() => state = null;
}

final pendingAccountProvider =
    NotifierProvider<PendingAccountNotifier, PendingAccount?>(
      PendingAccountNotifier.new,
    );

/// Where a sign-up or confirm submission leaves the person.
enum NewAccountStep {
  /// Nowhere new to go: it failed, or signing in is already taking them home.
  none,

  /// The emailed code is next.
  confirm,

  /// The account is ready, but they have to sign in themselves.
  signIn,
}

/// The last step of creating an account. It already exists by now, so a failure
/// here only means "sign in yourself".
Future<NewAccountStep> signInNewAccount(
  AuthStateNotifier auth,
  PendingAccount account,
) async {
  try {
    final step = await auth.signIn(account.email, account.password);
    if (step == AuthStep.done) return NewAccountStep.none;
  } catch (_) {
    // Whatever went wrong, the sign-in screen is the way forward.
  }
  return NewAccountStep.signIn;
}
