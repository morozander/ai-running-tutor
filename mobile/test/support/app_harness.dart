import 'dart:async';
import 'dart:convert';

import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:running_tutor/app/app.dart';
import 'package:running_tutor/core/auth/auth_repository.dart';

// The whole-app seam: the real App widget, with only the auth repository and the
// HTTP client faked.

/// The only fake inside the app: Amplify/Cognito behind the repository.
class FakeAuthRepository implements AuthRepository {
  bool signedIn = false;
  Object? signInError;

  /// Accounts still waiting for [emailedCode].
  final unconfirmed = <String>{};
  String emailedCode = '123456';

  /// A pool that confirms accounts by itself, as deployed ones still do.
  bool autoConfirms = false;
  Object? signUpError;
  Object? confirmError;
  Object? resendError;

  /// Holds sign-up requests in flight until completed.
  Completer<void>? signUpGate;
  int signUps = 0;
  String? token = 'id-token';

  /// What a forced refresh yields: a new token, nothing (the session is over)
  /// or [refreshError] (it could not be attempted).
  String? refreshedToken = 'fresh-token';
  Object? refreshError;

  @override
  Future<bool> isSignedIn() async => signedIn;

  @override
  Future<AuthStep> signIn(String email, String password) async {
    if (signInError case final error?) throw error;
    if (unconfirmed.contains(email)) return AuthStep.confirmSignUp;
    signedIn = true;
    return AuthStep.done;
  }

  @override
  Future<AuthStep> signUp(String email, String password) async {
    signUps++;
    await signUpGate?.future;
    if (signUpError case final error?) throw error;
    if (autoConfirms) return AuthStep.done;
    unconfirmed.add(email);
    return AuthStep.confirmSignUp;
  }

  @override
  Future<void> confirmSignUp(String email, String code) async {
    if (confirmError case final error?) throw error;
    if (code != emailedCode) throw const CodeMismatchException('mismatch');
    unconfirmed.remove(email);
  }

  /// A resent code replaces the one before it.
  @override
  Future<void> resendSignUpCode(String email) async {
    if (resendError case final error?) throw error;
    emailedCode = '654321';
  }

  @override
  Future<void> signOut() async => signedIn = false;

  @override
  Future<String?> idToken({bool forceRefresh = false}) async {
    if (!forceRefresh) return token;
    if (refreshError case final error?) throw error;
    return token = refreshedToken;
  }
}

const everyRequiredFact = [
  'DATE_OF_BIRTH',
  'WEEKLY_VOLUME',
  'LONGEST_EASY_TIME',
  'AVAILABILITY',
  'INJURY_HISTORY',
  'CURRENT_PAIN',
  'GOAL_TRACK',
];

/// An `Onboarding` as the API sends it. A [dateOfBirth] comes with a profile,
/// which holds [facts] and nothing else that was not given.
Map<String, Object?> onboardingReply(
  String state, [
  List<String> missingFacts = const [],
  String? dateOfBirth,
  Map<String, Object?> facts = const {},
]) => {
  '__typename': 'Onboarding',
  'state': state,
  'missingFacts': missingFacts,
  'profile': dateOfBirth == null
      ? null
      : {
          '__typename': 'RunnerProfile',
          'id': 'profile-1',
          'dateOfBirth': dateOfBirth,
          'distanceUnit': null,
          'weeklyDistanceMetres': null,
          'weeklyMinutes': null,
          'longestEasyMinutes': null,
          'availability': null,
          'injuryHistory': null,
          'currentPain': null,
          'goalTrack': null,
          'raceDistance': null,
          'targetTimeSeconds': null,
          'goalDate': null,
          'pastRace': null,
          'cooperResultMetres': null,
          'longRunDay': null,
          'hasCrossTrainingAccess': null,
          'perceivedAerobicComfort': null,
          'hasHeartRateMonitor': null,
          'lactateThresholdHeartRate': null,
          'measuredMaxHeartRate': null,
          ...facts,
        },
};

/// A profile's `availability` as the API sends it.
List<Object?> availabilityReply(Map<String, int> minutesByDay) => [
  for (final MapEntry(:key, :value) in minutesByDay.entries)
    {'__typename': 'AvailabilityDay', 'day': key, 'minutes': value},
];

/// A profile's health facts as the API sends them. No [injuries] is the answer
/// "none".
Map<String, Object?> healthReply(
  String currentPain, [
  List<String> injuries = const [],
]) => {
  'injuryHistory': {
    '__typename': 'InjuryHistory',
    'noPastInjuries': injuries.isEmpty,
    'injuries': injuries,
  },
  'currentPain': currentPain,
};

/// The API's answer to a [mutation] it accepted.
Map<String, Object?> saved(String mutation, Map<String, Object?> onboarding) =>
    {
      'data': {'__typename': 'Mutation', mutation: onboarding},
    };

/// The API's answer to a request it refused.
Map<String, Object?> refused(String code, {String? field, String? message}) => {
  'data': null,
  'errors': [
    {
      'message': message ?? 'Refused',
      'extensions': {'code': code, 'field': ?field},
    },
  ],
};

/// Stands in for the API at the network edge, so the app's own GraphQL client,
/// links and generated types all run for real.
class StubApi {
  /// The bearer token of every request received.
  final tokens = <String?>[];
  Map<String, Object?> account = {
    'id': '1',
    'email': 'runner@example.com',
    'fullName': 'Ada Runner',
  };

  /// What `me` says of onboarding. Done with it unless a test says otherwise.
  Map<String, Object?> onboarding = onboardingReply(
    'COMPLETE',
    const [],
    '1990-05-17',
  );
  bool offline = false;

  /// The `extensions.code` to reject a request with, given its bearer token.
  String? Function(String? token) reject = (_) => null;

  /// The answers to the saves to come, in turn.
  final saveReplies = <Map<String, Object?>>[];

  /// Every save received: the operation's name and its variables.
  final saves = <(String, Object?)>[];

  /// Holds saves in flight until completed.
  Completer<void>? saveGate;

  late final client = MockClient((request) async {
    if (offline) throw http.ClientException('Connection refused');
    final token = request.headers['Authorization']?.replaceFirst('Bearer ', '');
    tokens.add(token);
    final sent = jsonDecode(request.body) as Map<String, Object?>;
    final operation = sent['operationName']! as String;
    final code = reject(token);
    final Map<String, Object?> answer;
    if (code != null) {
      answer = refused(code);
    } else if (operation == 'Me') {
      answer = {
        'data': {
          '__typename': 'Query',
          'me': {'__typename': 'User', ...account, 'onboarding': onboarding},
        },
      };
    } else {
      saves.add((operation, sent['variables']));
      await saveGate?.future;
      if (saveReplies.isEmpty) fail('Unexpected $operation');
      answer = saveReplies.removeAt(0);
    }
    return http.Response(
      jsonEncode(answer),
      200,
      headers: {'content-type': 'application/json'},
    );
  });
}

void appTest(
  String description,
  Future<void> Function(
    WidgetTester tester,
    FakeAuthRepository auth,
    StubApi api,
  )
  body,
) {
  testWidgets(description, (tester) async {
    final api = StubApi();
    await http.runWithClient(
      () => body(tester, FakeAuthRepository(), api),
      () => api.client,
    );
  });
}

Future<void> launch(WidgetTester tester, FakeAuthRepository auth) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [authRepositoryProvider.overrideWithValue(auth)],
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> submitSignIn(WidgetTester tester) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'Email'),
    'runner@example.com',
  );
  await tester.enterText(
    find.widgetWithText(TextField, 'Password'),
    'Password1',
  );
  await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
  await tester.pumpAndSettle();
}

Future<void> fill(WidgetTester tester, String label, String text) async {
  await tester.enterText(find.widgetWithText(TextField, label), text);
  await tester.pump();
}

Future<void> press(WidgetTester tester, String label) async {
  final button = find.ancestor(
    of: find.text(label),
    matching: find.bySubtype<ButtonStyleButton>(),
  );
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> signOut(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Sign out'));
  await tester.pumpAndSettle();
}

/// Taps a radio button or checkbox by its label.
Future<void> choose(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pump();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

/// The drop-down labelled [label].
Finder dropdown(String label) => find.ancestor(
  of: find.text(label),
  matching: find.bySubtype<DropdownButtonFormField<Object?>>(),
);

/// Opens the drop-down labelled [label] and taps [option] in its menu.
Future<void> pick(WidgetTester tester, String label, String option) async {
  await tester.ensureVisible(dropdown(label));
  await tester.pump();
  await tester.tap(dropdown(label));
  await tester.pumpAndSettle();
  // The menu lies over the form, which may show the same text.
  await tester.tap(find.text(option).last);
  await tester.pumpAndSettle();
}

/// True when the drop-down labelled [label] shows [option].
Finder picked(String label, String option) =>
    find.descendant(of: dropdown(label), matching: find.text(option));

Finder textField(String label) => find.widgetWithText(TextField, label);

/// [message] as shown by the field labelled [label].
Finder errorBeside(String label, String message) =>
    find.descendant(of: textField(label), matching: find.text(message));

/// What the field labelled [label] holds.
String typed(WidgetTester tester, String label) =>
    tester.widget<TextField>(textField(label)).controller!.text;

/// `days` from today, on the UTC calendar the server judges dates by.
String utcDate(int days) {
  final now = DateTime.now().toUtc();
  final date = DateTime.utc(now.year, now.month, now.day + days);
  return date.toIso8601String().substring(0, 10);
}

/// What a deep link would do.
Future<void> navigate(WidgetTester tester, String location) async {
  GoRouter.of(tester.element(find.byType(Scaffold).last)).go(location);
  await tester.pumpAndSettle();
}

const saveFailed = "We couldn't save your answer. Try again.";

final signInScreen = find.widgetWithText(AppBar, 'Sign in');

/// What only the home of a runner who is through onboarding shows.
final home = find.text('Your plan is being prepared');
