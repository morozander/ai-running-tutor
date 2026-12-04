// Values come from `--dart-define-from-file=.env.json` (see .env.example.json).
// Missing required values fail the boot with the variable's name.
class Env {
  const Env._();

  static const apiUrl = String.fromEnvironment('API_URL');
  static const cognitoUserPoolId = String.fromEnvironment(
    'COGNITO_USER_POOL_ID',
  );
  static const cognitoClientId = String.fromEnvironment('COGNITO_CLIENT_ID');
  static const awsRegion = String.fromEnvironment('AWS_REGION');

  /// Local dev only: point Amplify at cognito-local. Empty in real envs.
  static const cognitoEndpoint = String.fromEnvironment('COGNITO_ENDPOINT');

  static void validate() {
    final missing = <String, String>{
      'API_URL': apiUrl,
      'COGNITO_USER_POOL_ID': cognitoUserPoolId,
      'COGNITO_CLIENT_ID': cognitoClientId,
      'AWS_REGION': awsRegion,
    }.entries.where((e) => e.value.isEmpty).map((e) => e.key);
    if (missing.isNotEmpty) {
      throw StateError('Missing --dart-define values: ${missing.join(', ')}');
    }
  }
}
