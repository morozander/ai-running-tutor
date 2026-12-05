import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:running_tutor/core/auth/auth_repository.dart';

// Amplify can't run on the host, so the app-level seam can't reach this rule.
void main() {
  for (final error in <AuthException>[
    const SignedOutException('x'),
    const SessionExpiredException('x'),
    const AuthNotAuthorizedException('x'),
    const UserNotFoundException('x'),
    const PasswordResetRequiredException('x'),
    const RefreshTokenReuseException('x'),
    const UserNotConfirmedException('x'),
  ]) {
    test('${error.runtimeTypeName} ends the session', () {
      expect(isSessionDead(error), isTrue);
    });
  }

  for (final error in <AuthException>[
    const NetworkException('x'),
    const LimitExceededException('x'),
    const UnknownException('x'),
  ]) {
    test('${error.runtimeTypeName} keeps the session', () {
      expect(isSessionDead(error), isFalse);
    });
  }
}
