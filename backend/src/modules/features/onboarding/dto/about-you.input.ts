import { Field, InputType } from '@nestjs/graphql';
import { IsString } from 'class-validator';

/** The whole About you step. The limits are the runner profile's. */
@InputType()
export class AboutYouInput {
  @Field({ description: 'YYYY-MM-DD' })
  @IsString()
  dateOfBirth!: string;
}
