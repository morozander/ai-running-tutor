import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

const pastDistance = 'Past race distance';
const pastTime = 'Past race time (h:mm:ss)';
const pastDate = 'Past race date';
const cooper = 'Cooper test result (metres)';
const longRunDay = 'Long-run day';
const crossTraining = 'Access to cross-training';
const comfort = 'How your usual easy run feels';
const monitor = 'Heart-rate monitor';
const thresholdBpm = 'Lactate-threshold heart rate (bpm)';
const thresholdDate = 'Lactate-threshold date measured';
const maxBpm = 'Measured maximum heart rate (bpm)';
const maxDate = 'Maximum heart rate date measured';
const noAnswer = 'No answer';

final extrasScreen = find.widgetWithText(AppBar, 'Optional extras');

final _available = {
  'availability': availabilityReply({'MONDAY': 45, 'SATURDAY': 120}),
};

/// Every required fact given, and Finish not yet pressed.
Map<String, Object?> _atExtras([Map<String, Object?> facts = const {}]) =>
    onboardingReply('IN_PROGRESS', const [], '1990-05-17', facts);

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api, [
  Map<String, Object?> facts = const {},
]) async {
  auth.signedIn = true;
  api.onboarding = _atExtras(facts);
  await launch(tester, auth);
}

/// The API accepts the extras, which then read [facts], and Finish.
void _accept(StubApi api, [Map<String, Object?> facts = const {}]) {
  api.saveReplies.addAll([
    saved('saveExtras', _atExtras(facts)),
    saved(
      'finishOnboarding',
      onboardingReply('COMPLETE', const [], '1990-05-17', facts),
    ),
  ]);
}

/// The extras sent, once Finish has followed them.
Object? _sent(StubApi api) {
  expect(
    [for (final save in api.saves) save.$1],
    ['SaveExtras', 'FinishOnboarding'],
  );
  return (api.saves.first.$2! as Map<String, Object?>)['input'];
}

void main() {
  appTest('skips the extras with Finish, and lands on the home', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    expect(extrasScreen, findsOneWidget);
    _accept(api);

    await press(tester, 'Finish');

    expect(home, findsOneWidget);
    expect(find.text('You have finished onboarding.'), findsOneWidget);
    expect(_sent(api), <String, Object?>{});
    // The answers to the saves are enough: `me` is asked once.
    expect(api.tokens, hasLength(3));
  });

  appTest('saves every extra, then finishes', (tester, auth, api) async {
    final today = localDate(0);
    await _open(tester, auth, api, _available);
    _accept(api);

    await pick(tester, pastDistance, 'Half marathon');
    await fill(tester, pastTime, ' 1:45:30 ');
    await fill(tester, pastDate, today);
    await fill(tester, cooper, ' 2400 ');
    await pick(tester, longRunDay, 'Saturday');
    await pick(tester, crossTraining, 'No');
    await pick(tester, comfort, '5: only a few words at a time');
    await pick(tester, monitor, 'Yes');
    await fill(tester, thresholdBpm, ' 165 ');
    await fill(tester, thresholdDate, today);
    await fill(tester, maxBpm, '188');
    await fill(tester, maxDate, '2024-06-01');
    await press(tester, 'Finish');

    expect(home, findsOneWidget);
    expect(_sent(api), {
      'pastRace': {
        'distance': 'HALF_MARATHON',
        'timeSeconds': 6330,
        'date': today,
      },
      'cooperResultMetres': 2400,
      'longRunDay': 'SATURDAY',
      'hasCrossTrainingAccess': false,
      'perceivedAerobicComfort': 5,
      'hasHeartRateMonitor': true,
      'lactateThresholdHeartRate': {'bpm': 165, 'measuredOn': today},
      'measuredMaxHeartRate': {'bpm': 188, 'measuredOn': '2024-06-01'},
    });
  });

  appTest('opens at the extras for a runner who gave every required fact on '
      'the other surface, with the extras given there', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api, {
      'distanceUnit': 'KILOMETRES',
      'weeklyMinutes': 120,
      'longestEasyMinutes': 40,
      ..._available,
      ...healthReply('NONE'),
      'goalTrack': 'LONGEVITY',
      'pastRace': {
        '__typename': 'PastRace',
        'distance': 'TEN_K',
        'timeSeconds': 3305,
        'date': '2025-04-12',
      },
      'cooperResultMetres': 2400,
      'longRunDay': 'SATURDAY',
      'hasCrossTrainingAccess': true,
      'perceivedAerobicComfort': 2,
      'hasHeartRateMonitor': false,
      'lactateThresholdHeartRate': _heartRate(165, '2025-03-01'),
      'measuredMaxHeartRate': _heartRate(188, '2024-06-01'),
    });
    _accept(api);

    expect(extrasScreen, findsOneWidget);
    expect(find.text('Step 6 of 6, 0 to go'), findsOneWidget);
    expect(picked(pastDistance, '10K'), findsOneWidget);
    expect(typed(tester, pastTime), '0:55:05');
    expect(typed(tester, pastDate), '2025-04-12');
    expect(typed(tester, cooper), '2400');
    expect(picked(longRunDay, 'Saturday'), findsOneWidget);
    expect(picked(crossTraining, 'Yes'), findsOneWidget);
    expect(picked(comfort, '2'), findsOneWidget);
    expect(picked(monitor, noAnswer), findsNothing);
    expect(picked(monitor, 'No'), findsOneWidget);
    expect(typed(tester, thresholdBpm), '165');
    expect(typed(tester, thresholdDate), '2025-03-01');
    expect(typed(tester, maxBpm), '188');
    expect(typed(tester, maxDate), '2024-06-01');

    await press(tester, 'Finish');

    expect(home, findsOneWidget);
    expect(_sent(api), {
      'pastRace': {
        'distance': 'TEN_K',
        'timeSeconds': 3305,
        'date': '2025-04-12',
      },
      'cooperResultMetres': 2400,
      'longRunDay': 'SATURDAY',
      'hasCrossTrainingAccess': true,
      'perceivedAerobicComfort': 2,
      'hasHeartRateMonitor': false,
      'lactateThresholdHeartRate': {'bpm': 165, 'measuredOn': '2025-03-01'},
      'measuredMaxHeartRate': {'bpm': 188, 'measuredOn': '2024-06-01'},
    });
  });

  appTest('leaves out an answer the runner withdraws', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api, {
      ..._available,
      'longRunDay': 'MONDAY',
      'cooperResultMetres': 2400,
      'hasHeartRateMonitor': true,
    });
    _accept(api);

    await pick(tester, longRunDay, noAnswer);
    await pick(tester, monitor, noAnswer);
    await fill(tester, cooper, '');
    await press(tester, 'Finish');

    expect(_sent(api), <String, Object?>{});
  });

  appTest('offers only the available days as the long-run day', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api, _available);

    await tester.ensureVisible(dropdown(longRunDay));
    await tester.tap(dropdown(longRunDay));
    await tester.pumpAndSettle();

    for (final day in [noAnswer, 'Monday', 'Saturday']) {
      expect(find.text(day), findsAtLeast(1), reason: day);
    }
    for (final day in [
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Sunday',
    ]) {
      expect(find.text(day), findsNothing, reason: day);
    }
  });

  appTest('drops a long-run day the runner has since taken out of their '
      'availability', (tester, auth, api) async {
    await _open(tester, auth, api, {..._available, 'longRunDay': 'MONDAY'});
    final saturdayOnly = {
      'availability': availabilityReply({'SATURDAY': 120}),
    };
    api.saveReplies.add(saved('saveAvailability', _atExtras(saturdayOnly)));

    await navigate(tester, '/onboarding/availability');
    await choose(tester, 'Monday');
    await press(tester, 'Continue');
    await navigate(tester, '/onboarding/extras');

    expect(picked(longRunDay, noAnswer), findsOneWidget);
    api.saves.clear();
    _accept(api, saturdayOnly);
    await press(tester, 'Finish');

    expect(_sent(api), <String, Object?>{});
  });

  appTest('recommends a monitor to a runner without one', (
    tester,
    auth,
    api,
  ) async {
    const note =
        'We recommend a heart-rate monitor, so that your training can use '
        'heart-rate zones.';
    await _open(tester, auth, api);
    expect(find.text(note), findsNothing);

    await pick(tester, monitor, 'No');
    expect(find.text(note), findsOneWidget);

    await pick(tester, monitor, 'Yes');
    expect(find.text(note), findsNothing);
  });

  appTest('asks for nothing about biological sex or resting heart rate', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);

    expect(find.textContaining(RegExp('[Ss]ex|[Rr]esting')), findsNothing);
  });

  for (final (name, answers, label, message) in [
    (
      'a past race without its distance',
      {pastTime: '0:55:00', pastDate: '2025-04-12'},
      null,
      'Choose the race distance.',
    ),
    (
      'a past race without its time',
      {pastDate: '2025-04-12'},
      pastTime,
      'Enter your finishing time.',
    ),
    (
      'a past race without its date',
      {pastTime: '0:55:00'},
      pastDate,
      'Enter the date of the race.',
    ),
    (
      'a past race on a date that is not one',
      {pastDate: '2025-02-30'},
      pastDate,
      'Past race date must be a date as YYYY-MM-DD.',
    ),
    (
      'a past race still to come',
      {pastDate: localDate(1)},
      pastDate,
      'Past race date must be today or earlier.',
    ),
    (
      'a Cooper result too short',
      {cooper: '999'},
      cooper,
      'Cooper result must be from 1000 to 5000 m.',
    ),
    (
      'a Cooper result too long',
      {cooper: '5001'},
      cooper,
      'Cooper result must be from 1000 to 5000 m.',
    ),
    for (final (bpmField, dateField) in [
      (thresholdBpm, thresholdDate),
      (maxBpm, maxDate),
    ]) ...[
      (
        '$bpmField without its date',
        {bpmField: '165'},
        dateField,
        'Enter the date you measured it.',
      ),
      (
        '$dateField without its figure',
        {dateField: '2025-03-01'},
        bpmField,
        'Enter the heart rate.',
      ),
      (
        'a $bpmField of 99',
        {bpmField: '99'},
        bpmField,
        'Heart rate must be from 100 to 230 bpm.',
      ),
      (
        'a $bpmField of 231',
        {bpmField: '231'},
        bpmField,
        'Heart rate must be from 100 to 230 bpm.',
      ),
      (
        'a $dateField still to come',
        {dateField: localDate(1)},
        dateField,
        'The date must be today or earlier.',
      ),
      (
        'a $dateField that is not a date',
        {dateField: '1 March'},
        dateField,
        'The date must be a date as YYYY-MM-DD.',
      ),
    ],
  ]) {
    appTest('holds back $name', (tester, auth, api) async {
      await _open(tester, auth, api);

      for (final MapEntry(:key, :value) in answers.entries) {
        await fill(tester, key, value);
      }
      await press(tester, 'Finish');

      expect(
        label == null ? find.text(message) : errorBeside(label, message),
        findsOneWidget,
      );
      expect(extrasScreen, findsOneWidget);
      expect(api.saves, isEmpty);
    });
  }

  for (final (distance, time, message) in [
    ('5K', '0:11:59', 'Past race time must be from 0:12:00 to 1:30:00.'),
    ('Marathon', '8:00:01', 'Past race time must be from 2:00:00 to 8:00:00.'),
    ('10K', '55:00', 'Enter the time as h:mm:ss.'),
  ]) {
    appTest('holds back, at $distance, a past race time of $time', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await pick(tester, pastDistance, distance);
      await fill(tester, pastTime, time);
      await fill(tester, pastDate, '2025-04-12');
      await press(tester, 'Finish');

      expect(errorBeside(pastTime, message), findsOneWidget);
      expect(api.saves, isEmpty);
    });
  }

  for (final (metres, bpm) in [(1000, 100), (5000, 230)]) {
    appTest('accepts a Cooper result of $metres and heart rates of $bpm', (
      tester,
      auth,
      api,
    ) async {
      final today = localDate(0);
      await _open(tester, auth, api);
      _accept(api);

      await fill(tester, cooper, '$metres');
      await fill(tester, thresholdBpm, '$bpm');
      await fill(tester, thresholdDate, today);
      await press(tester, 'Finish');

      expect(_sent(api), {
        'cooperResultMetres': metres,
        'lactateThresholdHeartRate': {'bpm': bpm, 'measuredOn': today},
      });
    });
  }

  appTest('lets a past race be emptied again after it was held back', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    _accept(api);

    await pick(tester, pastDistance, '5K');
    await press(tester, 'Finish');
    expect(find.text('Enter your finishing time.'), findsOneWidget);

    await pick(tester, pastDistance, noAnswer);
    expect(find.text('Enter your finishing time.'), findsNothing);
    await press(tester, 'Finish');

    expect(_sent(api), <String, Object?>{});
  });

  for (final (serverField, label) in [
    ('pastRace.distance', pastDistance),
    ('pastRace.timeSeconds', pastTime),
    ('pastRace.date', pastDate),
    ('cooperResultMetres', cooper),
    ('longRunDay', longRunDay),
    ('hasCrossTrainingAccess', crossTraining),
    ('perceivedAerobicComfort', comfort),
    ('hasHeartRateMonitor', monitor),
    ('lactateThresholdHeartRate.bpm', thresholdBpm),
    ('lactateThresholdHeartRate.measuredOn', thresholdDate),
    ('measuredMaxHeartRate.bpm', maxBpm),
    ('measuredMaxHeartRate.measuredOn', maxDate),
  ]) {
    appTest('shows what the server refused of $serverField beside it, and does '
        'not finish', (tester, auth, api) async {
      await _open(tester, auth, api);
      api.saveReplies.add(
        refused(
          'DOMAIN_VALIDATION_ERROR',
          field: serverField,
          message: "The server's rule",
        ),
      );

      await press(tester, 'Finish');

      expect(
        find.descendant(
          of:
              const {
                pastDistance,
                longRunDay,
                crossTraining,
                comfort,
                monitor,
              }.contains(label)
              ? dropdown(label)
              : textField(label),
          matching: find.text("The server's rule"),
        ),
        findsOneWidget,
      );
      expect(find.text(saveFailed), findsNothing);
      expect(extrasScreen, findsOneWidget);
      expect(api.saves.single.$1, 'SaveExtras');

      await fill(tester, cooper, '2400');
      await tester.pumpAndSettle();
      expect(find.text("The server's rule"), findsNothing);
    });
  }

  appTest('says a required fact is missing, and moves to the step that needs '
      'it', (tester, auth, api) async {
    await _open(tester, auth, api);
    api
      ..saveReplies.addAll([
        saved('saveExtras', _atExtras()),
        refused('ONBOARDING_FACTS_MISSING', message: 'raw server text'),
      ])
      // What `me` says when asked again.
      ..onboarding = onboardingReply('IN_PROGRESS', [
        'AVAILABILITY',
        'GOAL_TRACK',
      ], '1990-05-17');

    await press(tester, 'Finish');

    expect(find.widgetWithText(AppBar, 'Availability'), findsOneWidget);
    expect(
      find.text('Some required answers are still missing.'),
      findsOneWidget,
    );
    expect(find.text('raw server text'), findsNothing);
    expect(home, findsNothing);
  });

  for (final (code, state, screen, message) in [
    (
      'ONBOARDING_UNDER_18',
      'UNDER_18',
      'Correct date of birth',
      'No plan is offered under 18.',
    ),
    (
      'ONBOARDING_SHARP_PAIN',
      'SHARP_PAIN',
      'Stop running and see a clinician',
      'Stop running and see a clinician.',
    ),
  ]) {
    appTest('follows the gate when Finish is refused with $code', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api
        ..saveReplies.addAll([saved('saveExtras', _atExtras()), refused(code)])
        ..onboarding = onboardingReply(state, const [], '2015-03-04');

      await press(tester, 'Finish');

      expect(find.text(message), findsOneWidget);
      expect(find.textContaining(screen), findsAtLeast(1));
      expect(extrasScreen, findsNothing);
      expect(home, findsNothing);
    });
  }

  appTest('can press Finish again when it could not be sent', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.addAll([
      saved('saveExtras', _atExtras()),
      refused('INTERNAL_SERVER_ERROR', message: 'raw server text'),
    ]);

    await press(tester, 'Finish');

    expect(find.text(saveFailed), findsOneWidget);
    expect(find.text('raw server text'), findsNothing);
    expect(extrasScreen, findsOneWidget);

    api.saves.clear();
    _accept(api);
    await press(tester, 'Finish');

    expect(home, findsOneWidget);
    expect(_sent(api), <String, Object?>{});
  });

  appTest('lands on the home when onboarding was finished elsewhere', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api
      ..saveReplies.add(refused('ONBOARDING_COMPLETE'))
      ..onboarding = onboardingReply('COMPLETE', const [], '1990-05-17');

    await press(tester, 'Finish');

    expect(home, findsOneWidget);
    expect(find.text('Onboarding is already complete.'), findsOneWidget);
  });

  appTest('shows progress until both are done, and sends neither twice', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    final gate = api.saveGate = Completer<void>();
    _accept(api);

    await tester.ensureVisible(find.text('Finish'));
    await tester.tap(find.text('Finish'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    gate.complete();
    await tester.pumpAndSettle();
    expect(home, findsOneWidget);
    expect(_sent(api), <String, Object?>{});
  });

  appTest('does not finish for a runner who goes back while saving', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    final gate = api.saveGate = Completer<void>();
    api.saveReplies.add(saved('saveExtras', _atExtras()));

    await tester.ensureVisible(find.text('Finish'));
    await tester.tap(find.text('Finish'));
    await tester.pump();
    await tester.ensureVisible(find.text('Back'));
    await tester.tap(find.text('Back'));
    // The old step stays until the page transition is over.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    gate.complete();
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Goal'), findsOneWidget);
    expect(api.saves.single.$1, 'SaveExtras');
  });

  appTest('fits a narrow phone', (tester, auth, api) async {
    tester.view
      ..physicalSize = const Size(320, 640)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _open(tester, auth, api, _available);

    await pick(tester, comfort, '5: only a few words at a time');
    await pick(tester, monitor, 'No');

    expect(tester.takeException(), isNull);
  });
}

/// A profile's heart-rate figure as the API sends it.
Map<String, Object?> _heartRate(int bpm, String measuredOn) => {
  '__typename': 'HeartRateMeasurement',
  'bpm': bpm,
  'measuredOn': measuredOn,
};
