import { DistanceUnit } from '@modules/domain/runner-profile/entities/onboarding.enums';
import { Field, InputType, Int } from '@nestjs/graphql';
import { IsEnum, IsInt, IsOptional } from 'class-validator';

/** The whole Your running now step. The limits are the runner profile's. */
@InputType()
export class RunningNowInput {
  @Field(() => DistanceUnit)
  @IsEnum(DistanceUnit)
  distanceUnit!: DistanceUnit;

  @Field(() => Int, { nullable: true, description: 'Give this or weeklyMinutes' })
  @IsOptional()
  @IsInt()
  weeklyDistanceMetres?: number | null;

  @Field(() => Int, { nullable: true, description: 'Give this or weeklyDistanceMetres' })
  @IsOptional()
  @IsInt()
  weeklyMinutes?: number | null;

  @Field(() => Int)
  @IsInt()
  longestEasyMinutes!: number;
}
