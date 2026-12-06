import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Args, Mutation, Resolver } from '@nestjs/graphql';
import { AvailabilityInput } from '../dto/availability.input';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class AvailabilityResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Save the Availability step of onboarding' })
  @UseGuards(AuthGuard)
  async saveAvailability(
    @CurrentUser() currentUser: CurrentUserPayload,
    @Args('input') input: AvailabilityInput,
  ): Promise<Onboarding> {
    return this.onboardingService.saveStep(currentUser.userId, (profile, now) =>
      profile.saveAvailability(input, now),
    );
  }
}
