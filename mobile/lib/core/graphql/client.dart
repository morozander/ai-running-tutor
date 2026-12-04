import 'package:ferry/ferry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gql_exec/gql_exec.dart';
import 'package:gql_http_link/gql_http_link.dart';

import '../auth/auth_repository.dart';
import '../config/env.dart';

bool _isUnauthenticated(Response r) =>
    r.errors?.any((e) => e.extensions?['code'] == 'UNAUTHENTICATED') ?? false;

/// Attaches `Authorization: Bearer <token>` (the only format the backend
/// accepts). On `UNAUTHENTICATED`, forces one token refresh and replays once.
Link authLink(Future<String?> Function({bool forceRefresh}) token) {
  return Link.function((request, [forward]) async* {
    Request withToken(String? t) => t == null
        ? request
        : request.updateContextEntry<HttpLinkHeaders>(
            (h) => HttpLinkHeaders(
              headers: {...?h?.headers, 'Authorization': 'Bearer $t'},
            ),
          );

    var unauthenticated = false;
    await for (final response in forward!(withToken(await token()))) {
      if (_isUnauthenticated(response)) {
        unauthenticated = true;
        break;
      }
      yield response;
    }
    if (unauthenticated) {
      yield* forward(withToken(await token(forceRefresh: true)));
    }
  });
}

final graphqlClientProvider = Provider<Client>((ref) {
  final auth = ref.watch(authRepositoryProvider);
  return Client(
    link: Link.from([
      authLink(
        ({forceRefresh = false}) => auth.idToken(forceRefresh: forceRefresh),
      ),
      HttpLink(Env.apiUrl),
    ]),
    cache: Cache(),
  );
});
