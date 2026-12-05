import { DomainValidationException } from '@core/exceptions/domain.exceptions';
import { registerEnumType } from '@nestjs/graphql';
import type { NamedAnswer } from './named-answer';

/** A distance a goal or a past race can name. */
export enum RaceDistance {
  FIVE_K = 'FIVE_K',
  TEN_K = 'TEN_K',
  HALF_MARATHON = 'HALF_MARATHON',
  MARATHON = 'MARATHON',
}

registerEnumType(RaceDistance, { name: 'RaceDistance', description: 'A race distance' });

/** The fastest and slowest plausible time at each distance, in seconds. Both are accepted. */
const RACE_TIME_BOUNDS: Record<RaceDistance, readonly [fastest: number, slowest: number]> = {
  [RaceDistance.FIVE_K]: [12 * 60, 90 * 60],
  [RaceDistance.TEN_K]: [26 * 60, 3 * 3600],
  [RaceDistance.HALF_MARATHON]: [57 * 60, 6 * 3600],
  [RaceDistance.MARATHON]: [2 * 3600, 8 * 3600],
};

/** `seconds` as h:mm:ss. */
function toClockTime(seconds: number): string {
  const pad = (part: number) => String(part).padStart(2, '0');
  return `${Math.floor(seconds / 3600)}:${pad(Math.floor(seconds / 60) % 60)}:${pad(seconds % 60)}`;
}

/** Refuses a time outside the bounds of its distance. `label` names the answer in the rule. */
export function assertRaceTime(
  distance: RaceDistance,
  seconds: number,
  { field, label }: NamedAnswer,
): void {
  const [fastest, slowest] = RACE_TIME_BOUNDS[distance];
  if (!Number.isInteger(seconds) || seconds < fastest || seconds > slowest) {
    throw new DomainValidationException(
      `${label} must be from ${toClockTime(fastest)} to ${toClockTime(slowest)}`,
      field,
    );
  }
}
