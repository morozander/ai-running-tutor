import 'package:flutter_riverpod/flutter_riverpod.dart';

/// For a controller whose state is a form submission.
mixin ClearsError on AsyncNotifier<void> {
  /// Forgets a failure once it no longer applies.
  void clearError() {
    if (state.hasError && !state.isLoading) state = const AsyncData(null);
  }
}
