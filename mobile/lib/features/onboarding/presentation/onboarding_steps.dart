import '../../../app/router.dart';
import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';

/// The wizard's steps, in their fixed order, with the required facts each asks
/// for. The server decides which are missing.
enum OnboardingStep {
  aboutYou('About you', Routes.onboardingAboutYou, {
    GMissingFact.DATE_OF_BIRTH,
  }),
  runningNow('Your running now', Routes.onboardingRunningNow, {
    GMissingFact.WEEKLY_VOLUME,
    GMissingFact.LONGEST_EASY_TIME,
  }),
  availability('Availability', Routes.onboardingAvailability, {
    GMissingFact.AVAILABILITY,
  }),
  health('Health', Routes.onboardingHealth, {
    GMissingFact.INJURY_HISTORY,
    GMissingFact.CURRENT_PAIN,
  }),
  goal('Goal', Routes.onboardingGoal, {
    GMissingFact.GOAL_TRACK,
    GMissingFact.RACE_DISTANCE,
    GMissingFact.TARGET_TIME,
  }),
  extras('Optional extras', Routes.onboardingExtras, {});

  const OnboardingStep(this.title, this.path, this.asks);

  final String title;
  final String path;
  final Set<GMissingFact> asks;

  /// Null on the first step.
  OnboardingStep? get previous => index == 0 ? null : values[index - 1];

  /// Null on the last step.
  OnboardingStep? get next =>
      index == values.length - 1 ? null : values[index + 1];

  /// The first step with a missing fact, or the last step once nothing is
  /// missing.
  static OnboardingStep resume(Iterable<GMissingFact> missing) =>
      values.firstWhere(
        (step) => missing.any(step.asks.contains),
        orElse: () => values.last,
      );
}

/// Where to send a signed-in runner who asked for [location], or null to let
/// them stay. Until onboarding is complete every screen leads to it, and
/// afterwards its screens lead home.
String? onboardingRedirect(GOnboardingFields onboarding, String location) {
  switch (onboarding.state) {
    case GOnboardingState.COMPLETE:
      return Routes.isOnboarding(location) ? Routes.home : null;
    case GOnboardingState.UNDER_18:
      return location == Routes.onboardingUnder18
          ? null
          : Routes.onboardingUnder18;
    case GOnboardingState.SHARP_PAIN:
      return location == Routes.onboardingStop ? null : Routes.onboardingStop;
    default:
      final resume = OnboardingStep.resume(onboarding.missingFacts);
      final open = OnboardingStep.values.take(resume.index + 1);
      return open.any((step) => step.path == location) ? null : resume.path;
  }
}
