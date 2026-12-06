import { Weekday } from '@modules/domain/runner-profile/entities/onboarding.enums';
import { RaceDistance } from '@modules/domain/runner-profile/entities/race-distance';
import { Field, InputType, Int } from '@nestjs/graphql';
import { Type } from 'class-transformer';
import { IsBoolean, IsEnum, IsInt, IsOptional, IsString, ValidateNested } from 'class-validator';

@InputType()
export class PastRaceInput {
  @Field(() => RaceDistance)
  @IsEnum(RaceDistance)
  distance!: RaceDistance;

  @Field(() => Int)
  @IsInt()
  timeSeconds!: number;

  @Field({ description: 'YYYY-MM-DD, today or earlier' })
  @IsString()
  date!: string;
}

@InputType()
export class HeartRateInput {
  @Field(() => Int, { description: 'Beats per minute' })
  @IsInt()
  bpm!: number;

  @Field({ description: 'YYYY-MM-DD, today or earlier' })
  @IsString()
  measuredOn!: string;
}

/** The whole Optional extras step. The limits are the runner profile's. */
@InputType()
export class ExtrasInput {
  @Field(() => PastRaceInput, { nullable: true })
  @IsOptional()
  @ValidateNested()
  @Type(() => PastRaceInput)
  pastRace?: PastRaceInput | null;

  @Field(() => Int, { nullable: true })
  @IsOptional()
  @IsInt()
  cooperResultMetres?: number | null;

  @Field(() => Weekday, { nullable: true, description: 'One of the available days' })
  @IsOptional()
  @IsEnum(Weekday)
  longRunDay?: Weekday | null;

  @Field(() => Boolean, { nullable: true })
  @IsOptional()
  @IsBoolean()
  hasCrossTrainingAccess?: boolean | null;

  @Field(() => Int, { nullable: true, description: 'From 1 to 5' })
  @IsOptional()
  @IsInt()
  perceivedAerobicComfort?: number | null;

  @Field(() => Boolean, { nullable: true })
  @IsOptional()
  @IsBoolean()
  hasHeartRateMonitor?: boolean | null;

  @Field(() => HeartRateInput, { nullable: true })
  @IsOptional()
  @ValidateNested()
  @Type(() => HeartRateInput)
  lactateThresholdHeartRate?: HeartRateInput | null;

  @Field(() => HeartRateInput, { nullable: true })
  @IsOptional()
  @ValidateNested()
  @Type(() => HeartRateInput)
  measuredMaxHeartRate?: HeartRateInput | null;
}
