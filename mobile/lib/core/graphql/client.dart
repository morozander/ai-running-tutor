import 'package:ferry/ferry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gql_exec/gql_exec.dart';
import 'package:gql_http_link/gql_http_link.dart';

import '../auth/auth_repository.dart';
import '../config/env.dart';

/// `extensions.code` values that mean the API did not accept who we are.
const _authCodes = {
  'TOKEN_NOT_PROVIDED',
  'TOKEN_EXPIRED',
  'TOKEN_INVALID',
  'UNAUTHENTICATED',
};

String? _authCode(Response response) => response.errors
    ?.map((error) => error.extensions?['code'])
    .whereType<String>()
    .where(_authCodes.contains)
    .firstOrNull;

/// Attaches `Authorization: Bearer <token>` (the only format the backend
/// accepts). `TOKEN_EXPIRED` gets one forced refresh and replay; every other auth
/// rejection ends the session. Network errors are not rejections.
Link authLink(
  Future<String?> Function({bool forceRefresh}) token, {
  required void Function() onSessionEnded,
}) {
  return Link.function((request, [forward]) async* {
    Stream<Response> send(String? t) => forward!(
      t == null
          ? request
          : request.updateContextEntry<HttpLinkHeaders>(
              (h) => HttpLinkHeaders(
                headers: {...?h?.headers, 'Authorization': 'Bearer $t'},
              ),
            ),
    );

    await for (final response in send(await token())) {
      final code = _authCode(response);
      if (code == null) {
        yield response;
        continue;
      }
      if (code == 'TOKEN_EXPIRED') {
        final fresh = await token(forceRefresh: true);
        if (fresh != null) {
          await for (final replayed in send(fresh)) {
            if (_authCode(replayed) != null) onSessionEnded();
            yield replayed;
          }
          return;
        }
      }
      onSessionEnded();
      yield response;
      return;
    }
  });
}

final graphqlClientProvider = Provider<Client>((ref) {
  final auth = ref.watch(authRepositoryProvider);
  return Client(
    link: Link.from([
      authLink(
        ({forceRefresh = false}) => auth.idToken(forceRefresh: forceRefresh),
        onSessionEnded: () => ref.read(authStateProvider.notifier).signOut(),
      ),
      HttpLink(Env.apiUrl),
    ]),
    cache: Cache(),
  );
});
