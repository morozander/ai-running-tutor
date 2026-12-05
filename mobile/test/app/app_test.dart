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
import 'package:smithy/smithy.dart' show UnknownSmithyHttpException;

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
  bool offline = false;

  /// The `extensions.code` to reject a request with, given its bearer token.
  String? Function(String? token) reject = (_) => null;

  late final client = MockClient((request) async {
    if (offline) throw http.ClientException('Connection refused');
    final token = request.headers['Authorization']?.replaceFirst('Bearer ', '');
    tokens.add(token);
    final code = reject(token);
    return http.Response(
      jsonEncode(
        code == null
            ? {
                'data': {
                  '__typename': 'Query',
                  'me': {'__typename': 'User', ...account},
                },
              }
            : {
                'data': null,
                'errors': [
                  {
                    'message': 'Rejected',
                    'extensions': {'code': code},
                  },
                ],
              },
      ),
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

Future<void> submitSignUp(
  WidgetTester tester, {
  String email = 'new@example.com',
  String password = 'Password1',
}) async {
  await fill(tester, 'Email', email);
  await fill(tester, 'Password', password);
  await press(tester, 'Sign up');
}

Future<void> submitCode(WidgetTester tester, String code) async {
  await fill(tester, 'Confirmation code', code);
  await press(tester, 'Confirm');
}

Future<void> openSignUp(WidgetTester tester, FakeAuthRepository auth) async {
  await launch(tester, auth);
  await press(tester, 'Create an account');
}

Future<void> openConfirm(WidgetTester tester, FakeAuthRepository auth) async {
  await openSignUp(tester, auth);
  await submitSignUp(tester);
}

void expectNoRawText() {
  expect(find.textContaining('Exception'), findsNothing);
  expect(find.textContaining('secret'), findsNothing);
}

Future<void> signOut(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Sign out'));
  await tester.pumpAndSettle();
}

/// What a deep link would do.
Future<void> navigate(WidgetTester tester, String location) async {
  GoRouter.of(tester.element(find.byType(Scaffold).last)).go(location);
  await tester.pumpAndSettle();
}

final signInScreen = find.widgetWithText(AppBar, 'Sign in');
final signUpScreen = find.widgetWithText(AppBar, 'Sign up');
final confirmScreen = find.widgetWithText(AppBar, 'Confirm your email');

void main() {
  appTest('signed out shows sign-in and asks the API nothing', (
    tester,
    auth,
    api,
  ) async {
    await launch(tester, auth);

    expect(signInScreen, findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(api.tokens, isEmpty);
  });

  appTest('signing in leads home, which shows the account from the API', (
    tester,
    auth,
    api,
  ) async {
    await launch(tester, auth);
    await submitSignIn(tester);

    expect(find.text('Hello, Ada Runner'), findsOneWidget);
    expect(find.text('runner@example.com'), findsOneWidget);
    expect(api.tokens, ['id-token']);
  });

  appTest('creating an account and confirming it leads home', (
    tester,
    auth,
    api,
  ) async {
    await launch(tester, auth);
    await press(tester, 'Create an account');

    expect(find.byType(TextField), findsNWidgets(2));
    await submitSignUp(tester);

    expect(confirmScreen, findsOneWidget);
    expect(find.textContaining('new@example.com'), findsOneWidget);
    expect(api.tokens, isEmpty);

    await submitCode(tester, '123456');

    expect(find.text('Hello, Ada Runner'), findsOneWidget);
    expect(api.tokens, ['id-token']);
  });

  appTest('signing in to an unconfirmed account goes to confirm', (
    tester,
    auth,
    api,
  ) async {
    auth.unconfirmed.add('runner@example.com');
    await launch(tester, auth);
    await submitSignIn(tester);

    expect(confirmScreen, findsOneWidget);
    expect(find.textContaining('runner@example.com'), findsOneWidget);
    expect(find.text('Send a new code'), findsOneWidget);
    expect(find.textContaining('wrong'), findsNothing);

    await submitCode(tester, '123456');

    expect(find.text('Hello, Ada Runner'), findsOneWidget);
  });

  appTest('confirm with no account waiting leads to sign-up', (
    tester,
    auth,
    api,
  ) async {
    await launch(tester, auth);
    await navigate(tester, '/sign-up/confirm');

    expect(signUpScreen, findsOneWidget);
  });

  appTest('a different email can be used instead', (tester, auth, api) async {
    await launch(tester, auth);
    await press(tester, 'Create an account');
    await submitSignUp(tester);
    await press(tester, 'Use a different email');

    expect(signUpScreen, findsOneWidget);
    await navigate(tester, '/sign-up/confirm');
    expect(confirmScreen, findsNothing);
  });

  appTest('sign-up leads back to sign-in', (tester, auth, api) async {
    await launch(tester, auth);
    await press(tester, 'Create an account');
    await press(tester, 'I already have an account');

    expect(signInScreen, findsOneWidget);
  });

  appTest('the password rule is shown before anything is submitted', (
    tester,
    auth,
    api,
  ) async {
    await openSignUp(tester, auth);

    expect(
      find.text(
        'At least 8 characters, with an uppercase letter, a lowercase letter '
        'and a number.',
      ),
      findsOneWidget,
    );
  });

  for (final (email, password, message) in [
    ('', 'Password1', 'Enter your email.'),
    ('runner', 'Password1', 'Enter a valid email address.'),
    ('runner@example', 'Password1', 'Enter a valid email address.'),
    ('new@example.com', 'Pass1', 'Use at least 8 characters.'),
    ('new@example.com', 'password1', 'Add an uppercase letter.'),
    ('new@example.com', 'PASSWORD1', 'Add a lowercase letter.'),
    ('new@example.com', 'Passwords', 'Add a number.'),
  ]) {
    appTest('sign-up with "$email" / "$password" says: $message', (
      tester,
      auth,
      api,
    ) async {
      await openSignUp(tester, auth);
      await submitSignUp(tester, email: email, password: password);

      expect(find.text(message), findsOneWidget);
      expect(signUpScreen, findsOneWidget);
      expect(auth.signUps, 0);
    });
  }

  appTest('field errors wait for a submit, then follow the typing', (
    tester,
    auth,
    api,
  ) async {
    await openSignUp(tester, auth);
    await fill(tester, 'Password', 'abc');
    await tester.pumpAndSettle();
    expect(find.text('Use at least 8 characters.'), findsNothing);

    await press(tester, 'Sign up');
    expect(find.text('Use at least 8 characters.'), findsOneWidget);

    await fill(tester, 'Password', 'abcdefgh');
    await tester.pumpAndSettle();
    expect(find.text('Add an uppercase letter.'), findsOneWidget);
  });

  appTest('an email that already has an account gets a sign-in hint', (
    tester,
    auth,
    api,
  ) async {
    const hint = 'An account with this email already exists. Sign in instead.';
    auth.signUpError = const UsernameExistsException('secret internals');
    await openSignUp(tester, auth);
    await submitSignUp(tester);

    expect(find.text(hint), findsOneWidget);
    expect(signUpScreen, findsOneWidget);
    expectNoRawText();

    auth.signUpError = null;
    await fill(tester, 'Email', 'other@example.com');
    await tester.pumpAndSettle();
    expect(find.text(hint), findsNothing);

    await press(tester, 'Sign up');
    expect(confirmScreen, findsOneWidget);
  });

  appTest('a password the pool rejects is reported on its field', (
    tester,
    auth,
    api,
  ) async {
    const message = "This password doesn't meet the rules.";
    auth.signUpError = const InvalidPasswordException('secret internals');
    await openSignUp(tester, auth);
    await submitSignUp(tester);

    expect(find.text(message), findsOneWidget);
    expectNoRawText();

    auth.signUpError = null;
    await fill(tester, 'Password', 'Password12');
    await tester.pumpAndSettle();
    expect(find.text(message), findsNothing);

    await press(tester, 'Sign up');
    expect(confirmScreen, findsOneWidget);
  });

  for (final (name, error, message) in <(String, Object, String)>[
    (
      'no connection',
      const NetworkException('SocketException: refused'),
      'Check your connection and try again.',
    ),
    (
      'too many attempts',
      const LimitExceededException('secret internals'),
      'Too many attempts. Wait a few minutes and try again.',
    ),
    (
      'an unexpected failure',
      StateError('secret internals'),
      "We couldn't create your account. Try again.",
    ),
  ]) {
    appTest('$name at sign-up is explained without raw error text', (
      tester,
      auth,
      api,
    ) async {
      auth.signUpError = error;
      await openSignUp(tester, auth);
      await submitSignUp(tester);

      expect(find.text(message), findsOneWidget);
      expect(signUpScreen, findsOneWidget);
      expectNoRawText();
    });
  }

  appTest('sign-up in flight shows progress and is not sent twice', (
    tester,
    auth,
    api,
  ) async {
    final gate = auth.signUpGate = Completer<void>();
    await openSignUp(tester, auth);
    await fill(tester, 'Email', 'new@example.com');
    await fill(tester, 'Password', 'Password1');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign up'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(auth.signUps, 1);

    gate.complete();
    await tester.pumpAndSettle();
    expect(confirmScreen, findsOneWidget);
  });

  appTest('an account the pool confirms by itself goes straight home', (
    tester,
    auth,
    api,
  ) async {
    auth.autoConfirms = true;
    await openSignUp(tester, auth);
    await submitSignUp(tester);

    expect(find.text('Hello, Ada Runner'), findsOneWidget);
  });

  for (final (name, error, message) in <(String, Object?, String)>[
    (
      'a wrong code',
      null,
      "That code isn't right. Check it or request a new one.",
    ),
    (
      'an expired code',
      const ExpiredCodeException('secret internals'),
      'That code has expired. Request a new one.',
    ),
    (
      'an already confirmed account',
      const AuthNotAuthorizedException('secret internals'),
      "We couldn't confirm your email. Try again, or sign in if you've "
          'already confirmed it.',
    ),
    (
      'no connection',
      const NetworkException('SocketException: refused'),
      'Check your connection and try again.',
    ),
  ]) {
    appTest('$name is explained on the confirm step', (
      tester,
      auth,
      api,
    ) async {
      auth.confirmError = error;
      await openConfirm(tester, auth);
      await submitCode(tester, '000000');

      expect(find.text(message), findsOneWidget);
      expect(confirmScreen, findsOneWidget);
      expectNoRawText();
    });
  }

  appTest('an empty code is not sent', (tester, auth, api) async {
    await openConfirm(tester, auth);
    await press(tester, 'Confirm');

    expect(find.text('Enter the code from your email.'), findsOneWidget);
    expect(confirmScreen, findsOneWidget);
  });

  appTest('a new code can be requested and used', (tester, auth, api) async {
    const wrongCode = "That code isn't right. Check it or request a new one.";
    await openConfirm(tester, auth);
    await submitCode(tester, '000000');
    await press(tester, 'Send a new code');

    expect(find.text('We sent a new code to new@example.com.'), findsOneWidget);
    expect(find.text(wrongCode), findsNothing);
    expect(find.text('000000'), findsNothing);

    await submitCode(tester, '123456');
    expect(find.text(wrongCode), findsOneWidget);

    await submitCode(tester, '654321');
    expect(find.text('Hello, Ada Runner'), findsOneWidget);
  });

  appTest('a code that cannot be resent is explained', (
    tester,
    auth,
    api,
  ) async {
    auth.resendError = StateError('secret internals');
    await openConfirm(tester, auth);
    await press(tester, 'Send a new code');

    expect(
      find.text("We couldn't send a new code. Try again."),
      findsOneWidget,
    );
    expect(find.textContaining('We sent'), findsNothing);
    expectNoRawText();
  });

  appTest('confirmed but not signed in leads to sign-in', (
    tester,
    auth,
    api,
  ) async {
    await openConfirm(tester, auth);
    auth.signInError = StateError('secret internals');
    await submitCode(tester, '123456');

    expect(signInScreen, findsOneWidget);
    expect(
      find.text('Your account is ready. Sign in to continue.'),
      findsOneWidget,
    );
    expectNoRawText();
  });

  for (final (email, password, message) in [
    ('', 'Password1', 'Enter your email.'),
    ('runner', 'Password1', 'Enter a valid email address.'),
    ('runner@example.com', '', 'Enter your password.'),
  ]) {
    appTest('sign-in with "$email" / "$password" says: $message', (
      tester,
      auth,
      api,
    ) async {
      await launch(tester, auth);
      await fill(tester, 'Email', email);
      await fill(tester, 'Password', password);
      await press(tester, 'Sign in');

      expect(
        find.descendant(
          of: find.byType(TextFormField),
          matching: find.text(message),
        ),
        findsOneWidget,
      );
      expect(signInScreen, findsOneWidget);
      expect(auth.signedIn, isFalse);
    });
  }

  appTest('sign-in field errors wait for a submit, then follow the typing', (
    tester,
    auth,
    api,
  ) async {
    await launch(tester, auth);
    await fill(tester, 'Email', 'runner');
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address.'), findsNothing);

    await press(tester, 'Sign in');
    expect(find.text('Enter a valid email address.'), findsOneWidget);

    await fill(tester, 'Email', 'runner@example.com');
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address.'), findsNothing);
  });

  appTest('a sign-in failure is forgotten once the form is edited', (
    tester,
    auth,
    api,
  ) async {
    auth.signInError = const AuthNotAuthorizedException('secret internals');
    await launch(tester, auth);
    await submitSignIn(tester);
    expect(find.text('Email or password is wrong.'), findsOneWidget);

    await fill(tester, 'Password', 'Password2');
    await tester.pumpAndSettle();

    expect(find.text('Email or password is wrong.'), findsNothing);
  });

  appTest('every field is marked for autofill', (tester, auth, api) async {
    Iterable<String>? hints(String label) => tester
        .widget<TextField>(find.widgetWithText(TextField, label))
        .autofillHints;

    await launch(tester, auth);
    expect(hints('Email'), [AutofillHints.email]);
    expect(hints('Password'), [AutofillHints.password]);

    await press(tester, 'Create an account');
    expect(hints('Email'), [AutofillHints.email]);
    expect(hints('Password'), [AutofillHints.newPassword]);

    await submitSignUp(tester);
    expect(hints('Confirmation code'), [AutofillHints.oneTimeCode]);
  });

  appTest('home greets an account that has no name', (tester, auth, api) async {
    auth.signedIn = true;
    api.account = {...api.account, 'fullName': ''};
    await launch(tester, auth);

    expect(find.text('Hello'), findsOneWidget);
    expect(find.text('runner@example.com'), findsOneWidget);
  });

  appTest('signing out returns to sign-in', (tester, auth, api) async {
    auth.signedIn = true;
    await launch(tester, auth);
    await signOut(tester);

    expect(signInScreen, findsOneWidget);
  });

  appTest('the next account never sees the previous one', (
    tester,
    auth,
    api,
  ) async {
    auth.signedIn = true;
    await launch(tester, auth);
    await signOut(tester);

    api.account = {'id': '2', 'email': 'next@example.com', 'fullName': ''};
    await submitSignIn(tester);

    expect(find.text('next@example.com'), findsOneWidget);
    expect(find.text('runner@example.com'), findsNothing);
  });

  appTest('signed out, only sign-in, sign-up and confirm are reachable', (
    tester,
    auth,
    api,
  ) async {
    await launch(tester, auth);

    await navigate(tester, '/sign-up');
    expect(find.widgetWithText(AppBar, 'Sign up'), findsOneWidget);

    await submitSignUp(tester);
    await navigate(tester, '/sign-up/confirm');
    expect(confirmScreen, findsOneWidget);

    await navigate(tester, '/');
    expect(signInScreen, findsOneWidget);
    expect(api.tokens, isEmpty);
  });

  appTest('signed in, the signed-out screens lead home', (
    tester,
    auth,
    api,
  ) async {
    auth.signedIn = true;
    await launch(tester, auth);

    for (final location in ['/sign-in', '/sign-up', '/sign-up/confirm']) {
      await navigate(tester, location);
      expect(find.text('Hello, Ada Runner'), findsOneWidget, reason: location);
    }
  });

  for (final (name, error, message) in <(String, Object, String)>[
    (
      'a wrong password',
      const AuthNotAuthorizedException('Incorrect username or password.'),
      'Email or password is wrong.',
    ),
    (
      'a wrong password on cognito-local',
      // What Amplify throws for it: InitiateAuth doesn't declare that error.
      const UnknownServiceException(
        'An unknown error occurred',
        underlyingException: UnknownSmithyHttpException(
          statusCode: 400,
          body:
              '{"__type":"InvalidPasswordException",'
              '"message":"Invalid password"}',
        ),
      ),
      'Email or password is wrong.',
    ),
    (
      'an unknown service error',
      const UnknownServiceException(
        'An unknown error occurred',
        underlyingException: UnknownSmithyHttpException(
          statusCode: 500,
          body: 'secret internals',
        ),
      ),
      'Something went wrong. Please try again.',
    ),
    (
      'an unknown email',
      const UserNotFoundException('User does not exist.'),
      'Email or password is wrong.',
    ),
    (
      'an empty form',
      const AuthValidationException('username is required'),
      'Enter your email and password.',
    ),
    (
      'no connection',
      const NetworkException('SocketException: refused'),
      'Check your connection and try again.',
    ),
    (
      'an unexpected failure',
      StateError('secret internals'),
      'Something went wrong. Please try again.',
    ),
  ]) {
    appTest('$name is explained without raw error text', (
      tester,
      auth,
      api,
    ) async {
      auth.signInError = error;
      await launch(tester, auth);
      await submitSignIn(tester);

      expect(find.text(message), findsOneWidget);
      expect(signInScreen, findsOneWidget);
      expect(find.textContaining('Exception'), findsNothing);
      expect(find.textContaining('secret'), findsNothing);
    });
  }

  appTest('an expired token is refreshed and the request replayed', (
    tester,
    auth,
    api,
  ) async {
    auth.signedIn = true;
    api.reject = (token) => token == 'id-token' ? 'TOKEN_EXPIRED' : null;
    await launch(tester, auth);

    expect(find.text('Hello, Ada Runner'), findsOneWidget);
    expect(api.tokens, ['id-token', 'fresh-token']);
  });

  for (final code in ['TOKEN_INVALID', 'TOKEN_NOT_PROVIDED']) {
    appTest('$code signs out without a replay', (tester, auth, api) async {
      auth.signedIn = true;
      api.reject = (_) => code;
      await launch(tester, auth);

      expect(signInScreen, findsOneWidget);
      expect(auth.signedIn, isFalse);
      expect(api.tokens, ['id-token']);
    });
  }

  appTest('a token still expired after the refresh signs out', (
    tester,
    auth,
    api,
  ) async {
    auth.signedIn = true;
    api.reject = (_) => 'TOKEN_EXPIRED';
    await launch(tester, auth);

    expect(signInScreen, findsOneWidget);
    expect(api.tokens, ['id-token', 'fresh-token']);
  });

  appTest('a session that cannot be refreshed signs out', (
    tester,
    auth,
    api,
  ) async {
    auth
      ..signedIn = true
      ..refreshedToken = null;
    api.reject = (_) => 'TOKEN_EXPIRED';
    await launch(tester, auth);

    expect(signInScreen, findsOneWidget);
    expect(api.tokens, ['id-token']);
  });

  for (final (name, breakIt)
      in <(String, void Function(FakeAuthRepository, StubApi))>[
        ('an unreachable API', (_, api) => api.offline = true),
        (
          'a refresh that cannot reach Cognito',
          (auth, api) {
            auth.refreshError = const NetworkException('refused');
            api.reject = (_) => 'TOKEN_EXPIRED';
          },
        ),
        (
          'a server error',
          (_, api) => api.reject = (_) => 'INTERNAL_SERVER_ERROR',
        ),
      ]) {
    appTest('$name keeps the session and offers a retry', (
      tester,
      auth,
      api,
    ) async {
      auth.signedIn = true;
      breakIt(auth, api);
      await launch(tester, auth);

      expect(find.text('Could not load your account.'), findsOneWidget);
      expect(find.textContaining('Exception'), findsNothing);
      expect(auth.signedIn, isTrue);

      api
        ..offline = false
        ..reject = (_) => null;
      await tester.tap(find.widgetWithText(FilledButton, 'Try again'));
      await tester.pumpAndSettle();

      expect(find.text('Hello, Ada Runner'), findsOneWidget);
    });
  }
}
