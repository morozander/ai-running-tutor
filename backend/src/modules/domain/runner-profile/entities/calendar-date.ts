import { DomainValidationException } from '@core/exceptions/domain.exceptions';
import type { NamedAnswer } from './named-answer';

/**
 * Dates without a time of day, as `YYYY-MM-DD` strings, which compare correctly as
 * strings. "Today" is the date in UTC.
 */
const CALENDAR_DATE = /^\d{4}-\d{2}-\d{2}$/;

export function toCalendarDate(instant: Date): string {
  return instant.toISOString().slice(0, 10);
}

/** True for a well-formed date that exists: `2001-02-29` does not. */
export function isCalendarDate(value: string): boolean {
  if (!CALENDAR_DATE.test(value)) return false;
  const instant = new Date(`${value}T00:00:00Z`);
  return !Number.isNaN(instant.getTime()) && toCalendarDate(instant) === value;
}

/**
 * The date `years` after `date`. From 29 February it can name a day that does not
 * exist, which still sorts between 28 February and 1 March.
 */
export function addYears(date: string, years: number): string {
  return `${Number(date.slice(0, 4)) + years}${date.slice(4)}`;
}

/** Refuses anything but a date of today or earlier. `label` names the answer in the rule. */
export function assertUpToToday(value: string, now: Date, { field, label }: NamedAnswer): void {
  if (!isCalendarDate(value)) {
    throw new DomainValidationException(`${label} must be a date as YYYY-MM-DD`, field);
  }
  if (value > toCalendarDate(now)) {
    throw new DomainValidationException(`${label} must be today or earlier`, field);
  }
}
