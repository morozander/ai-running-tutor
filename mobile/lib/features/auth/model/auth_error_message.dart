import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:smithy/smithy.dart' show UnknownSmithyHttpException;

/// What to tell a person about a failed auth call. The error's own text is
/// written for developers and never shown.
String authErrorMessage(
  Object error, {
  String fallback = 'Something went wrong. Please try again.',
}) => switch (error) {
  NetworkException() => 'Check your connection and try again.',
  LimitExceededException() ||
  TooManyRequestsException() ||
  TooManyFailedAttemptsException() =>
    'Too many attempts. Wait a few minutes and try again.',
  _ => fallback,
};

String signInErrorMessage(Object error) => switch (error) {
  // One message for both, so the app doesn't reveal which emails have accounts.
  AuthNotAuthorizedException() || UserNotFoundException() => _badCredentials,
  UnknownServiceException(
    underlyingException: UnknownSmithyHttpException(:final body),
  )
      when body.contains('InvalidPasswordException') =>
    _badCredentials,
  AuthValidationException() => 'Enter your email and password.',
  _ => authErrorMessage(error),
};

// Cognito answers a wrong password with NotAuthorized. cognito-local answers
// InvalidPassword, which InitiateAuth doesn't declare, so Amplify can only pass
// the raw response on.
const _badCredentials = 'Email or password is wrong.';
