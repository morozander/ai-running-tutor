import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

final aboutYouScreen = find.widgetWithText(AppBar, 'About you');

final newRunner = onboardingReply('NOT_STARTED', everyRequiredFact);

final afterAboutYou = everyRequiredFact.sublist(1);
final aboutYouSaved = onboardingReply(
  'IN_PROGRESS',
  afterAboutYou,
  '1990-05-17',
);
final minor = onboardingReply('UNDER_18', afterAboutYou, '2015-03-04');

final runningNowScreen = find.widgetWithText(AppBar, 'Your running now');
final dateOfBirthField = find.widgetWithText(TextField, 'Date of birth');

const dateOfBirthRange = 'Date of birth must be from 1900-01-01 up to today.';
const saveFailed = "We couldn't save your answer. Try again.";

/// `days` from today, on the runner's own calendar.
String localDate(int days) {
  final now = DateTime.now();
  final date = DateTime(now.year, now.month, now.day + days);
  return date.toIso8601String().substring(0, 10);
}

Finder fieldError(String message) =>
    find.descendant(of: dateOfBirthField, matching: find.text(message));

/// A new runner on About you who has typed [dateOfBirth] and pressed Continue.
Future<void> giveDateOfBirth(
  WidgetTester tester,
  FakeAuthRepository auth,
  String dateOfBirth,
) async {
  auth.signedIn = true;
  await launch(tester, auth);
  await fill(tester, 'Date of birth', dateOfBirth);
  await press(tester, 'Continue');
}

void main() {
  group('the onboarding gate', () {
    appTest('takes a runner who has just signed in to onboarding', (
      tester,
      auth,
      api,
    ) async {
      api.onboarding = newRunner;
      await launch(tester, auth);
      await submitSignIn(tester);

      expect(aboutYouScreen, findsOneWidget);
      expect(api.tokens, ['id-token']);
    });

    for (final location in [
      '/',
      '/sign-in',
      '/onboarding',
      '/onboarding/under-18',
      '/onboarding/stop',
    ]) {
      appTest('sends a new runner from $location to the first step', (
        tester,
        auth,
        api,
      ) async {
        auth.signedIn = true;
        api.onboarding = newRunner;
        await launch(tester, auth);

        await navigate(tester, location);

        expect(aboutYouScreen, findsOneWidget);
      });
    }

    for (final location in [
      '/onboarding',
      '/onboarding/about-you',
      '/onboarding/extras',
      '/onboarding/under-18',
      '/onboarding/stop',
    ]) {
      appTest('sends a runner who finished from $location to the home', (
        tester,
        auth,
        api,
      ) async {
        auth.signedIn = true;
        await launch(tester, auth);

        await navigate(tester, location);

        expect(find.text('Hello, Ada Runner'), findsOneWidget);
      });
    }

    appTest('shows nothing guarded until it can ask, and asks again', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api
        ..onboarding = newRunner
        ..offline = true;
      await launch(tester, auth);

      await navigate(tester, '/onboarding/about-you');
      expect(find.text('Could not load your account.'), findsOneWidget);
      expect(aboutYouScreen, findsNothing);

      api.offline = false;
      await press(tester, 'Try again');

      expect(aboutYouScreen, findsOneWidget);
    });

    appTest('holds a runner with sharp pain at the stop message', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api.onboarding = onboardingReply('SHARP_PAIN', [
        'GOAL_TRACK',
      ], '1990-05-17');
      await launch(tester, auth);

      for (final location in ['/', '/onboarding/goal']) {
        await navigate(tester, location);
        expect(
          find.text('Stop running and see a clinician'),
          findsOneWidget,
          reason: location,
        );
        expect(find.textContaining('Step '), findsNothing);
      }
    });

    appTest("asks again for the next account's onboarding", (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api.onboarding = newRunner;
      await launch(tester, auth);
      await signOut(tester);

      api.onboarding = onboardingReply('COMPLETE', const [], '1990-05-17');
      await submitSignIn(tester);

      expect(find.text('Hello, Ada Runner'), findsOneWidget);
    });
  });

  group('the wizard', () {
    for (final (missing, title, position) in [
      (everyRequiredFact, 'About you', 'Step 1 of 6, 5 to go'),
      (
        ['WEEKLY_VOLUME', 'GOAL_TRACK'],
        'Your running now',
        'Step 2 of 6, 4 to go',
      ),
      (['LONGEST_EASY_TIME'], 'Your running now', 'Step 2 of 6, 4 to go'),
      (['AVAILABILITY'], 'Availability', 'Step 3 of 6, 3 to go'),
      (['INJURY_HISTORY'], 'Health', 'Step 4 of 6, 2 to go'),
      (['CURRENT_PAIN'], 'Health', 'Step 4 of 6, 2 to go'),
      (['GOAL_TRACK'], 'Goal', 'Step 5 of 6, 1 to go'),
      (['RACE_DISTANCE'], 'Goal', 'Step 5 of 6, 1 to go'),
      (['TARGET_TIME'], 'Goal', 'Step 5 of 6, 1 to go'),
      (<String>[], 'Optional extras', 'Step 6 of 6, 0 to go'),
    ]) {
      appTest('opens, with $missing missing, at $title', (
        tester,
        auth,
        api,
      ) async {
        auth.signedIn = true;
        api.onboarding = onboardingReply('IN_PROGRESS', missing, '1990-05-17');
        await launch(tester, auth);

        expect(find.widgetWithText(AppBar, title), findsOneWidget);
        expect(find.text(position), findsOneWidget);
      });
    }

    appTest('does not skip past the first step that needs an answer', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api.onboarding = onboardingReply('IN_PROGRESS', [
        'WEEKLY_VOLUME',
      ], '1990-05-17');
      await launch(tester, auth);

      await navigate(tester, '/onboarding/goal');

      expect(find.widgetWithText(AppBar, 'Your running now'), findsOneWidget);
    });

    appTest('offers no Back on the first step', (tester, auth, api) async {
      auth.signedIn = true;
      api.onboarding = newRunner;
      await launch(tester, auth);

      expect(find.text('Back'), findsNothing);
    });

    for (final (name, goBack)
        in <(String, Future<void> Function(WidgetTester))>[
          ('Back', (tester) => press(tester, 'Back')),
          (
            "the phone's back",
            (tester) async {
              await tester.binding.handlePopRoute();
              await tester.pumpAndSettle();
            },
          ),
        ]) {
      appTest('$name returns to the saved answer of the step before', (
        tester,
        auth,
        api,
      ) async {
        auth.signedIn = true;
        api.onboarding = onboardingReply('IN_PROGRESS', [
          'WEEKLY_VOLUME',
        ], '1990-05-17');
        await launch(tester, auth);

        await goBack(tester);

        expect(aboutYouScreen, findsOneWidget);
        expect(find.widgetWithText(TextField, '1990-05-17'), findsOneWidget);
      });
    }

    appTest('lets the runner sign out', (tester, auth, api) async {
      auth.signedIn = true;
      api.onboarding = newRunner;
      await launch(tester, auth);

      await signOut(tester);

      expect(signInScreen, findsOneWidget);
    });
  });

  group('About you', () {
    appTest('saves on Continue and moves on, and Back shows the answer', (
      tester,
      auth,
      api,
    ) async {
      api
        ..onboarding = newRunner
        ..saveReplies.add(saved(aboutYouSaved));

      await giveDateOfBirth(tester, auth, ' 1990-05-17 ');

      expect(runningNowScreen, findsOneWidget);
      expect(api.saves, hasLength(1));
      expect(api.saves.single.$1, 'SaveAboutYou');
      expect(api.saves.single.$2, {
        'input': {'dateOfBirth': '1990-05-17'},
      });
      // The save's answer is enough: the account is not asked for again.
      expect(api.tokens, hasLength(2));

      await press(tester, 'Back');

      expect(find.widgetWithText(TextField, '1990-05-17'), findsOneWidget);
    });

    for (final (name, value, message) in [
      ('nothing', '', 'Enter your date of birth.'),
      (
        'something that is not a date',
        '17.05.1990',
        'Date of birth must be a date as YYYY-MM-DD.',
      ),
      (
        'a day that does not exist',
        '2001-02-29',
        'Date of birth must be a date as YYYY-MM-DD.',
      ),
      ('a date before 1900', '1899-12-31', dateOfBirthRange),
      ('a date after today', localDate(1), dateOfBirthRange),
    ]) {
      appTest('holds back $name, with the rule beside the field', (
        tester,
        auth,
        api,
      ) async {
        api.onboarding = newRunner;

        await giveDateOfBirth(tester, auth, value);

        expect(fieldError(message), findsOneWidget);
        expect(aboutYouScreen, findsOneWidget);
        expect(api.saves, isEmpty);
      });
    }

    for (final (name, value) in [
      ('1900-01-01', '1900-01-01'),
      ('today', localDate(0)),
    ]) {
      appTest('accepts $name as a date of birth', (tester, auth, api) async {
        api
          ..onboarding = newRunner
          ..saveReplies.add(saved(aboutYouSaved));

        await giveDateOfBirth(tester, auth, value);

        expect(runningNowScreen, findsOneWidget);
      });
    }

    appTest('shows what the server refused beside the field it names', (
      tester,
      auth,
      api,
    ) async {
      const message = 'Date of birth must be from 1900-01-01 up to today';
      api
        ..onboarding = newRunner
        ..saveReplies.add(
          refused(
            'DOMAIN_VALIDATION_ERROR',
            field: 'dateOfBirth',
            message: message,
          ),
        );

      await giveDateOfBirth(tester, auth, '1990-05-17');

      expect(fieldError(message), findsOneWidget);
      expect(aboutYouScreen, findsOneWidget);

      await fill(tester, 'Date of birth', '1990-05-18');
      await tester.pumpAndSettle();
      expect(find.text(message), findsNothing);
    });

    for (final (name, breakIt) in <(String, void Function(StubApi))>[
      (
        'is refused for another reason',
        (api) => api.saveReplies.add(
          refused('INTERNAL_SERVER_ERROR', message: 'secret internals'),
        ),
      ),
      (
        'names a field the step does not have',
        (api) => api.saveReplies.add(
          refused('DOMAIN_VALIDATION_ERROR', field: 'other', message: 'secret'),
        ),
      ),
      ('cannot reach the API', (api) => api.offline = true),
    ]) {
      appTest('says so, and keeps the answer, when the save $name', (
        tester,
        auth,
        api,
      ) async {
        auth.signedIn = true;
        api.onboarding = newRunner;
        await launch(tester, auth);
        breakIt(api);

        await fill(tester, 'Date of birth', '1990-05-17');
        await press(tester, 'Continue');

        expect(find.text(saveFailed), findsOneWidget);
        expect(find.textContaining('secret'), findsNothing);
        expect(find.widgetWithText(TextField, '1990-05-17'), findsOneWidget);

        api
          ..offline = false
          ..saveReplies.add(saved(aboutYouSaved));
        await press(tester, 'Continue');

        expect(runningNowScreen, findsOneWidget);
      });
    }

    appTest('shows progress and is not sent twice', (tester, auth, api) async {
      final gate = api.saveGate = Completer<void>();
      auth.signedIn = true;
      api
        ..onboarding = newRunner
        ..saveReplies.add(saved(aboutYouSaved));
      await launch(tester, auth);
      await fill(tester, 'Date of birth', '1990-05-17');

      await tester.tap(find.widgetWithText(FilledButton, 'Continue'));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      gate.complete();
      await tester.pumpAndSettle();
      expect(api.saves, hasLength(1));
      expect(runningNowScreen, findsOneWidget);
    });

    appTest('catches up when onboarding was finished elsewhere', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api.onboarding = newRunner;
      await launch(tester, auth);
      api
        ..onboarding = onboardingReply('COMPLETE', const [], '1990-05-17')
        ..saveReplies.add(refused('ONBOARDING_COMPLETE'));

      await fill(tester, 'Date of birth', '1990-05-17');
      await press(tester, 'Continue');

      expect(find.text('Hello, Ada Runner'), findsOneWidget);
      expect(find.text('Onboarding is already complete.'), findsOneWidget);
    });

    appTest('marks the date of birth for autofill', (tester, auth, api) async {
      auth.signedIn = true;
      api.onboarding = newRunner;
      await launch(tester, auth);

      expect(tester.widget<TextField>(dateOfBirthField).autofillHints, [
        AutofillHints.birthday,
      ]);
    });
  });

  group('a runner under 18', () {
    final under18 = find.text('No plan is offered under 18');

    void expectUnder18Screen() {
      expect(under18, findsOneWidget);
      expect(find.textContaining('Step '), findsNothing);
      expect(find.text('Back'), findsNothing);
      expect(find.text('Continue'), findsNothing);
    }

    appTest('is told so as soon as the date of birth is saved', (
      tester,
      auth,
      api,
    ) async {
      api
        ..onboarding = newRunner
        ..saveReplies.add(saved(minor));

      await giveDateOfBirth(tester, auth, '2015-03-04');

      expectUnder18Screen();
    });

    for (final location in [
      '/',
      '/onboarding',
      '/onboarding/about-you',
      '/onboarding/running-now',
      '/onboarding/stop',
    ]) {
      appTest('is sent from $location to that screen', (
        tester,
        auth,
        api,
      ) async {
        auth.signedIn = true;
        api.onboarding = minor;
        await launch(tester, auth);

        await navigate(tester, location);

        expectUnder18Screen();
      });
    }

    appTest('can correct the date of birth, and goes on with onboarding', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api
        ..onboarding = minor
        ..saveReplies.add(saved(aboutYouSaved));
      await launch(tester, auth);
      expect(find.widgetWithText(TextField, '2015-03-04'), findsOneWidget);

      await fill(tester, 'Date of birth', '1990-05-17');
      await press(tester, 'Correct date of birth');

      expect(runningNowScreen, findsOneWidget);
    });
  });
}
