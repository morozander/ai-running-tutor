import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { UseGuards } from '@nestjs/common';
import { Mutation, Resolver } from '@nestjs/graphql';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver()
export class PainStoppedResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  @Mutation(() => Onboarding, { description: 'Report that sharp pain has stopped' })
  @UseGuards(AuthGuard)
  async reportPainStopped(@CurrentUser() currentUser: CurrentUserPayload): Promise<Onboarding> {
    return this.onboardingService.changeProfile(currentUser.userId, (profile, now) =>
      profile.reportPainStopped(now),
    );
  }
}
