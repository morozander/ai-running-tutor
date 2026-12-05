import { UserModule } from '@modules/domain/user/user.module';
import { Module } from '@nestjs/common';
import { MeResolver } from './resolvers/me.resolver';
import { MeService } from './services/me.service';

/**
 * Me Feature Module
 *
 * The signed-in account asking who it is. The first such request creates its
 * user row (ADR 0001).
 */
@Module({
  imports: [UserModule],
  providers: [MeService, MeResolver],
})
export class MeModule {}
