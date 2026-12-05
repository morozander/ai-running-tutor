import { MikroOrmModule } from '@mikro-orm/nestjs';
import { Module } from '@nestjs/common';
import { AvailabilityDay } from './entities/availability-day.entity';
import { HeartRateMeasurement } from './entities/heart-rate-measurement.entity';
import { InjuryHistory } from './entities/injury-history.entity';
import { PastRace } from './entities/past-race.entity';
import { RunnerProfile } from './entities/runner-profile.entity';
import { RunnerProfileService } from './services/runner-profile.service';

/**
 * Runner Profile Domain Module
 *
 * The runner profile, its onboarding rules, and the reads of it.
 */
@Module({
  imports: [
    MikroOrmModule.forFeature([
      RunnerProfile,
      AvailabilityDay,
      InjuryHistory,
      PastRace,
      HeartRateMeasurement,
    ]),
  ],
  providers: [RunnerProfileService],
  exports: [RunnerProfileService],
})
export class RunnerProfileModule {}
