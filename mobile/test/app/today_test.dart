import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/app_harness.dart';

/// An instant as a runner away from UTC reads it. A [DateTime] of the test's
/// own, so the two calendars differ whatever zone the machine is in.
class _Abroad extends Fake implements DateTime {
  _Abroad({required this.theirs, required this.utc});

  final DateTime theirs;
  final DateTime utc;

  @override
  DateTime toUtc() => utc;

  @override
  String toIso8601String() => theirs.toIso8601String();
}

/// Tenth of March in UTC, and already the eleventh on the runner's calendar.
final _aheadOfUtc = _Abroad(
  theirs: DateTime(2026, 3, 11, 13, 30),
  utc: DateTime.utc(2026, 3, 10, 23, 30),
);

/// Eleventh of March in UTC, and still the tenth on the runner's calendar.
final _behindUtc = _Abroad(
  theirs: DateTime(2026, 3, 10, 18),
  utc: DateTime.utc(2026, 3, 11, 5),
);

const _eleventh = '2026-03-11';
const _dateOfBirthRange = 'Date of birth must be from 1900-01-01 up to today.';

/// An app test at an instant the test chooses.
void _testAt(
  DateTime instant,
  String description,
  Future<void> Function(
    WidgetTester tester,
    FakeAuthRepository auth,
    StubApi api,
  )
  body,
) {
  appTest(
    description,
    (tester, auth, api) =>
        withClock(Clock(() => instant), () => body(tester, auth, api)),
  );
}

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api,
  Map<String, Object?> onboarding,
) async {
  auth.signedIn = true;
  api.onboarding = onboarding;
  await launch(tester, auth);
}

final _newRunner = onboardingReply('NOT_STARTED', everyRequiredFact);
final _atGoal = onboardingReply('IN_PROGRESS', ['GOAL_TRACK'], '1990-05-17');
final _atExtras = onboardingReply('IN_PROGRESS', const [], '1990-05-17');

void main() {
  // The server judges every date against the UTC calendar, so the forms do too.
  group('today, for a runner away from UTC', () {
    _testAt(
      _aheadOfUtc,
      "refuses a date of birth the server's calendar has not reached",
      (tester, auth, api) async {
        await _open(tester, auth, api, _newRunner);

        await fill(tester, 'Date of birth', _eleventh);
        await press(tester, 'Continue');

        expect(errorBeside('Date of birth', _dateOfBirthRange), findsOneWidget);
        expect(api.saves, isEmpty);
      },
    );

    _testAt(
      _behindUtc,
      'accepts a date of birth that is today in UTC and tomorrow to the runner',
      (tester, auth, api) async {
        await _open(tester, auth, api, _newRunner);
        api.saveReplies.add(refused('INTERNAL_SERVER_ERROR'));

        await fill(tester, 'Date of birth', _eleventh);
        await press(tester, 'Continue');

        expect(api.saves.single.$1, 'SaveAboutYou');
      },
    );

    _testAt(
      _aheadOfUtc,
      'accepts a goal date that is after today in UTC and today to the runner',
      (tester, auth, api) async {
        await _open(tester, auth, api, _atGoal);
        api.saveReplies.add(refused('INTERNAL_SERVER_ERROR'));

        await choose(tester, 'Finish a race');
        await choose(tester, '10K');
        await fill(tester, 'Race date (optional)', _eleventh);
        await press(tester, 'Continue');

        expect(api.saves.single.$1, 'SaveGoal');
      },
    );

    _testAt(
      _behindUtc,
      'refuses a goal date that is today in UTC and tomorrow to the runner',
      (tester, auth, api) async {
        await _open(tester, auth, api, _atGoal);

        await choose(tester, 'Finish a race');
        await choose(tester, '10K');
        await fill(tester, 'Race date (optional)', _eleventh);
        await press(tester, 'Continue');

        expect(
          errorBeside('Race date (optional)', 'Goal date must be after today.'),
          findsOneWidget,
        );
        expect(api.saves, isEmpty);
      },
    );

    _testAt(
      _aheadOfUtc,
      "refuses a measurement date the server's calendar has not reached",
      (tester, auth, api) async {
        await _open(tester, auth, api, _atExtras);

        await fill(tester, 'Measured maximum heart rate (bpm)', '190');
        await fill(tester, 'Maximum heart rate date measured', _eleventh);
        await press(tester, 'Finish');

        expect(
          errorBeside(
            'Maximum heart rate date measured',
            'The date must be today or earlier.',
          ),
          findsOneWidget,
        );
        expect(api.saves, isEmpty);
      },
    );

    _testAt(
      _behindUtc,
      'accepts a past race run today in UTC, tomorrow to the runner',
      (tester, auth, api) async {
        await _open(tester, auth, api, _atExtras);
        api.saveReplies.add(refused('INTERNAL_SERVER_ERROR'));

        await pick(tester, 'Past race distance', '10K');
        await fill(tester, 'Past race time (h:mm:ss)', '0:52:00');
        await fill(tester, 'Past race date', _eleventh);
        await press(tester, 'Finish');

        expect(api.saves.single.$1, 'SaveExtras');
      },
    );
  });
}
