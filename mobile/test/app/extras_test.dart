import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_harness.dart';

final extrasScreen = find.widgetWithText(AppBar, 'Optional extras');

/// Every required fact given, and Finish not yet pressed.
Map<String, Object?> _atExtras([Map<String, Object?> facts = const {}]) =>
    onboardingReply('IN_PROGRESS', const [], '1990-05-17', facts);

Future<void> _open(
  WidgetTester tester,
  FakeAuthRepository auth,
  StubApi api, [
  Map<String, Object?> facts = const {},
]) async {
  auth.signedIn = true;
  api.onboarding = _atExtras(facts);
  await launch(tester, auth);
}

/// The API accepts the extras, which then read [facts], and Finish.
void _accept(StubApi api, [Map<String, Object?> facts = const {}]) {
  api.saveReplies.addAll([
    saved('saveExtras', _atExtras(facts)),
    saved(
      'finishOnboarding',
      onboardingReply('COMPLETE', const [], '1990-05-17', facts),
    ),
  ]);
}

/// The extras sent, once Finish has followed them.
Object? _sent(StubApi api) {
  expect(
    [for (final save in api.saves) save.$1],
    ['SaveExtras', 'FinishOnboarding'],
  );
  return (api.saves.first.$2! as Map<String, Object?>)['input'];
}

void main() {
  appTest('skips the extras with Finish, and lands on the home', (
    tester,
    auth,
    api,
  ) async {
    await _open(tester, auth, api);
    expect(extrasScreen, findsOneWidget);
    _accept(api);

    await press(tester, 'Finish');

    expect(home, findsOneWidget);
    expect(find.text('You have finished onboarding.'), findsOneWidget);
    expect(_sent(api), <String, Object?>{});
    // The answers to the saves are enough: `me` is asked once.
    expect(api.tokens, hasLength(3));
  });
}
