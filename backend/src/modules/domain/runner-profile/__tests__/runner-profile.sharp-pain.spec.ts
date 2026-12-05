import { CurrentPain, ONBOARDING_STEP } from '../entities/onboarding.enums';
import { RunnerProfile } from '../entities/runner-profile.entity';

/** The GraphQL seam cannot reach the refusal of steps that have no mutation. */
describe('RunnerProfile with sharp pain', () => {
  it('accepts only the Health step and "my pain has stopped"', () => {
    const now = new Date('2026-12-05T12:00:00Z');
    const profile = RunnerProfile.startFor('account-1');
    profile.saveHealth({ noPastInjuries: true, injuries: [], currentPain: CurrentPain.SHARP }, now);

    expect(() => profile.assertAccepts(ONBOARDING_STEP.HEALTH, now)).not.toThrow();
    expect(() => profile.assertAccepts(ONBOARDING_STEP.PAIN_STOPPED, now)).not.toThrow();
    for (const step of [
      ONBOARDING_STEP.ABOUT_YOU,
      ONBOARDING_STEP.RUNNING_NOW,
      ONBOARDING_STEP.AVAILABILITY,
      ONBOARDING_STEP.GOAL,
      ONBOARDING_STEP.EXTRAS,
    ]) {
      expect(() => profile.assertAccepts(step, now)).toThrow(
        expect.objectContaining({ code: 'ONBOARDING_SHARP_PAIN', statusCode: 422 }),
      );
    }
  });
});
