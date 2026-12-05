import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Args, Mutation, Resolver } from '@nestjs/graphql';
import { HealthInput } from '../dto/health.input';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class HealthResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Save the Health step of onboarding' })
  @UseGuards(AuthGuard)
  async saveHealth(
    @CurrentUser() currentUser: CurrentUserPayload,
    @Args('input') input: HealthInput,
  ): Promise<Onboarding> {
    return this.onboardingService.saveStep(currentUser.userId, (profile, now) =>
      profile.saveHealth(input, now),
    );
  }
}
