// Race distances and the times run over them, as the web's `model/race.ts`, with
// the server's limits.

import '../../../core/graphql/__generated__/schema.schema.gql.dart';

typedef RaceDistanceRules = ({
  String label,
  Duration fastest,
  Duration slowest,
});

/// Each distance, shortest first, with its fastest and slowest plausible time.
/// Both are accepted.
const raceDistances = <GRaceDistance, RaceDistanceRules>{
  GRaceDistance.FIVE_K: (
    label: '5K',
    fastest: Duration(minutes: 12),
    slowest: Duration(minutes: 90),
  ),
  GRaceDistance.TEN_K: (
    label: '10K',
    fastest: Duration(minutes: 26),
    slowest: Duration(hours: 3),
  ),
  GRaceDistance.HALF_MARATHON: (
    label: 'Half marathon',
    fastest: Duration(minutes: 57),
    slowest: Duration(hours: 6),
  ),
  GRaceDistance.MARATHON: (
    label: 'Marathon',
    fastest: Duration(hours: 2),
    slowest: Duration(hours: 8),
  ),
};

final _raceTime = RegExp(r'^(\d{1,2}):([0-5]\d):([0-5]\d)$');

/// The seconds in an h:mm:ss time, or null when [value] is not one.
int? parseRaceTime(String value) {
  final match = _raceTime.firstMatch(value.trim());
  if (match == null) return null;
  final [hours, minutes, seconds] = [
    for (final part in [1, 2, 3]) int.parse(match.group(part)!),
  ];
  return hours * 3600 + minutes * 60 + seconds;
}

/// [seconds] as h:mm:ss.
String formatRaceTime(int seconds) {
  String pad(int part) => '$part'.padLeft(2, '0');
  return '${seconds ~/ 3600}:${pad(seconds ~/ 60 % 60)}:${pad(seconds % 60)}';
}

/// The rule [value] breaks as a time at [distance], if any. [label] names the
/// answer in it.
String? raceTimeProblem(String value, GRaceDistance distance, String label) {
  final seconds = parseRaceTime(value);
  if (seconds == null) return 'Enter the time as h:mm:ss.';
  final (label: _, :fastest, :slowest) = raceDistances[distance]!;
  if (seconds < fastest.inSeconds || seconds > slowest.inSeconds) {
    return '$label must be from ${formatRaceTime(fastest.inSeconds)} to '
        '${formatRaceTime(slowest.inSeconds)}.';
  }
  return null;
}
