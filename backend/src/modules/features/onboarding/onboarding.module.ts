import { RunnerProfileModule } from '@modules/domain/runner-profile/runner-profile.module';
import { UserModule } from '@modules/domain/user/user.module';
import { Module } from '@nestjs/common';
import { AboutYouResolver } from './resolvers/about-you.resolver';
import { GoalResolver } from './resolvers/goal.resolver';
import { HealthResolver } from './resolvers/health.resolver';
import { PainStoppedResolver } from './resolvers/pain-stopped.resolver';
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
    HealthResolver,
    GoalResolver,
    PainStoppedResolver,
  ],
})
export class OnboardingModule {}
