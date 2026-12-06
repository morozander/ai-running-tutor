import { Weekday } from '@modules/domain/runner-profile/entities/onboarding.enums';
import { Field, InputType, Int } from '@nestjs/graphql';
import { Type } from 'class-transformer';
import { IsArray, IsEnum, IsInt, ValidateNested } from 'class-validator';

@InputType()
export class AvailabilityDayInput {
  @Field(() => Weekday)
  @IsEnum(Weekday)
  day!: Weekday;

  @Field(() => Int)
  @IsInt()
  minutes!: number;
}

/** The whole Availability step. The limits are the runner profile's. */
@InputType()
export class AvailabilityInput {
  @Field(() => [AvailabilityDayInput])
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => AvailabilityDayInput)
  days!: AvailabilityDayInput[];
}
