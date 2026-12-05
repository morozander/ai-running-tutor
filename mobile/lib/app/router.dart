import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_repository.dart';
import '../features/auth/presentation/confirm_sign_up_screen.dart';
import '../features/auth/presentation/pending_account.dart';
import '../features/auth/presentation/sign_in_screen.dart';
import '../features/auth/presentation/sign_up_screen.dart';
import '../features/home/presentation/home_screen.dart';

abstract final class Routes {
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const confirmSignUp = '/sign-up/confirm';
  static const home = '/';

  /// Reachable while signed out, and only then.
  static const signedOutOnly = {signIn, signUp, confirmSignUp};
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authStateProvider);
      if (auth.isLoading) return null;
      final signedIn = auth.value ?? false;
      final signedOutOnly = Routes.signedOutOnly.contains(
        state.matchedLocation,
      );
      if (!signedIn && !signedOutOnly) return Routes.signIn;
      if (signedIn && signedOutOnly) return Routes.home;
      // Confirming needs the account that is waiting for its code.
      if (state.matchedLocation == Routes.confirmSignUp &&
          ref.read(pendingAccountProvider) == null) {
        return Routes.signUp;
      }
      return null;
    },
    routes: [
      GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
      GoRoute(path: Routes.signIn, builder: (_, _) => const SignInScreen()),
      GoRoute(path: Routes.signUp, builder: (_, _) => const SignUpScreen()),
      GoRoute(
        path: Routes.confirmSignUp,
        builder: (_, _) => const ConfirmSignUpScreen(),
      ),
    ],
  );
});
