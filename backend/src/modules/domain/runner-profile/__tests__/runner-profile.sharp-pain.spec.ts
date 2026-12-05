import { CurrentPain, OnboardingStep } from '../entities/onboarding.enums';
import { RunnerProfile } from '../entities/runner-profile.entity';

/** The GraphQL seam cannot reach the refusal of steps that have no mutation. */
describe('RunnerProfile with sharp pain', () => {
  it('accepts only the Health step and "my pain has stopped"', () => {
    const now = new Date('2026-12-05T12:00:00Z');
    const profile = RunnerProfile.startFor('account-1');
    profile.saveHealth({ noPastInjuries: true, injuries: [], currentPain: CurrentPain.SHARP }, now);

    expect(() => profile.assertAccepts(OnboardingStep.HEALTH, now)).not.toThrow();
    expect(() => profile.assertAccepts(OnboardingStep.PAIN_STOPPED, now)).not.toThrow();
    for (const step of [
      OnboardingStep.ABOUT_YOU,
      OnboardingStep.RUNNING_NOW,
      OnboardingStep.AVAILABILITY,
      OnboardingStep.GOAL,
      OnboardingStep.EXTRAS,
    ]) {
      expect(() => profile.assertAccepts(step, now)).toThrow(
        expect.objectContaining({ code: 'ONBOARDING_SHARP_PAIN', statusCode: 422 }),
      );
    }
  });
});
