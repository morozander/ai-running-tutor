import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Args, Mutation, Resolver } from '@nestjs/graphql';
import { GoalInput } from '../dto/goal.input';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class GoalResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Save the Goal step of onboarding' })
  @UseGuards(AuthGuard)
  async saveGoal(
    @CurrentUser() currentUser: CurrentUserPayload,
    @Args('input') input: GoalInput,
  ): Promise<Onboarding> {
    return this.onboardingService.saveStep(currentUser.userId, (profile, now) =>
      profile.saveGoal(input, now),
    );
  }
}
