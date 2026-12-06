import { CurrentPain } from '@modules/domain/runner-profile/entities/onboarding.enums';
import { Field, InputType } from '@nestjs/graphql';
import { Type } from 'class-transformer';
import { IsArray, IsBoolean, IsEnum, IsString } from 'class-validator';

/** The whole Health step. The limits are the runner profile's. */
@InputType()
export class HealthInput {
  @Field({ description: 'True only when the runner says they have had no injury' })
  @IsBoolean()
  noPastInjuries!: boolean;

  @Field(() => [String], { description: 'In the runner’s own words; empty when there are none' })
  @Type(() => String)
  @IsArray()
  @IsString({ each: true })
  injuries!: string[];

  @Field(() => CurrentPain)
  @IsEnum(CurrentPain)
  currentPain!: CurrentPain;
}
