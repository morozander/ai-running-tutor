import { DomainValidationException } from '@core/exceptions/domain.exceptions';
import { Embeddable, Property } from '@mikro-orm/core';
import { Field, Int, ObjectType } from '@nestjs/graphql';
import { assertUpToToday } from './calendar-date';

const MIN_BPM = 100;
const MAX_BPM = 230;

/** A heart-rate figure as the runner states it. */
export type HeartRateAnswer = { bpm: number; measuredOn: string };

/** Which answer a figure is, for refusals to name. */
type Answer = { field: string; label: string };

/**
 * A heart-rate figure the runner measured, and when.
 *
 * These are health facts: messages name the field and the rule, never the figure.
 */
@ObjectType()
@Embeddable()
export class HeartRateMeasurement {
  @Field(() => Int, { description: 'Beats per minute' })
  @Property({ type: 'integer' })
  bpm!: number;

  @Field(() => String, { description: 'YYYY-MM-DD' })
  @Property({ type: 'string' })
  measuredOn!: string;

  /** Refuses a figure outside the limits. */
  static from(
    { bpm, measuredOn }: HeartRateAnswer,
    now: Date,
    { field, label }: Answer,
  ): HeartRateMeasurement {
    if (!Number.isInteger(bpm) || bpm < MIN_BPM || bpm > MAX_BPM) {
      throw new DomainValidationException(
        `${label} must be from ${MIN_BPM} to ${MAX_BPM} bpm`,
        `${field}.bpm`,
      );
    }
    const day = measuredOn.trim();
    assertUpToToday(day, now, { field: `${field}.measuredOn`, label: `${label} date` });

    return Object.assign(new HeartRateMeasurement(), { bpm, measuredOn: day });
  }
}
