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

/// The only fake inside the app: Amplify/Cognito behind the repository.
class FakeAuthRepository implements AuthRepository {
  bool signedIn = false;
  Object? signInError;
  String? token = 'id-token';

  /// What a forced refresh yields: a new token, nothing (the session is over)
  /// or [refreshError] (it could not be attempted).
  String? refreshedToken = 'fresh-token';
  Object? refreshError;

  @override
  Future<bool> isSignedIn() async => signedIn;

  @override
  Future<void> signIn(String email, String password) async {
    if (signInError case final error?) throw error;
    signedIn = true;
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

    await navigate(tester, '/sign-up/confirm');
    expect(find.widgetWithText(AppBar, 'Confirm your email'), findsOneWidget);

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
