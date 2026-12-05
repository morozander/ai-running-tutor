import {
  MissingFact,
  OnboardingState,
} from '@modules/domain/runner-profile/entities/onboarding.enums';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import { Field, ObjectType } from '@nestjs/graphql';

/** An account's onboarding as its owner sees it. */
@ObjectType()
export class Onboarding {
  @Field(() => OnboardingState)
  state!: OnboardingState;

  @Field(() => [MissingFact])
  missingFacts!: MissingFact[];

  @Field(() => RunnerProfile, { nullable: true, description: 'Null while not started' })
  profile!: RunnerProfile | null;

  static of(profile: RunnerProfile | null, now: Date): Onboarding {
    return Object.assign(new Onboarding(), RunnerProfile.onboardingOf(profile, now), { profile });
  }
}
