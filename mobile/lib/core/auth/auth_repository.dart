import 'dart:convert';

import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/env.dart';

/// Wraps Amplify. Amplify owns token storage (Keychain/Keystore) and refresh —
/// never persist tokens elsewhere.
class AuthRepository {
  static Future<void> configure() async {
    final endpoint = Env.cognitoEndpoint;
    final config = {
      'auth': {
        'plugins': {
          'awsCognitoAuthPlugin': {
            'CognitoUserPool': {
              'Default': {
                'PoolId': Env.cognitoUserPoolId,
                'AppClientId': Env.cognitoClientId,
                'Region': Env.awsRegion,
                if (endpoint.isNotEmpty) 'Endpoint': endpoint,
              },
            },
          },
        },
      },
    };
    await Amplify.addPlugin(AmplifyAuthCognito());
    await Amplify.configure(jsonEncode(config));
  }

  Future<bool> isSignedIn() async {
    final session = await Amplify.Auth.fetchAuthSession();
    return session.isSignedIn;
  }

  Future<void> signIn(String email, String password) async {
    final result = await Amplify.Auth.signIn(
      username: email,
      password: password,
    );
    if (!result.isSignedIn) {
      throw StateError('Additional sign-in step required');
    }
  }

  Future<void> signOut() => Amplify.Auth.signOut();

  /// Bearer token for the backend `AuthGuard`. Amplify serves it from cache and
  /// refreshes when expired; [forceRefresh] is for the reactive 401 path only.
  Future<String?> idToken({bool forceRefresh = false}) async {
    final session = await Amplify.Auth.fetchAuthSession(
      options: FetchAuthSessionOptions(forceRefresh: forceRefresh),
    ) as CognitoAuthSession;
    return session.userPoolTokensResult.valueOrNull?.idToken.raw;
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (_) => AuthRepository(),
);

/// Signed-in state; the router listens to it. Call [refresh] after sign in/out.
class AuthStateNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() => ref.read(authRepositoryProvider).isSignedIn();

  Future<void> signIn(String email, String password) async {
    await ref.read(authRepositoryProvider).signIn(email, password);
    state = const AsyncData(true);
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncData(false);
  }
}

final authStateProvider = AsyncNotifierProvider<AuthStateNotifier, bool>(
  AuthStateNotifier.new,
);
