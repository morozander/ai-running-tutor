import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

const finishARace = 'Finish a race';
const targetATime = 'Run a target time';
const keepAHabit = 'Keep a running habit';
const raceDistance = 'Race distance';
const targetTime = 'Target time (h:mm:ss)';
const raceDate = 'Race date (optional)';
const trialDate = 'Race or time-trial date (optional)';

final extrasScreen = find.widgetWithText(AppBar, 'Optional extras');
final goalScreen = find.widgetWithText(AppBar, 'Goal');

final _atGoal = onboardingReply('IN_PROGRESS', ['GOAL_TRACK'], '1990-05-17');

Map<String, Object?> _goalSaved(Map<String, Object?> goal) => saved(
  'saveGoal',
  onboardingReply('IN_PROGRESS', const [], '1990-05-17', goal),
);

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api,
) async {
  auth.signedIn = true;
  api.onboarding = _atGoal;
  await launch(tester, auth);
}

Object? _sent(StubApi api) {
  expect(api.saves.single.$1, 'SaveGoal');
  return (api.saves.single.$2! as Map<String, Object?>)['input'];
}

void main() {
  appTest('asks for nothing more of a running habit', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(_goalSaved({'goalTrack': 'LONGEVITY'}));

    await choose(tester, keepAHabit);

    expect(find.text(raceDistance), findsNothing);
    expect(find.byType(TextField), findsNothing);

    await press(tester, 'Continue');

    expect(extrasScreen, findsOneWidget);
    expect(_sent(api), {'goalTrack': 'LONGEVITY'});
  });

  appTest('saves a race to finish, whose date is optional', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(
      _goalSaved({'goalTrack': 'FINISH_LINE', 'raceDistance': 'HALF_MARATHON'}),
    );

    await choose(tester, finishARace);
    expect(textField(targetTime), findsNothing);
    expect(textField(raceDate), findsOneWidget);
    await choose(tester, 'Half marathon');
    await press(tester, 'Continue');

    expect(extrasScreen, findsOneWidget);
    expect(_sent(api), {
      'goalTrack': 'FINISH_LINE',
      'raceDistance': 'HALF_MARATHON',
    });
  });

  appTest('saves a target time in seconds with its date, and Back shows the '
      'saved goal', (tester, auth, api) async {
    final date = localDate(1);
    await _open(tester, auth, api);
    api.saveReplies.add(
      _goalSaved({
        'goalTrack': 'PERFORMANCE',
        'raceDistance': 'MARATHON',
        'targetTimeSeconds': 12605,
        'goalDate': date,
      }),
    );

    await choose(tester, targetATime);
    await choose(tester, 'Marathon');
    await fill(tester, targetTime, ' 3:30:05 ');
    await fill(tester, trialDate, date);
    await press(tester, 'Continue');

    expect(extrasScreen, findsOneWidget);
    expect(_sent(api), {
      'goalTrack': 'PERFORMANCE',
      'raceDistance': 'MARATHON',
      'targetTimeSeconds': 12605,
      'goalDate': date,
    });

    await press(tester, 'Back');

    expect(goalScreen, findsOneWidget);
    expect(typed(tester, targetTime), '3:30:05');
    expect(typed(tester, trialDate), date);
    // The saved choices are still the ones picked.
    api.saveReplies.add(_goalSaved({'goalTrack': 'PERFORMANCE'}));
    await press(tester, 'Continue');
    expect(api.saves.last.$2, api.saves.first.$2);
  });

  appTest('leaves out what a changed choice no longer uses', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(_goalSaved({'goalTrack': 'LONGEVITY'}));

    await choose(tester, targetATime);
    await choose(tester, '5K');
    await fill(tester, targetTime, '0:00:01');
    await fill(tester, trialDate, localDate(-1));
    await choose(tester, keepAHabit);
    await press(tester, 'Continue');

    expect(extrasScreen, findsOneWidget);
    expect(_sent(api), {'goalTrack': 'LONGEVITY'});
  });

  appTest('shows only the fields the chosen track uses', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    expect(find.text(raceDistance), findsNothing);
    expect(find.byType(TextField), findsNothing);

    await choose(tester, targetATime);
    expect(find.text(raceDistance), findsOneWidget);
    expect(textField(targetTime), findsOneWidget);
    expect(textField(trialDate), findsOneWidget);

    await choose(tester, finishARace);
    expect(find.text(raceDistance), findsOneWidget);
    expect(textField(targetTime), findsNothing);
    expect(textField(raceDate), findsOneWidget);
    expect(textField(trialDate), findsNothing);

    await choose(tester, keepAHabit);
    expect(find.text(raceDistance), findsNothing);
    expect(find.byType(TextField), findsNothing);
  });

  appTest('holds back a goal with nothing chosen', (tester, auth, api) async {
    await _open(tester, auth, api);

    await press(tester, 'Continue');

    expect(find.text('Choose what you want.'), findsOneWidget);
    expect(api.saves, isEmpty);
  });

  for (final (track, messages) in [
    (finishARace, ['Choose a race distance.']),
    (targetATime, ['Choose a race distance.', 'Enter your target time.']),
  ]) {
    appTest("holds back '$track' without what it needs", (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await choose(tester, track);
      await press(tester, 'Continue');

      for (final message in messages) {
        expect(find.text(message), findsOneWidget);
      }
      expect(api.saves, isEmpty);
    });
  }

  for (final (distance, time, message) in [
    ('5K', '0:11:59', 'Target time must be from 0:12:00 to 1:30:00.'),
    ('5K', '1:30:01', 'Target time must be from 0:12:00 to 1:30:00.'),
    ('10K', '0:25:59', 'Target time must be from 0:26:00 to 3:00:00.'),
    ('10K', '3:00:01', 'Target time must be from 0:26:00 to 3:00:00.'),
    (
      'Half marathon',
      '0:56:59',
      'Target time must be from 0:57:00 to 6:00:00.',
    ),
    (
      'Half marathon',
      '6:00:01',
      'Target time must be from 0:57:00 to 6:00:00.',
    ),
    ('Marathon', '1:59:59', 'Target time must be from 2:00:00 to 8:00:00.'),
    ('Marathon', '8:00:01', 'Target time must be from 2:00:00 to 8:00:00.'),
    ('10K', '45:00', 'Enter the time as h:mm:ss.'),
    ('10K', '0:60:00', 'Enter the time as h:mm:ss.'),
  ]) {
    appTest('holds back, at $distance, a target time of $time', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await choose(tester, targetATime);
      await choose(tester, distance);
      await fill(tester, targetTime, time);
      await press(tester, 'Continue');

      expect(errorBeside(targetTime, message), findsOneWidget);
      expect(api.saves, isEmpty);
    });
  }

  for (final (distance, time, seconds) in [
    ('5K', '0:12:00', 720),
    ('5K', '1:30:00', 5400),
    ('10K', '0:26:00', 1560),
    ('10K', '3:00:00', 10800),
    ('Half marathon', '0:57:00', 3420),
    ('Half marathon', '6:00:00', 21600),
    ('Marathon', '2:00:00', 7200),
    ('Marathon', '8:00:00', 28800),
  ]) {
    appTest('accepts, at $distance, a target time of $time', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api.saveReplies.add(_goalSaved({'goalTrack': 'PERFORMANCE'}));

      await choose(tester, targetATime);
      await choose(tester, distance);
      await fill(tester, targetTime, time);
      await press(tester, 'Continue');

      expect(extrasScreen, findsOneWidget);
      expect(
        (_sent(api)! as Map<String, Object?>)['targetTimeSeconds'],
        seconds,
      );
    });
  }

  for (final (name, date, message) in [
    ('today', localDate(0), 'Goal date must be after today.'),
    ('a day gone by', localDate(-1), 'Goal date must be after today.'),
    (
      'something that is not a date',
      '2030-02-30',
      'Goal date must be a date as YYYY-MM-DD.',
    ),
  ]) {
    appTest('holds back $name as a goal date', (tester, auth, api) async {
      await _open(tester, auth, api);

      await choose(tester, finishARace);
      await choose(tester, '5K');
      await fill(tester, raceDate, date);
      await press(tester, 'Continue');

      expect(errorBeside(raceDate, message), findsOneWidget);
      expect(api.saves, isEmpty);
    });
  }

  for (final (serverField, label) in [
    ('targetTimeSeconds', targetTime),
    ('goalDate', trialDate),
    ('raceDistance', null),
    ('goalTrack', null),
  ]) {
    appTest('shows what the server refused of $serverField', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api.saveReplies.add(
        refused(
          'DOMAIN_VALIDATION_ERROR',
          field: serverField,
          message: "The server's rule",
        ),
      );

      await choose(tester, targetATime);
      await choose(tester, '5K');
      await fill(tester, targetTime, '0:25:00');
      await press(tester, 'Continue');

      expect(
        label == null
            ? find.text("The server's rule")
            : errorBeside(label, "The server's rule"),
        findsOneWidget,
      );
      expect(find.text(saveFailed), findsNothing);
      expect(goalScreen, findsOneWidget);

      await choose(tester, '10K');
      expect(find.text("The server's rule"), findsNothing);
    });
  }
}
