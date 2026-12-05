import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Args, Mutation, Resolver } from '@nestjs/graphql';
import { Onboarding } from '../dto/onboarding.dto';
import { RunningNowInput } from '../dto/running-now.input';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class RunningNowResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Save the Your running now step of onboarding' })
  @UseGuards(AuthGuard)
  async saveRunningNow(
    @CurrentUser() currentUser: CurrentUserPayload,
    @Args('input') input: RunningNowInput,
  ): Promise<Onboarding> {
    return this.onboardingService.saveStep(currentUser.userId, (profile, now) =>
      profile.saveRunningNow(input, now),
    );
  }
}
