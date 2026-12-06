import { DomainValidationException } from '@core/exceptions/domain.exceptions';
import { Embeddable, Property } from '@mikro-orm/core';
import { Field, ObjectType } from '@nestjs/graphql';

const MAX_INJURIES = 10;
const MAX_NAME_LENGTH = 100;
const FIELD = 'injuries';

/** The injury history as the runner states it. */
export type InjuryHistoryAnswer = { injuries: string[]; noPastInjuries: boolean };

/**
 * A runner's past injuries, in their own words. "None" is an answer of its own, so it
 * is told apart from an empty list and from no answer at all.
 *
 * These are health facts: messages name the rule, never a name given.
 */
@ObjectType()
@Embeddable()
export class InjuryHistory {
  @Field({ description: 'The runner said they have had none' })
  @Property({ type: 'boolean' })
  noPastInjuries!: boolean;

  @Field(() => [String], { description: 'Empty when there are none' })
  @Property({ type: 'json' })
  injuries!: string[];

  /** Trims the names and refuses an answer outside the limits. */
  static from({ noPastInjuries, injuries }: InjuryHistoryAnswer): InjuryHistory {
    const names = injuries.map((name) => name.trim());

    if (noPastInjuries && names.length > 0) {
      InjuryHistory.refuse('Say there are none, or name your injuries, not both');
    }
    if (!noPastInjuries && names.length === 0) {
      InjuryHistory.refuse('Name at least one injury, or say there are none');
    }
    if (names.length > MAX_INJURIES) {
      InjuryHistory.refuse(`At most ${MAX_INJURIES} injuries can be named`);
    }
    if (names.some((name) => !name)) {
      InjuryHistory.refuse('An injury name must not be empty');
    }
    if (names.some((name) => name.length > MAX_NAME_LENGTH)) {
      InjuryHistory.refuse(`An injury name must be at most ${MAX_NAME_LENGTH} characters`);
    }

    return Object.assign(new InjuryHistory(), { noPastInjuries, injuries: names });
  }

  private static refuse(rule: string): never {
    throw new DomainValidationException(rule, FIELD);
  }
}
