import 'dart:async';

import 'package:ferry/ferry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_repository.dart';
import '../graphql/client.dart';
import '__generated__/me.data.gql.dart';
import '__generated__/me.req.gql.dart';
import '__generated__/onboarding_fields.data.gql.dart';

class AccountUnavailable implements Exception {
  const AccountUnavailable();
}

/// The signed-in account and where it stands in onboarding, or null while signed
/// out. The router and the screens read it, so it is asked once per session.
/// Asking is also what creates the account's user row (ADR 0001), so it goes to
/// the network every time: an earlier session's cached answer never stands in.
class MeNotifier extends AsyncNotifier<GMeData_me?> {
  @override
  FutureOr<GMeData_me?> build() {
    final signedIn = ref.watch(
      authStateProvider.select((auth) => auth.value ?? false),
    );
    // Answered at once, so one account is never shown while the next is asked.
    if (!signedIn) return null;
    return _ask();
  }

  Future<GMeData_me> _ask() async {
    final response = await ref
        .read(graphqlClientProvider)
        .request(GMeReq((b) => b.fetchPolicy = FetchPolicy.NetworkOnly))
        .first;
    final me = response.data?.me;
    if (me == null) throw const AccountUnavailable();
    return me;
  }

  /// Takes a saved step's answer as the onboarding of [accountId], unless
  /// another account has signed in since it was sent.
  void onboardingSaved(String accountId, GOnboardingFields saved) {
    final me = state.value;
    if (me == null || me.id != accountId) return;
    state = AsyncData(
      me.rebuild(
        (b) => b.onboarding.replace(
          GMeData_me_onboarding.fromJson(saved.toJson())!,
        ),
      ),
    );
  }

  /// For when the server shows that what is held here is out of date.
  void askAgain() => ref.invalidateSelf();
}

final meProvider = AsyncNotifierProvider<MeNotifier, GMeData_me?>(
  MeNotifier.new,
  // The screen offers the retry.
  retry: (_, _) => null,
);
