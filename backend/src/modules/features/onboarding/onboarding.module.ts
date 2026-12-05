import { RunnerProfileModule } from '@modules/domain/runner-profile/runner-profile.module';
import { UserModule } from '@modules/domain/user/user.module';
import { Module } from '@nestjs/common';
import { AboutYouResolver } from './resolvers/about-you.resolver';
import { AvailabilityResolver } from './resolvers/availability.resolver';
import { ExtrasResolver } from './resolvers/extras.resolver';
import { FinishResolver } from './resolvers/finish.resolver';
import { GoalResolver } from './resolvers/goal.resolver';
import { HealthResolver } from './resolvers/health.resolver';
import { PainStoppedResolver } from './resolvers/pain-stopped.resolver';
import { RunningNowResolver } from './resolvers/running-now.resolver';
import { UserOnboardingResolver } from './resolvers/user-onboarding.resolver';
import { OnboardingService } from './services/onboarding.service';

/**
 * Onboarding Feature Module
 *
 * Every onboarding mutation, and the onboarding field on the signed-in account.
 */
@Module({
  imports: [RunnerProfileModule, UserModule],
  providers: [
    OnboardingService,
    UserOnboardingResolver,
    AboutYouResolver,
    RunningNowResolver,
    AvailabilityResolver,
    HealthResolver,
    GoalResolver,
    PainStoppedResolver,
    ExtrasResolver,
    FinishResolver,
  ],
})
export class OnboardingModule {}
