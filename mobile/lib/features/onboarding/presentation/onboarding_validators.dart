// Field rules and their copy, the same as the web's schemas in
// `frontend/src/features/onboarding/schemas`, and the server's limits. Each
// returns null for a valid value.

const _earliestDateOfBirth = '1900-01-01';

final _calendarDate = RegExp(r'^\d{4}-\d{2}-\d{2}$');

/// [date] as `YYYY-MM-DD`, which compares correctly as a string.
String _toCalendarDate(DateTime date) =>
    date.toIso8601String().substring(0, 10);

/// True for a well-formed date that exists: `2001-02-29` does not.
bool _isCalendarDate(String value) {
  if (!_calendarDate.hasMatch(value)) return false;
  final date = DateTime.tryParse(value);
  return date != null && _toCalendarDate(date) == value;
}

/// "Today" is the date on the runner's own calendar.
String? validateDateOfBirth(String? value) {
  final date = value?.trim() ?? '';
  if (date.isEmpty) return 'Enter your date of birth.';
  if (!_isCalendarDate(date)) {
    return 'Date of birth must be a date as YYYY-MM-DD.';
  }
  if (date.compareTo(_earliestDateOfBirth) < 0 ||
      date.compareTo(_toCalendarDate(DateTime.now())) > 0) {
    return 'Date of birth must be from $_earliestDateOfBirth up to today.';
  }
  return null;
}
