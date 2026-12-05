import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Mutation, Resolver } from '@nestjs/graphql';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class FinishResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Press Finish, which completes onboarding' })
  @UseGuards(AuthGuard)
  async finishOnboarding(@CurrentUser() currentUser: CurrentUserPayload): Promise<Onboarding> {
    // Applied as a step is: a refused Finish saves nothing, so it creates no profile.
    return this.onboardingService.saveStep(currentUser.userId, (profile, now) =>
      profile.finish(now),
    );
  }
}
