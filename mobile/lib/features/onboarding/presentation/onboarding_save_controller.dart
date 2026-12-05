import 'dart:async';

import 'package:ferry/ferry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gql_exec/gql_exec.dart';

import '../../../core/account/__generated__/onboarding_fields.data.gql.dart';
import '../../../core/account/me_provider.dart';
import '../../../core/graphql/__generated__/schema.schema.gql.dart';
import '../../../core/graphql/client.dart';
import '../data/__generated__/finish_onboarding.req.gql.dart';
import '../data/__generated__/report_pain_stopped.req.gql.dart';
import '../data/__generated__/save_about_you.req.gql.dart';
import '../data/__generated__/save_availability.req.gql.dart';
import '../data/__generated__/save_extras.req.gql.dart';
import '../data/__generated__/save_goal.req.gql.dart';
import '../data/__generated__/save_health.req.gql.dart';
import '../data/__generated__/save_running_now.req.gql.dart';
import 'onboarding_steps.dart';

/// A day the runner can train, with its time limit.
typedef TrainingDay = ({GWeekday day, int minutes});

/// A race the runner has run.
typedef PastRace = ({GRaceDistance distance, int timeSeconds, String date});

/// A heart-rate figure with the date it was measured.
typedef HeartRate = ({int bpm, String measuredOn});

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

  // Each of the saves below is true once the server has accepted it and the
  // account's onboarding is up to date.

  Future<bool> saveAboutYou({required String dateOfBirth}) => _send(
    GSaveAboutYouReq((b) => b..vars.input.dateOfBirth = dateOfBirth),
    (data) => data.saveAboutYou,
  );

  /// Weekly running is [weeklyMinutes] or [weeklyDistanceMetres], never both.
  Future<bool> saveRunningNow({
    required GDistanceUnit distanceUnit,
    required int longestEasyMinutes,
    int? weeklyMinutes,
    int? weeklyDistanceMetres,
  }) => _send(
    GSaveRunningNowReq(
      (b) => b.vars.input
        ..distanceUnit = distanceUnit
        ..longestEasyMinutes = longestEasyMinutes
        ..weeklyMinutes = weeklyMinutes
        ..weeklyDistanceMetres = weeklyDistanceMetres,
    ),
    (data) => data.saveRunningNow,
  );

  Future<bool> saveAvailability(List<TrainingDay> days) => _send(
    GSaveAvailabilityReq(
      (b) => b.vars.input.days.addAll([
        for (final (:day, :minutes) in days)
          GAvailabilityDayInput(
            (d) => d
              ..day = day
              ..minutes = minutes,
          ),
      ]),
    ),
    (data) => data.saveAvailability,
  );

  Future<bool> saveHealth({
    required bool noPastInjuries,
    required List<String> injuries,
    required GCurrentPain currentPain,
  }) => _send(
    GSaveHealthReq((b) {
      b.vars.input
        ..noPastInjuries = noPastInjuries
        ..currentPain = currentPain;
      b.vars.input.injuries.replace(injuries);
    }),
    (data) => data.saveHealth,
  );

  Future<bool> reportPainStopped() =>
      _send(GReportPainStoppedReq(), (data) => data.reportPainStopped);

  /// An answer left null is left out, which clears it.
  Future<bool> saveGoal({
    required GGoalTrack goalTrack,
    GRaceDistance? raceDistance,
    int? targetTimeSeconds,
    String? goalDate,
  }) => _send(
    GSaveGoalReq(
      (b) => b.vars.input
        ..goalTrack = goalTrack
        ..raceDistance = raceDistance
        ..targetTimeSeconds = targetTimeSeconds
        ..goalDate = goalDate,
    ),
    (data) => data.saveGoal,
  );

  /// An answer left null is left out, which clears it.
  Future<bool> saveExtras({
    PastRace? pastRace,
    int? cooperResultMetres,
    GWeekday? longRunDay,
    bool? hasCrossTrainingAccess,
    int? perceivedAerobicComfort,
    bool? hasHeartRateMonitor,
    HeartRate? lactateThresholdHeartRate,
    HeartRate? measuredMaxHeartRate,
  }) => _send(
    GSaveExtrasReq(
      (b) => b.vars.input
        ..pastRace = pastRace == null
            ? null
            : (GPastRaceInputBuilder()
                ..distance = pastRace.distance
                ..timeSeconds = pastRace.timeSeconds
                ..date = pastRace.date)
        ..cooperResultMetres = cooperResultMetres
        ..longRunDay = longRunDay
        ..hasCrossTrainingAccess = hasCrossTrainingAccess
        ..perceivedAerobicComfort = perceivedAerobicComfort
        ..hasHeartRateMonitor = hasHeartRateMonitor
        ..lactateThresholdHeartRate = _heartRateInput(lactateThresholdHeartRate)
        ..measuredMaxHeartRate = _heartRateInput(measuredMaxHeartRate),
    ),
    (data) => data.saveExtras,
  );

  Future<bool> finish() =>
      _send(GFinishOnboardingReq(), (data) => data.finishOnboarding);

  GHeartRateInputBuilder? _heartRateInput(HeartRate? figure) => figure == null
      ? null
      : (GHeartRateInputBuilder()
          ..bpm = figure.bpm
          ..measuredOn = figure.measuredOn);

  /// Sends a step's mutation, whose answer [read] takes from the data.
  Future<bool> _send<TData, TVars>(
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
