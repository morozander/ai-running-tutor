import { BusinessRuleViolationException } from '@core/exceptions/domain.exceptions';
import { OnboardingState, OnboardingStep } from './onboarding.enums';

type Refusal = { code: string; rule: string; accepts: readonly OnboardingStep[] };

/** The states that hold steps back, with the steps each still accepts. */
export const ONBOARDING_REFUSALS: Partial<Record<OnboardingState, Refusal>> = {
  [OnboardingState.UNDER_18]: {
    code: 'ONBOARDING_UNDER_18',
    rule: 'No plan is offered under 18',
    accepts: [OnboardingStep.ABOUT_YOU],
  },
  [OnboardingState.SHARP_PAIN]: {
    code: 'ONBOARDING_SHARP_PAIN',
    rule: 'Onboarding waits while sharp pain is reported',
    accepts: [OnboardingStep.HEALTH, OnboardingStep.PAIN_STOPPED],
  },
  [OnboardingState.COMPLETE]: {
    code: 'ONBOARDING_COMPLETE',
    rule: 'Onboarding is already complete',
    accepts: [],
  },
};

/** A step the onboarding state does not accept. Clients tell refusals apart by `code`. */
export class OnboardingRefusedException extends BusinessRuleViolationException {
  constructor({ rule, code }: Refusal) {
    super(rule, undefined, code);
  }
}
