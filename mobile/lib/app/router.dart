import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/account/me_provider.dart';
import '../core/auth/auth_repository.dart';
import '../features/auth/presentation/confirm_sign_up_screen/confirm_sign_up_screen.dart';
import '../features/auth/presentation/pending_account.dart';
import '../features/auth/presentation/sign_in_screen/sign_in_screen.dart';
import '../features/auth/presentation/sign_up_screen/sign_up_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/onboarding/presentation/onboarding_steps.dart';
import '../features/onboarding/presentation/stop_screen.dart';
import '../features/onboarding/presentation/under_18_screen.dart';
import '../features/onboarding/presentation/wizard_step_screen/wizard_step_screen.dart';

abstract final class Routes {
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const confirmSignUp = '/sign-up/confirm';
  static const home = '/';
  static const onboarding = '/onboarding';
  static const onboardingAboutYou = '$onboarding/about-you';
  static const onboardingRunningNow = '$onboarding/running-now';
  static const onboardingAvailability = '$onboarding/availability';
  static const onboardingHealth = '$onboarding/health';
  static const onboardingGoal = '$onboarding/goal';
  static const onboardingExtras = '$onboarding/extras';
  static const onboardingUnder18 = '$onboarding/under-18';
  static const onboardingStop = '$onboarding/stop';

  /// Reachable while signed out, and only then.
  static const signedOutOnly = {signIn, signUp, confirmSignUp};

  static bool isOnboarding(String location) =>
      location == onboarding || location.startsWith('$onboarding/');
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) => refresh.value++);
  ref.listen(meProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authStateProvider);
      if (auth.isLoading) return null;
      final signedIn = auth.value ?? false;
      final location = state.matchedLocation;
      final signedOutOnly = Routes.signedOutOnly.contains(location);
      if (!signedIn && !signedOutOnly) return Routes.signIn;
      if (signedIn && signedOutOnly) return Routes.home;
      // Confirming needs the account that is waiting for its code.
      if (location == Routes.confirmSignUp &&
          ref.read(pendingAccountProvider) == null) {
        return Routes.signUp;
      }
      if (!signedIn) return null;
      final me = ref.read(meProvider).value;
      // Until `me` has answered, only home is open: it shows the wait and the
      // retry.
      if (me == null) return location == Routes.home ? null : Routes.home;
      return onboardingRedirect(me.onboarding, location);
    },
    routes: [
      GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
      GoRoute(path: Routes.signIn, builder: (_, _) => const SignInScreen()),
      GoRoute(path: Routes.signUp, builder: (_, _) => const SignUpScreen()),
      GoRoute(
        path: Routes.confirmSignUp,
        builder: (_, _) => const ConfirmSignUpScreen(),
      ),
      // The redirect always sends this one on, to the step that needs an answer.
      GoRoute(
        path: Routes.onboarding,
        builder: (_, _) => const SizedBox.shrink(),
      ),
      for (final step in OnboardingStep.values)
        GoRoute(
          path: step.path,
          builder: (_, _) => WizardStepScreen(key: ValueKey(step), step: step),
        ),
      GoRoute(
        path: Routes.onboardingUnder18,
        builder: (_, _) => const Under18Screen(),
      ),
      GoRoute(
        path: Routes.onboardingStop,
        builder: (_, _) => const StopScreen(),
      ),
    ],
  );
});
