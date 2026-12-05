import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import 'pending_account.dart';

/// Goes wherever [step] says. Take [router] and [messenger] before awaiting it.
void followNewAccountStep(
  NewAccountStep step,
  GoRouter router,
  ScaffoldMessengerState messenger,
) {
  switch (step) {
    case NewAccountStep.none:
      return;
    case NewAccountStep.confirm:
      router.go(Routes.confirmSignUp);
    case NewAccountStep.signIn:
      router.go(Routes.signIn);
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Your account is ready. Sign in to continue.'),
        ),
      );
  }
}
