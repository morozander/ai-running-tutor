import 'dart:async';

import 'package:ferry/ferry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gql_exec/gql_exec.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/account/me_provider.dart';
import '../../../core/graphql/client.dart';
import 'onboarding_steps.dart';

/// The server's refusals of a whole step, by their stable codes.
const _refusals = {
  'ONBOARDING_UNDER_18': 'No plan is offered under 18.',
  'ONBOARDING_SHARP_PAIN': 'Stop running and see a clinician.',
  'ONBOARDING_COMPLETE': 'Onboarding is already complete.',
  'ONBOARDING_FACTS_MISSING': 'Some required answers are still missing.',
};

/// Why a step was not saved.
sealed class SaveFailure implements Exception {
  const SaveFailure();

  factory SaveFailure.of(List<GraphQLError>? errors) {
    final first = errors?.firstOrNull;
    if (first == null) return const SaveFailed();
    final extensions = first.extensions;
    if (extensions?['field'] case final String field) {
      return FieldRefused(field, first.message);
    }
    final refusal = _refusals[extensions?['code']];
    return refusal == null ? const SaveFailed() : StepRefused(refusal);
  }
}

/// One answer was refused, with the server's rule for it.
final class FieldRefused extends SaveFailure {
  const FieldRefused(this.field, this.message);

  /// The name of the field in the step's input.
  final String field;
  final String message;
}

/// The whole step was refused, so the screen it came from is out of date.
final class StepRefused extends SaveFailure {
  const StepRefused(this.message);

  final String message;
}

final class SaveFailed extends SaveFailure {
  const SaveFailed();
}

/// The state of one step's save: idle, in flight or failed with a [SaveFailure].
class OnboardingSaveController extends AsyncNotifier<void> {
  OnboardingSaveController(this.step);

  final OnboardingStep step;

  @override
  FutureOr<void> build() {}

  /// Sends a step's mutation, whose answer [read] takes from the data. True once
  /// the server has accepted it and the account's onboarding is up to date.
  Future<bool> save<TData, TVars>(
    OperationRequest<TData, TVars> request,
    GOnboardingFields Function(TData data) read,
  ) async {
    final accountId = ref.read(meProvider).value?.id;
    if (state.isLoading || accountId == null) return false;
    final client = ref.read(graphqlClientProvider);
    final me = ref.read(meProvider.notifier);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final response = await client.request(request).first;
      final data = response.data;
      if (data == null || response.hasErrors) {
        throw SaveFailure.of(response.graphqlErrors);
      }
      return read(data);
    });
    final saved = result.value;
    if (saved != null) me.onboardingSaved(accountId, saved);
    if (result.error is StepRefused) me.askAgain();
    if (ref.mounted) {
      state = result.hasError
          ? AsyncError(result.error!, result.stackTrace!)
          : const AsyncData(null);
    }
    return saved != null;
  }

  /// Forgets a failure once it no longer applies.
  void clearError() {
    if (state.hasError && !state.isLoading) state = const AsyncData(null);
  }
}

final onboardingSaveProvider = AsyncNotifierProvider.autoDispose
    .family<OnboardingSaveController, void, OnboardingStep>(
      OnboardingSaveController.new,
    );
