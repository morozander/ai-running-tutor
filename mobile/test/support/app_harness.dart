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
