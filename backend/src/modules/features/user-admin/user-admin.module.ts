import { UserModule } from '@modules/domain/user/user.module';
import { Module } from '@nestjs/common';
import { UserAdminResolver } from './resolvers/user-admin.resolver';

/**
 * User Admin Feature Module
 *
 * What administrators can ask about other accounts.
 */
@Module({
  imports: [UserModule],
  providers: [UserAdminResolver],
})
export class UserAdminModule {}
