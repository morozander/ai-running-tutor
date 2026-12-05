// Field rules and their copy, the same as the web's schemas in
// `frontend/src/features/onboarding/schemas`, and the server's limits. Each
// returns null for a valid value.

import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import 'distance.dart';
import 'race.dart';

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

const _maxWeeklyDistanceMetres = 300000;
const _maxWeeklyMinutes = 1500;
const _maxLongestEasyMinutes = 300;

final _wholeNumber = RegExp(r'^\d+$');
final _decimalNumber = RegExp(r'^\d+(\.\d+)?$');

/// The whole number [value] spells in digits alone, if it is from [min] to
/// [max].
int? _wholeNumberWithin(String value, int min, int max) {
  final digits = value.trim();
  if (!_wholeNumber.hasMatch(digits)) return null;
  final number = int.tryParse(digits);
  return number == null || number < min || number > max ? null : number;
}

bool _isAcceptedDistance(String value, GDistanceUnit unit) {
  final typed = value.trim();
  if (!_decimalNumber.hasMatch(typed)) return false;
  final distance = double.parse(typed);
  return distance <= _maxWeeklyDistanceMetres &&
      toMetres(distance, unit) <= _maxWeeklyDistanceMetres;
}

/// Weekly running, as minutes when [isTimed] and as a distance in [unit]
/// otherwise.
String? validateWeeklyVolume(
  String? value, {
  required bool isTimed,
  required GDistanceUnit unit,
}) {
  final volume = value?.trim() ?? '';
  if (volume.isEmpty) return 'Enter your weekly running. Zero is fine.';
  if (isTimed) {
    return _wholeNumberWithin(volume, 0, _maxWeeklyMinutes) == null
        ? 'Weekly time must be a whole number of minutes from 0 to '
              '$_maxWeeklyMinutes.'
        : null;
  }
  if (_isAcceptedDistance(volume, unit)) return null;
  return unit == GDistanceUnit.MILES
      ? 'Weekly distance must be from 0 to 186.41 miles (300 km).'
      : 'Weekly distance must be from 0 to 300 km.';
}

/// [weeklyMinutes] is what was typed as the weekly time, or null when weekly
/// running is given as a distance.
String? validateLongestEasyMinutes(String? value, {String? weeklyMinutes}) {
  final typed = value?.trim() ?? '';
  if (typed.isEmpty) {
    return 'Enter your longest continuous easy time. Zero is fine.';
  }
  final minutes = _wholeNumberWithin(typed, 0, _maxLongestEasyMinutes);
  if (minutes == null) {
    return 'Longest easy time must be a whole number of minutes from 0 to '
        '$_maxLongestEasyMinutes.';
  }
  final weekly = weeklyMinutes == null
      ? null
      : _wholeNumberWithin(weeklyMinutes, 0, _maxWeeklyMinutes);
  if (weekly != null && minutes > weekly) {
    return 'Longest easy time cannot be more than your weekly time.';
  }
  return null;
}

const _minDayMinutes = 10;
const _maxDayMinutes = 300;

/// The time limit of one training day.
String? validateDayMinutes(String? value) =>
    _wholeNumberWithin(value ?? '', _minDayMinutes, _maxDayMinutes) == null
    ? 'Give a whole number of minutes from $_minDayMinutes to $_maxDayMinutes.'
    : null;

const maxInjuries = 10;
const _maxInjuryNameLength = 100;

String? validateInjuryName(String? value) {
  final name = value?.trim() ?? '';
  if (name.isEmpty) return 'Enter the injury, or remove it.';
  if (name.length > _maxInjuryNameLength) {
    return 'Use at most $_maxInjuryNameLength characters.';
  }
  return null;
}

/// The target time as typed, judged against [distance] once one is chosen.
String? validateTargetTime(String? value, GRaceDistance? distance) {
  final time = value?.trim() ?? '';
  if (time.isEmpty) return 'Enter your target time.';
  return distance == null
      ? null
      : raceTimeProblem(time, distance, 'Target time');
}

/// The goal date, which may be left empty.
String? validateGoalDate(String? value) {
  final date = value?.trim() ?? '';
  if (date.isEmpty) return null;
  if (!_isCalendarDate(date)) return 'Goal date must be a date as YYYY-MM-DD.';
  if (date.compareTo(_toCalendarDate(DateTime.now())) <= 0) {
    return 'Goal date must be after today.';
  }
  return null;
}
