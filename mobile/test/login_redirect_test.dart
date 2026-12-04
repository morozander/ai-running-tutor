import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:running_tutor/app/app.dart';
import 'package:running_tutor/core/auth/auth_repository.dart';

class _SignedOut extends AuthStateNotifier {
  @override
  Future<bool> build() async => false;
}

void main() {
  testWidgets('signed-out user lands on the sign-in screen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authStateProvider.overrideWith(_SignedOut.new)],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Sign in'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });
}
