import { ONBOARDING_STEP, OnboardingState } from '../entities/onboarding.enums';
import { RunnerProfile } from '../entities/runner-profile.entity';

/** The cases the GraphQL seam cannot reach: a fixed clock, and steps that have no mutation. */
describe('RunnerProfile', () => {
  const bornOn = (dateOfBirth: string, now: Date) => {
    const profile = RunnerProfile.startFor('account-1');
    profile.saveAboutYou({ dateOfBirth }, now);
    return profile;
  };

  describe('onboardingState', () => {
    it.each([
      ['the day before the 18th birthday', '2008-12-05', '2026-12-04T23:59:59Z', 'UNDER_18'],
      ['the 18th birthday', '2008-12-05', '2026-12-05T00:00:00Z', 'IN_PROGRESS'],
      ['28 February, born on the 29th', '2008-02-29', '2026-02-28T12:00:00Z', 'UNDER_18'],
      ['1 March, born on 29 February', '2008-02-29', '2026-03-01T12:00:00Z', 'IN_PROGRESS'],
    ])('on %s', (_case, dateOfBirth, instant, state) => {
      const now = new Date(instant);

      expect(bornOn(dateOfBirth, now).onboardingState(now)).toBe(state);
    });

    it('leaves the under-18 state by itself once the runner turns 18', () => {
      const profile = bornOn('2008-12-05', new Date('2026-06-01T00:00:00Z'));

      expect(profile.onboardingState(new Date('2027-01-01T00:00:00Z'))).toBe(
        OnboardingState.IN_PROGRESS,
      );
    });
  });

  describe('assertAccepts', () => {
    const now = new Date('2026-12-05T12:00:00Z');

    it('accepts only About you while the runner is under 18', () => {
      const profile = bornOn('2015-01-01', now);

      expect(() => profile.assertAccepts(ONBOARDING_STEP.ABOUT_YOU, now)).not.toThrow();
      for (const step of [
        ONBOARDING_STEP.RUNNING_NOW,
        ONBOARDING_STEP.AVAILABILITY,
        ONBOARDING_STEP.HEALTH,
        ONBOARDING_STEP.GOAL,
        ONBOARDING_STEP.EXTRAS,
      ]) {
        expect(() => profile.assertAccepts(step, now)).toThrow(
          expect.objectContaining({ code: 'ONBOARDING_UNDER_18', statusCode: 422 }),
        );
      }
    });

    it('accepts every step of an adult in progress', () => {
      const profile = bornOn('1990-05-17', now);

      for (const step of Object.values(ONBOARDING_STEP)) {
        expect(() => profile.assertAccepts(step, now)).not.toThrow();
      }
    });
  });
});
