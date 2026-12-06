// Field rules and their copy, the same as the web's schemas in
// `frontend/src/features/auth/schemas`. Each returns null for a valid value.

/// The user pool's policy (iaac cognito `password_policy`). No symbol required.
const passwordRule =
    'At least 8 characters, with an uppercase letter, a lowercase letter and a '
    'number.';

/// Zod's `z.email()` pattern, so both clients accept the same addresses.
final _email = RegExp(
  r"^(?!\.)(?!.*\.\.)([A-Za-z0-9_'+\-\.]*)[A-Za-z0-9_+-]@"
  r'([A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$',
);

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Enter your email.';
  if (!_email.hasMatch(email)) return 'Enter a valid email address.';
  return null;
}

String? validateNewPassword(String? value) {
  final password = value ?? '';
  if (password.length < 8) return 'Use at least 8 characters.';
  if (!password.contains(RegExp('[A-Z]'))) return 'Add an uppercase letter.';
  if (!password.contains(RegExp('[a-z]'))) return 'Add a lowercase letter.';
  if (!password.contains(RegExp('[0-9]'))) return 'Add a number.';
  return null;
}

/// No password rules here: sign-in only needs something to check.
String? validateCurrentPassword(String? value) =>
    (value ?? '').isEmpty ? 'Enter your password.' : null;

String? validateCode(String? value) =>
    (value?.trim() ?? '').isEmpty ? 'Enter the code from your email.' : null;
