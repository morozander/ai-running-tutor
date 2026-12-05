import { Embeddable, Enum, Property } from '@mikro-orm/core';
import { Field, Int, ObjectType } from '@nestjs/graphql';
import { Weekday } from './onboarding.enums';

/** A day the runner can train, and how long they have on it. */
@ObjectType()
@Embeddable()
export class AvailabilityDay {
  @Field(() => Weekday)
  @Enum({ items: () => Weekday })
  day!: Weekday;

  @Field(() => Int, { description: 'The time limit of a session on this day' })
  @Property({ type: 'integer' })
  minutes!: number;

  static of(day: Weekday, minutes: number): AvailabilityDay {
    return Object.assign(new AvailabilityDay(), { day, minutes });
  }
}
