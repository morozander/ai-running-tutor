import { Roles } from '@core/auth/decorators/roles.decorator';
import { AuthGuard } from '@core/auth/guards/auth.guard';
import { RolesGuard } from '@core/auth/guards/roles.guard';
import { User, UserRole } from '@modules/domain/user/entities/user.entity';
import { UserService } from '@modules/domain/user/services/user.service';
import { UseGuards } from '@nestjs/common';
import { Args, ID, Query, Resolver } from '@nestjs/graphql';

@Resolver(() => User)
export class UserAdminResolver {
  constructor(private readonly userService: UserService) {}

  @Query(() => User, {
    description: 'Get a user by ID (admin only)',
  })
  @UseGuards(AuthGuard, RolesGuard)
  @Roles(UserRole.ADMIN)
  async user(@Args('id', { type: () => ID }) id: string): Promise<User> {
    return this.userService.findById(id);
  }
}
