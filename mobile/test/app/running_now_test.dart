import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

const _beforeRunningNow = [
  'WEEKLY_VOLUME',
  'LONGEST_EASY_TIME',
  'AVAILABILITY',
  'INJURY_HISTORY',
];

const weeklyKm = 'Weekly distance (km)';
const weeklyMiles = 'Weekly distance (miles)';
const weeklyTime = 'Weekly time (minutes)';
const longest = 'Longest continuous easy time (minutes)';

final availabilityScreen = find.widgetWithText(AppBar, 'Availability');

Map<String, Object?> _afterRunningNow([
  Map<String, Object?> facts = const {},
]) => onboardingReply(
  'IN_PROGRESS',
  ['AVAILABILITY', 'INJURY_HISTORY'],
  '1990-05-17',
  {
    'distanceUnit': 'KILOMETRES',
    'weeklyDistanceMetres': 30000,
    'longestEasyMinutes': 60,
    ...facts,
  },
);

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api,
) async {
  auth.signedIn = true;
  api.onboarding = onboardingReply(
    'IN_PROGRESS',
    _beforeRunningNow,
    '1990-05-17',
  );
  await launch(tester, auth);
}

/// Picks the [choices], types the two answers and presses Continue.
Future<void> _answer(
  WidgetTester tester,
  List<String> choices,
  String volume,
  String longestEasy,
) async {
  for (final choice in choices) {
    await choose(tester, choice);
  }
  final volumeLabel = choices.contains('Time')
      ? weeklyTime
      : choices.contains('Miles')
      ? weeklyMiles
      : weeklyKm;
  await fill(tester, volumeLabel, volume);
  await fill(tester, longest, longestEasy);
  await press(tester, 'Continue');
}

void main() {
  appTest(
    'saves a weekly distance in metres with the unit, moves on, and Back shows '
    'the saved answer',
    (tester, auth, api) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveRunningNow', _afterRunningNow()));

      await _answer(tester, [], ' 30 ', '60');

      expect(availabilityScreen, findsOneWidget);
      expect(api.saves.single.$1, 'SaveRunningNow');
      expect(api.saves.single.$2, {
        'input': {
          'distanceUnit': 'KILOMETRES',
          'weeklyDistanceMetres': 30000,
          'longestEasyMinutes': 60,
        },
      });

      await press(tester, 'Back');

      expect(typed(tester, weeklyKm), '30');
      expect(typed(tester, longest), '60');
    },
  );

  appTest('sends miles as metres, and shows them as miles again', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(
      saved(
        'saveRunningNow',
        _afterRunningNow({
          'distanceUnit': 'MILES',
          'weeklyDistanceMetres': 16093,
        }),
      ),
    );

    await _answer(tester, ['Miles'], '10', '60');

    expect(api.saves.single.$2, {
      'input': {
        'distanceUnit': 'MILES',
        'weeklyDistanceMetres': 16093,
        'longestEasyMinutes': 60,
      },
    });

    await press(tester, 'Back');

    expect(typed(tester, weeklyMiles), '10');
  });

  appTest(
    'saves a weekly time instead of a distance, and zero for a runner who does '
    'not run yet',
    (tester, auth, api) async {
      await _open(tester, auth, api);
      api.saveReplies.add(
        saved(
          'saveRunningNow',
          _afterRunningNow({
            'weeklyDistanceMetres': null,
            'weeklyMinutes': 0,
            'longestEasyMinutes': 0,
          }),
        ),
      );

      await _answer(tester, ['Time'], '0', '0');

      expect(api.saves.single.$2, {
        'input': {
          'distanceUnit': 'KILOMETRES',
          'weeklyMinutes': 0,
          'longestEasyMinutes': 0,
        },
      });

      await press(tester, 'Back');

      expect(typed(tester, weeklyTime), '0');
    },
  );

  for (final (name, choices, volume, longestEasy, field, message)
      in <(String, List<String>, String, String, String, String)>[
        (
          'no weekly running',
          [],
          '',
          '30',
          weeklyKm,
          'Enter your weekly running. Zero is fine.',
        ),
        (
          'a negative distance',
          [],
          '-1',
          '30',
          weeklyKm,
          'Weekly distance must be from 0 to 300 km.',
        ),
        (
          'more than 300 km',
          [],
          '300.01',
          '30',
          weeklyKm,
          'Weekly distance must be from 0 to 300 km.',
        ),
        (
          'more than 300 km in miles',
          ['Miles'],
          '186.42',
          '30',
          weeklyMiles,
          'Weekly distance must be from 0 to 186.41 miles (300 km).',
        ),
        (
          'more than 1500 minutes',
          ['Time'],
          '1501',
          '30',
          weeklyTime,
          'Weekly time must be a whole number of minutes from 0 to 1500.',
        ),
        (
          'more minutes than any number holds',
          ['Time'],
          '99999999999999999999',
          '30',
          weeklyTime,
          'Weekly time must be a whole number of minutes from 0 to 1500.',
        ),
        (
          'no longest easy time',
          [],
          '30',
          '',
          longest,
          'Enter your longest continuous easy time. Zero is fine.',
        ),
        (
          'more than 300 minutes at once',
          [],
          '30',
          '301',
          longest,
          'Longest easy time must be a whole number of minutes from 0 to 300.',
        ),
        (
          'part of a minute',
          [],
          '30',
          '30.5',
          longest,
          'Longest easy time must be a whole number of minutes from 0 to 300.',
        ),
        (
          'a longest time over the weekly time',
          ['Time'],
          '60',
          '61',
          longest,
          'Longest easy time cannot be more than your weekly time.',
        ),
      ]) {
    appTest('holds back $name, with the rule beside the field', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await _answer(tester, choices, volume, longestEasy);

      expect(errorBeside(field, message), findsOneWidget);
      expect(api.saves, isEmpty);
    });
  }

  for (final (name, choices, volume) in <(String, List<String>, String)>[
    ('km', [], '300'),
    ('miles', ['Miles'], '186.41'),
    ('minutes', ['Time'], '1500'),
  ]) {
    appTest('accepts the most $name, with the longest easy time at 300', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveRunningNow', _afterRunningNow()));

      await _answer(tester, choices, volume, '300');

      expect(availabilityScreen, findsOneWidget);
    });
  }

  for (final (serverField, choices, label) in [
    ('weeklyDistanceMetres', <String>[], weeklyKm),
    ('weeklyMinutes', ['Time'], weeklyTime),
    ('longestEasyMinutes', <String>[], longest),
  ]) {
    appTest('shows what the server refused of $serverField beside its field', (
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

      await _answer(tester, choices, '60', '60');

      expect(errorBeside(label, "The server's rule"), findsOneWidget);
      expect(find.text(saveFailed), findsNothing);

      await fill(tester, label, '30');
      await tester.pumpAndSettle();
      expect(find.text("The server's rule"), findsNothing);
    });
  }

  appTest('says so when the save fails for another reason', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(
      refused('INTERNAL_SERVER_ERROR', message: 'secret internals'),
    );

    await _answer(tester, [], '30', '30');

    expect(find.text(saveFailed), findsOneWidget);
    expect(find.textContaining('secret'), findsNothing);
    expect(typed(tester, weeklyKm), '30');
  });
}
