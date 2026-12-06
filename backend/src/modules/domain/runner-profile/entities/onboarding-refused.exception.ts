import { BusinessRuleViolationException } from '@core/exceptions/domain.exceptions';
import { ONBOARDING_STEP, OnboardingState, type OnboardingStep } from './onboarding.enums';

type Refusal = { code: string; rule: string; accepts: readonly OnboardingStep[] };

/** The states that hold steps back, with the steps each still accepts. */
export const ONBOARDING_REFUSALS: Partial<Record<OnboardingState, Refusal>> = {
  [OnboardingState.UNDER_18]: {
    code: 'ONBOARDING_UNDER_18',
    rule: 'No plan is offered under 18',
    accepts: [ONBOARDING_STEP.ABOUT_YOU],
  },
  [OnboardingState.SHARP_PAIN]: {
    code: 'ONBOARDING_SHARP_PAIN',
    rule: 'Onboarding waits while sharp pain is reported',
    accepts: [ONBOARDING_STEP.HEALTH, ONBOARDING_STEP.PAIN_STOPPED],
  },
  [OnboardingState.COMPLETE]: {
    code: 'ONBOARDING_COMPLETE',
    rule: 'Onboarding is already complete',
    // Finish changes nothing by then, and a client whose answer was lost sends it again.
    accepts: [ONBOARDING_STEP.FINISH],
  },
};

/** What Finish is told while a required fact is missing. */
export const FACTS_MISSING_REFUSAL = {
  code: 'ONBOARDING_FACTS_MISSING',
  rule: 'Onboarding cannot be finished while a required fact is missing',
};

/** A step the onboarding state does not accept. Clients tell refusals apart by `code`. */
export class OnboardingRefusedException extends BusinessRuleViolationException {
  constructor({ rule, code }: Pick<Refusal, 'rule' | 'code'>) {
    super(rule, undefined, code);
  }
}
