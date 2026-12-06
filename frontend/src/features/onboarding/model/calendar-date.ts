/** `instant` as `YYYY-MM-DD` in UTC, the calendar the server judges dates by. */
export function toCalendarDate(instant: Date): string {
  return instant.toISOString().slice(0, 10)
}
