import { MikroOrmModule } from '@mikro-orm/nestjs';
import { Module } from '@nestjs/common';
import { RunnerProfile } from './entities/runner-profile.entity';
import { RunnerProfileService } from './services/runner-profile.service';

/**
 * Runner Profile Domain Module
 *
 * The runner profile, its onboarding rules, and the reads of it.
 */
@Module({
  imports: [MikroOrmModule.forFeature([RunnerProfile])],
  providers: [RunnerProfileService],
  exports: [RunnerProfileService],
})
export class RunnerProfileModule {}
