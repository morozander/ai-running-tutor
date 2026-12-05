import { GoalTrack } from '@modules/domain/runner-profile/entities/goal-track';
import { RaceDistance } from '@modules/domain/runner-profile/entities/race-distance';
import { Field, InputType, Int } from '@nestjs/graphql';
import { IsEnum, IsInt, IsOptional, IsString } from 'class-validator';

/** The whole Goal step. The limits are the runner profile's. */
@InputType()
export class GoalInput {
  @Field(() => GoalTrack)
  @IsEnum(GoalTrack)
  goalTrack!: GoalTrack;

  @Field(() => RaceDistance, { nullable: true })
  @IsOptional()
  @IsEnum(RaceDistance)
  raceDistance?: RaceDistance | null;

  @Field(() => Int, { nullable: true })
  @IsOptional()
  @IsInt()
  targetTimeSeconds?: number | null;

  @Field(() => String, { nullable: true, description: 'YYYY-MM-DD, after today' })
  @IsOptional()
  @IsString()
  goalDate?: string | null;
}
