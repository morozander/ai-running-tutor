import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Args, Mutation, Resolver } from '@nestjs/graphql';
import { ExtrasInput } from '../dto/extras.input';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class ExtrasResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Save the Optional extras step of onboarding' })
  @UseGuards(AuthGuard)
  async saveExtras(
    @CurrentUser() currentUser: CurrentUserPayload,
    @Args('input') input: ExtrasInput,
  ): Promise<Onboarding> {
    return this.onboardingService.saveStep(currentUser.userId, (profile, now) =>
      profile.saveExtras(input, now),
    );
  }
}
