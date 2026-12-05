import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

const pickADay = 'Pick at least one day you can train.';
const limitRule = 'Give a whole number of minutes from 10 to 300.';

String limit(String day) => '$day time limit (minutes)';

final healthScreen = find.widgetWithText(AppBar, 'Health');

final _availabilitySaved = onboardingReply(
  'IN_PROGRESS',
  ['INJURY_HISTORY'],
  '1990-05-17',
  {
    'availability': availabilityReply({'TUESDAY': 45, 'SUNDAY': 120}),
  },
);

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api,
) async {
  auth.signedIn = true;
  api.onboarding = onboardingReply('IN_PROGRESS', [
    'AVAILABILITY',
    'INJURY_HISTORY',
  ], '1990-05-17');
  await launch(tester, auth);
}

bool? _ticked(WidgetTester tester, String day) => tester
    .widget<CheckboxListTile>(find.widgetWithText(CheckboxListTile, day))
    .value;

void main() {
  appTest(
    'saves the chosen days with their limits in week order, moves on, and Back '
    'shows the saved answer',
    (tester, auth, api) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveAvailability', _availabilitySaved));

      await choose(tester, 'Sunday');
      await choose(tester, 'Tuesday');
      await fill(tester, limit('Tuesday'), ' 45 ');
      await fill(tester, limit('Sunday'), '120');
      await press(tester, 'Continue');

      expect(healthScreen, findsOneWidget);
      expect(api.saves.single.$1, 'SaveAvailability');
      expect(api.saves.single.$2, {
        'input': {
          'days': [
            {'day': 'TUESDAY', 'minutes': 45},
            {'day': 'SUNDAY', 'minutes': 120},
          ],
        },
      });

      await press(tester, 'Back');

      expect(_ticked(tester, 'Tuesday'), isTrue);
      expect(_ticked(tester, 'Monday'), isFalse);
      expect(typed(tester, limit('Sunday')), '120');
      expect(textField(limit('Monday')), findsNothing);
    },
  );

  appTest('asks for at least one day, until one is picked', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);

    await press(tester, 'Continue');

    expect(find.text(pickADay), findsOneWidget);
    expect(api.saves, isEmpty);

    await choose(tester, 'Monday');

    expect(find.text(pickADay), findsNothing);
  });

  appTest('ignores the limit of a day that is no longer picked', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(saved('saveAvailability', _availabilitySaved));

    await choose(tester, 'Monday');
    await fill(tester, limit('Monday'), '5');
    await choose(tester, 'Monday');
    await choose(tester, 'Friday');
    await fill(tester, limit('Friday'), '30');
    await press(tester, 'Continue');

    expect(api.saves.single.$2, {
      'input': {
        'days': [
          {'day': 'FRIDAY', 'minutes': 30},
        ],
      },
    });
  });

  for (final value in ['', '9', '301', '30.5']) {
    appTest("holds back a time limit of '$value', beside that day", (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await choose(tester, 'Monday');
      await fill(tester, limit('Monday'), value);
      await press(tester, 'Continue');

      expect(errorBeside(limit('Monday'), limitRule), findsOneWidget);
      expect(api.saves, isEmpty);
    });
  }

  for (final value in ['10', '300']) {
    appTest('accepts a time limit of $value', (tester, auth, api) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveAvailability', _availabilitySaved));

      await choose(tester, 'Monday');
      await fill(tester, limit('Monday'), value);
      await press(tester, 'Continue');

      expect(healthScreen, findsOneWidget);
    });
  }

  appTest(
    'shows what the server refused beside the day it names by its place',
    (tester, auth, api) async {
      await _open(tester, auth, api);
      api.saveReplies.add(
        refused(
          'DOMAIN_VALIDATION_ERROR',
          field: 'days.1.minutes',
          message: "The server's rule",
        ),
      );

      await choose(tester, 'Friday');
      await choose(tester, 'Monday');
      await fill(tester, limit('Monday'), '30');
      await fill(tester, limit('Friday'), '40');
      await press(tester, 'Continue');

      expect(errorBeside(limit('Friday'), "The server's rule"), findsOneWidget);
      expect(find.text("The server's rule"), findsOneWidget);
      expect(find.text(saveFailed), findsNothing);

      await fill(tester, limit('Friday'), '45');
      await tester.pumpAndSettle();
      expect(find.text("The server's rule"), findsNothing);
    },
  );

  appTest('shows what the server refused about the days as a whole', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(
      refused(
        'DOMAIN_VALIDATION_ERROR',
        field: 'days',
        message: "The server's rule",
      ),
    );

    await choose(tester, 'Monday');
    await fill(tester, limit('Monday'), '30');
    await press(tester, 'Continue');

    expect(find.text("The server's rule"), findsOneWidget);
    expect(find.text(saveFailed), findsNothing);
  });

  appTest('says so when the server names a day that was not sent', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    api.saveReplies.add(
      refused(
        'DOMAIN_VALIDATION_ERROR',
        field: 'days.3.minutes',
        message: "The server's rule",
      ),
    );

    await choose(tester, 'Monday');
    await fill(tester, limit('Monday'), '30');
    await press(tester, 'Continue');

    expect(find.text(saveFailed), findsOneWidget);
  });
}
