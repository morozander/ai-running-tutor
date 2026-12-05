import { Embeddable, Enum, Property } from '@mikro-orm/core';
import { Field, Int, ObjectType } from '@nestjs/graphql';
import { assertUpToToday } from './calendar-date';
import { assertRaceTime, RaceDistance } from './race-distance';

const FIELD = 'pastRace';

/** A race result as the runner states it. */
export type PastRaceAnswer = { date: string; distance: RaceDistance; timeSeconds: number };

/** A race the runner has run. A fact about them: messages name the rule, never a value. */
@ObjectType()
@Embeddable()
export class PastRace {
  @Field(() => RaceDistance)
  @Enum({ items: () => RaceDistance })
  distance!: RaceDistance;

  @Field(() => Int)
  @Property({ type: 'integer' })
  timeSeconds!: number;

  @Field(() => String, { description: 'YYYY-MM-DD' })
  @Property({ type: 'string' })
  date!: string;

  /** Refuses a race outside the limits. */
  static from({ distance, timeSeconds, date }: PastRaceAnswer, now: Date): PastRace {
    assertRaceTime(distance, timeSeconds, {
      field: `${FIELD}.timeSeconds`,
      label: 'Past race time',
    });
    const day = date.trim();
    assertUpToToday(day, now, { field: `${FIELD}.date`, label: 'Past race date' });

    return Object.assign(new PastRace(), { distance, timeSeconds, date: day });
  }
}
