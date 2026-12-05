import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

/// What to tell a person about a failed auth call. The error's own text is
/// written for developers and never shown.
String authErrorMessage(Object error) => switch (error) {
  // One message for both, so the app doesn't reveal which emails have accounts.
  AuthNotAuthorizedException() ||
  UserNotFoundException() => 'Email or password is wrong.',
  AuthValidationException() => 'Enter your email and password.',
  NetworkException() => 'Check your connection and try again.',
  _ => 'Something went wrong. Please try again.',
};
