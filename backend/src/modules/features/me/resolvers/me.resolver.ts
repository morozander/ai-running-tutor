import { CurrentUser, type CurrentUserPayload } from '@core/auth/decorators/current-user.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { User } from '@modules/domain/user/entities/user.entity';
import { UseGuards } from '@nestjs/common';
import { Query, Resolver } from '@nestjs/graphql';
import { MeService } from '../services/me.service';

@Resolver(() => User)
export class MeResolver {
  constructor(private readonly meService: MeService) {}

  @Query(() => User, {
    description: 'Get the currently authenticated user, creating it on first use',
  })
  @UseGuards(AuthGuard)
  async me(@CurrentUser() currentUser: CurrentUserPayload): Promise<User> {
    return this.meService.signedInUser(currentUser);
  }
}
