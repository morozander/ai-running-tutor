import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { UnauthorizedOperationException } from '@core/exceptions/domain.exceptions';
import { User } from '@modules/domain/user/entities/user.entity';
import { Parent, ResolveField, Resolver } from '@nestjs/graphql';
import { Onboarding } from '../dto/onboarding.dto';
import { OnboardingService } from '../services/onboarding.service';

@Resolver(() => User)
export class UserOnboardingResolver {
  constructor(private readonly onboardingService: OnboardingService) {}

  /**
   * `User` is also what an admin's `user(id)` answers with, and these are health
   * facts: only their owner reads them. The query's guard has set the caller.
   */
  @ResolveField(() => Onboarding, { description: 'Readable by the account itself only' })
  async onboarding(
    @Parent() user: User,
    @CurrentUser() caller: CurrentUserPayload | undefined,
  ): Promise<Onboarding> {
    if (caller?.userId !== user.id) {
      throw new UnauthorizedOperationException("read another account's onboarding");
    }
    return this.onboardingService.onboardingOf(user.id);
  }
}
