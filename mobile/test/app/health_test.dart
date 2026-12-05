import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

const noInjuries = 'No past injuries';
const hadInjury = 'I have had an injury';
const addInjury = 'Add another injury';

const askHistory = 'Say whether you have had an injury.';
const askPain = 'Say whether you have pain now.';

final healthScreen = find.widgetWithText(AppBar, 'Health');
final goalScreen = find.widgetWithText(AppBar, 'Goal');
final stopMessage = find.text('Stop running and see a clinician');
const painStopped = 'My pain has stopped';

final _atHealth = onboardingReply('IN_PROGRESS', [
  'INJURY_HISTORY',
  'CURRENT_PAIN',
  'GOAL_TRACK',
], '1990-05-17');

Map<String, Object?> _atGoal(String pain, [List<String> injuries = const []]) =>
    onboardingReply(
      'IN_PROGRESS',
      ['GOAL_TRACK'],
      '1990-05-17',
      healthReply(pain, injuries),
    );

final _sharp = onboardingReply(
  'SHARP_PAIN',
  ['GOAL_TRACK'],
  '1990-05-17',
  healthReply('SHARP', ['Left Achilles']),
);

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api,
) async {
  auth.signedIn = true;
  api.onboarding = _atHealth;
  await launch(tester, auth);
}

Future<void> _nameInjury(WidgetTester tester, int position, String name) =>
    fill(tester, 'Injury $position', name);

void main() {
  group('the Health step', () {
    appTest('takes no past injuries in one tap, saves, and moves on', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveHealth', _atGoal('NONE')));

      await choose(tester, noInjuries);
      await choose(tester, 'No pain');
      await press(tester, 'Continue');

      expect(goalScreen, findsOneWidget);
      expect(api.saves.single.$1, 'SaveHealth');
      expect(api.saves.single.$2, {
        'input': {
          'noPastInjuries': true,
          'injuries': <String>[],
          'currentPain': 'NONE',
        },
      });
    });

    appTest(
      "takes several injuries in the runner's own words, trimmed, and lets a "
      'niggle continue',
      (tester, auth, api) async {
        await _open(tester, auth, api);
        api.saveReplies.add(
          saved(
            'saveHealth',
            _atGoal('NIGGLE', ['Left Achilles', 'Shin splints']),
          ),
        );

        await choose(tester, hadInjury);
        await _nameInjury(tester, 1, '  Left Achilles ');
        await press(tester, addInjury);
        await _nameInjury(tester, 2, 'typo');
        await press(tester, addInjury);
        await _nameInjury(tester, 3, 'Shin splints');
        await tester.ensureVisible(find.byTooltip('Remove injury 2'));
        await tester.tap(find.byTooltip('Remove injury 2'));
        await tester.pumpAndSettle();
        expect(typed(tester, 'Injury 2'), 'Shin splints');
        await choose(tester, 'A niggle');
        await press(tester, 'Continue');

        expect(goalScreen, findsOneWidget);
        expect(api.saves.single.$2, {
          'input': {
            'noPastInjuries': false,
            'injuries': ['Left Achilles', 'Shin splints'],
            'currentPain': 'NIGGLE',
          },
        });
      },
    );

    appTest('asks for both answers, assuming neither', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await press(tester, 'Continue');

      expect(find.text(askHistory), findsOneWidget);
      expect(find.text(askPain), findsOneWidget);
      expect(api.saves, isEmpty);
    });

    for (final (name, value, message) in [
      ('a blank name', '   ', 'Enter the injury, or remove it.'),
      ('a name over 100 characters', 'a' * 101, 'Use at most 100 characters.'),
    ]) {
      appTest('holds back $name, with the rule beside the field', (
        tester,
        auth,
        api,
      ) async {
        await _open(tester, auth, api);

        await choose(tester, hadInjury);
        await _nameInjury(tester, 1, value);
        await choose(tester, 'No pain');
        await press(tester, 'Continue');

        expect(errorBeside('Injury 1', message), findsOneWidget);
        expect(api.saves, isEmpty);
      });
    }

    appTest('offers no more than 10 injuries, and keeps at least one', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);

      await choose(tester, hadInjury);
      expect(find.byTooltip('Remove injury 1'), findsNothing);
      for (var added = 1; added < 10; added++) {
        await press(tester, addInjury);
      }

      expect(textField('Injury 10'), findsOneWidget);
      expect(find.text(addInjury), findsNothing);
    });

    appTest('drops the names when the answer becomes none', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveHealth', _atGoal('NONE')));

      await choose(tester, hadInjury);
      await _nameInjury(tester, 1, 'Shin splints');
      await choose(tester, noInjuries);
      expect(textField('Injury 1'), findsNothing);
      await choose(tester, 'No pain');
      await press(tester, 'Continue');

      expect(api.saves.single.$2, {
        'input': {
          'noPastInjuries': true,
          'injuries': <String>[],
          'currentPain': 'NONE',
        },
      });
    });

    for (final field in ['injuries', 'currentPain', 'noPastInjuries']) {
      appTest('shows what the server refused of $field', (
        tester,
        auth,
        api,
      ) async {
        await _open(tester, auth, api);
        api.saveReplies.add(
          refused(
            'DOMAIN_VALIDATION_ERROR',
            field: field,
            message: "The server's rule",
          ),
        );

        await choose(tester, noInjuries);
        await choose(tester, 'No pain');
        await press(tester, 'Continue');

        expect(find.text("The server's rule"), findsOneWidget);
        expect(find.text(saveFailed), findsNothing);
        expect(healthScreen, findsOneWidget);

        await choose(tester, 'A niggle');
        expect(find.text("The server's rule"), findsNothing);
      });
    }

    appTest('shows the saved answers when the runner comes back to it', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      api.onboarding = _atGoal('NIGGLE', ['Left Achilles']);
      await launch(tester, auth);
      api.saveReplies.add(
        saved('saveHealth', _atGoal('NIGGLE', ['Left Achilles'])),
      );

      await press(tester, 'Back');

      expect(typed(tester, 'Injury 1'), 'Left Achilles');
      await press(tester, 'Continue');

      expect(api.saves.single.$2, {
        'input': {
          'noPastInjuries': false,
          'injuries': ['Left Achilles'],
          'currentPain': 'NIGGLE',
        },
      });
    });

    appTest(
      'replaces the wizard with the stop message as soon as sharp pain is '
      'saved',
      (tester, auth, api) async {
        await _open(tester, auth, api);
        api.saveReplies.add(saved('saveHealth', _sharp));

        await choose(tester, noInjuries);
        await choose(tester, 'Sharp pain');
        await press(tester, 'Continue');

        expect(stopMessage, findsOneWidget);
        expect(find.textContaining('Step '), findsNothing);
      },
    );
  });

  group('the stop message', () {
    Future<void> openStop(
      WidgetTester tester,
      FakeAuthRepository auth,
      StubApi api,
    ) async {
      auth.signedIn = true;
      api.onboarding = _sharp;
      await launch(tester, auth);
      expect(stopMessage, findsOneWidget);
    }

    appTest('offers only to say the pain has stopped, or to sign out', (
      tester,
      auth,
      api,
    ) async {
      await openStop(tester, auth, api);

      // The report and the sign-out in the bar.
      expect(find.bySubtype<ButtonStyleButton>(), findsNWidgets(2));
      expect(find.text(painStopped), findsOneWidget);
      expect(find.byTooltip('Sign out'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      // Nothing the runner told about the injury is read back as a cause.
      expect(find.textContaining('Achilles'), findsNothing);
    });

    appTest('comes back to a runner who reopens the app', (
      tester,
      auth,
      api,
    ) async {
      await _open(tester, auth, api);
      api.saveReplies.add(saved('saveHealth', _sharp));
      await choose(tester, noInjuries);
      await choose(tester, 'Sharp pain');
      await press(tester, 'Continue');

      await tester.pumpWidget(const SizedBox.shrink());
      api.onboarding = _sharp;
      await launch(tester, auth);

      expect(stopMessage, findsOneWidget);
    });

    for (final (missing, title) in [
      (['GOAL_TRACK'], 'Goal'),
      (['AVAILABILITY', 'GOAL_TRACK'], 'Availability'),
      (<String>[], 'Optional extras'),
    ]) {
      appTest('continues, with $missing missing, at $title once the pain has '
          'stopped', (tester, auth, api) async {
        await openStop(tester, auth, api);
        api.saveReplies.add(
          saved(
            'reportPainStopped',
            onboardingReply(
              'IN_PROGRESS',
              missing,
              '1990-05-17',
              healthReply('NONE', ['Left Achilles']),
            ),
          ),
        );

        await press(tester, painStopped);

        expect(find.widgetWithText(AppBar, title), findsOneWidget);
        expect(api.saves.single.$1, 'ReportPainStopped');
      });
    }

    appTest('stays, and says so, when the report cannot be saved', (
      tester,
      auth,
      api,
    ) async {
      await openStop(tester, auth, api);
      api.saveReplies.add(
        refused('INTERNAL_SERVER_ERROR', message: 'raw server text'),
      );

      await press(tester, painStopped);

      expect(find.text(saveFailed), findsOneWidget);
      expect(find.text('raw server text'), findsNothing);
      expect(stopMessage, findsOneWidget);

      api.saveReplies.add(saved('reportPainStopped', _atGoal('NONE')));
      await press(tester, painStopped);

      expect(goalScreen, findsOneWidget);
    });

    appTest('shows progress and does not report twice', (
      tester,
      auth,
      api,
    ) async {
      await openStop(tester, auth, api);
      final gate = api.saveGate = Completer<void>();
      api.saveReplies.add(saved('reportPainStopped', _atGoal('NONE')));

      await tester.tap(find.text(painStopped));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      await tester.pump();

      gate.complete();
      await tester.pumpAndSettle();
      expect(api.saves, hasLength(1));
      expect(goalScreen, findsOneWidget);
    });

    appTest('catches up when the account is further on elsewhere', (
      tester,
      auth,
      api,
    ) async {
      await openStop(tester, auth, api);
      api
        ..onboarding = onboardingReply('COMPLETE', const [], '1990-05-17')
        ..saveReplies.add(refused('ONBOARDING_COMPLETE'));

      await press(tester, painStopped);

      expect(find.text('Hello, Ada Runner'), findsOneWidget);
      expect(find.text('Onboarding is already complete.'), findsOneWidget);
    });
  });
}
