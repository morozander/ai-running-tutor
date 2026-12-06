// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart' show StandardJsonPlugin;
import 'package:ferry_exec/ferry_exec.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    show OperationSerializer;
import 'package:running_tutor/core/account/__generated__/me.data.gql.dart'
    show
        GMeData,
        GMeData_me,
        GMeData_me_onboarding,
        GMeData_me_onboarding_profile,
        GMeData_me_onboarding_profile_availability,
        GMeData_me_onboarding_profile_injuryHistory,
        GMeData_me_onboarding_profile_lactateThresholdHeartRate,
        GMeData_me_onboarding_profile_measuredMaxHeartRate,
        GMeData_me_onboarding_profile_pastRace;
import 'package:running_tutor/core/account/__generated__/me.req.gql.dart'
    show GMeReq;
import 'package:running_tutor/core/account/__generated__/me.var.gql.dart'
    show GMeVars;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.data.gql.dart'
    show
        GOnboardingFieldsData,
        GOnboardingFieldsData_profile,
        GOnboardingFieldsData_profile_availability,
        GOnboardingFieldsData_profile_injuryHistory,
        GOnboardingFieldsData_profile_lactateThresholdHeartRate,
        GOnboardingFieldsData_profile_measuredMaxHeartRate,
        GOnboardingFieldsData_profile_pastRace;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.req.gql.dart'
    show GOnboardingFieldsReq;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.var.gql.dart'
    show GOnboardingFieldsVars;
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    show
        GAboutYouInput,
        GAvailabilityDayInput,
        GAvailabilityInput,
        GCurrentPain,
        GDateTime,
        GDistanceUnit,
        GExtrasInput,
        GGoalInput,
        GGoalTrack,
        GHealthInput,
        GHeartRateInput,
        GMissingFact,
        GOnboardingState,
        GPastRaceInput,
        GPresignedDownloadUrlInput,
        GPresignedUploadUrlInput,
        GRaceDistance,
        GRunningNowInput,
        GUserRole,
        GWeekday;
import 'package:running_tutor/features/onboarding/data/__generated__/finish_onboarding.data.gql.dart'
    show
        GFinishOnboardingData,
        GFinishOnboardingData_finishOnboarding,
        GFinishOnboardingData_finishOnboarding_profile,
        GFinishOnboardingData_finishOnboarding_profile_availability,
        GFinishOnboardingData_finishOnboarding_profile_injuryHistory,
        GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate,
        GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate,
        GFinishOnboardingData_finishOnboarding_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/finish_onboarding.req.gql.dart'
    show GFinishOnboardingReq;
import 'package:running_tutor/features/onboarding/data/__generated__/finish_onboarding.var.gql.dart'
    show GFinishOnboardingVars;
import 'package:running_tutor/features/onboarding/data/__generated__/report_pain_stopped.data.gql.dart'
    show
        GReportPainStoppedData,
        GReportPainStoppedData_reportPainStopped,
        GReportPainStoppedData_reportPainStopped_profile,
        GReportPainStoppedData_reportPainStopped_profile_availability,
        GReportPainStoppedData_reportPainStopped_profile_injuryHistory,
        GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate,
        GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate,
        GReportPainStoppedData_reportPainStopped_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/report_pain_stopped.req.gql.dart'
    show GReportPainStoppedReq;
import 'package:running_tutor/features/onboarding/data/__generated__/report_pain_stopped.var.gql.dart'
    show GReportPainStoppedVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.data.gql.dart'
    show
        GSaveAboutYouData,
        GSaveAboutYouData_saveAboutYou,
        GSaveAboutYouData_saveAboutYou_profile,
        GSaveAboutYouData_saveAboutYou_profile_availability,
        GSaveAboutYouData_saveAboutYou_profile_injuryHistory,
        GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate,
        GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate,
        GSaveAboutYouData_saveAboutYou_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.req.gql.dart'
    show GSaveAboutYouReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.var.gql.dart'
    show GSaveAboutYouVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.data.gql.dart'
    show
        GSaveAvailabilityData,
        GSaveAvailabilityData_saveAvailability,
        GSaveAvailabilityData_saveAvailability_profile,
        GSaveAvailabilityData_saveAvailability_profile_availability,
        GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
        GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
        GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
        GSaveAvailabilityData_saveAvailability_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.req.gql.dart'
    show GSaveAvailabilityReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.var.gql.dart'
    show GSaveAvailabilityVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_extras.data.gql.dart'
    show
        GSaveExtrasData,
        GSaveExtrasData_saveExtras,
        GSaveExtrasData_saveExtras_profile,
        GSaveExtrasData_saveExtras_profile_availability,
        GSaveExtrasData_saveExtras_profile_injuryHistory,
        GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate,
        GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate,
        GSaveExtrasData_saveExtras_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/save_extras.req.gql.dart'
    show GSaveExtrasReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_extras.var.gql.dart'
    show GSaveExtrasVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_goal.data.gql.dart'
    show
        GSaveGoalData,
        GSaveGoalData_saveGoal,
        GSaveGoalData_saveGoal_profile,
        GSaveGoalData_saveGoal_profile_availability,
        GSaveGoalData_saveGoal_profile_injuryHistory,
        GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate,
        GSaveGoalData_saveGoal_profile_measuredMaxHeartRate,
        GSaveGoalData_saveGoal_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/save_goal.req.gql.dart'
    show GSaveGoalReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_goal.var.gql.dart'
    show GSaveGoalVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_health.data.gql.dart'
    show
        GSaveHealthData,
        GSaveHealthData_saveHealth,
        GSaveHealthData_saveHealth_profile,
        GSaveHealthData_saveHealth_profile_availability,
        GSaveHealthData_saveHealth_profile_injuryHistory,
        GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate,
        GSaveHealthData_saveHealth_profile_measuredMaxHeartRate,
        GSaveHealthData_saveHealth_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/save_health.req.gql.dart'
    show GSaveHealthReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_health.var.gql.dart'
    show GSaveHealthVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_running_now.data.gql.dart'
    show
        GSaveRunningNowData,
        GSaveRunningNowData_saveRunningNow,
        GSaveRunningNowData_saveRunningNow_profile,
        GSaveRunningNowData_saveRunningNow_profile_availability,
        GSaveRunningNowData_saveRunningNow_profile_injuryHistory,
        GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate,
        GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate,
        GSaveRunningNowData_saveRunningNow_profile_pastRace;
import 'package:running_tutor/features/onboarding/data/__generated__/save_running_now.req.gql.dart'
    show GSaveRunningNowReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_running_now.var.gql.dart'
    show GSaveRunningNowVars;

part 'serializers.gql.g.dart';

final SerializersBuilder _serializersBuilder = _$serializers.toBuilder()
  ..add(OperationSerializer())
  ..addPlugin(StandardJsonPlugin());
@SerializersFor([
  GAboutYouInput,
  GAvailabilityDayInput,
  GAvailabilityInput,
  GCurrentPain,
  GDateTime,
  GDistanceUnit,
  GExtrasInput,
  GFinishOnboardingData,
  GFinishOnboardingData_finishOnboarding,
  GFinishOnboardingData_finishOnboarding_profile,
  GFinishOnboardingData_finishOnboarding_profile_availability,
  GFinishOnboardingData_finishOnboarding_profile_injuryHistory,
  GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate,
  GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate,
  GFinishOnboardingData_finishOnboarding_profile_pastRace,
  GFinishOnboardingReq,
  GFinishOnboardingVars,
  GGoalInput,
  GGoalTrack,
  GHealthInput,
  GHeartRateInput,
  GMeData,
  GMeData_me,
  GMeData_me_onboarding,
  GMeData_me_onboarding_profile,
  GMeData_me_onboarding_profile_availability,
  GMeData_me_onboarding_profile_injuryHistory,
  GMeData_me_onboarding_profile_lactateThresholdHeartRate,
  GMeData_me_onboarding_profile_measuredMaxHeartRate,
  GMeData_me_onboarding_profile_pastRace,
  GMeReq,
  GMeVars,
  GMissingFact,
  GOnboardingFieldsData,
  GOnboardingFieldsData_profile,
  GOnboardingFieldsData_profile_availability,
  GOnboardingFieldsData_profile_injuryHistory,
  GOnboardingFieldsData_profile_lactateThresholdHeartRate,
  GOnboardingFieldsData_profile_measuredMaxHeartRate,
  GOnboardingFieldsData_profile_pastRace,
  GOnboardingFieldsReq,
  GOnboardingFieldsVars,
  GOnboardingState,
  GPastRaceInput,
  GPresignedDownloadUrlInput,
  GPresignedUploadUrlInput,
  GRaceDistance,
  GReportPainStoppedData,
  GReportPainStoppedData_reportPainStopped,
  GReportPainStoppedData_reportPainStopped_profile,
  GReportPainStoppedData_reportPainStopped_profile_availability,
  GReportPainStoppedData_reportPainStopped_profile_injuryHistory,
  GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate,
  GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate,
  GReportPainStoppedData_reportPainStopped_profile_pastRace,
  GReportPainStoppedReq,
  GReportPainStoppedVars,
  GRunningNowInput,
  GSaveAboutYouData,
  GSaveAboutYouData_saveAboutYou,
  GSaveAboutYouData_saveAboutYou_profile,
  GSaveAboutYouData_saveAboutYou_profile_availability,
  GSaveAboutYouData_saveAboutYou_profile_injuryHistory,
  GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate,
  GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate,
  GSaveAboutYouData_saveAboutYou_profile_pastRace,
  GSaveAboutYouReq,
  GSaveAboutYouVars,
  GSaveAvailabilityData,
  GSaveAvailabilityData_saveAvailability,
  GSaveAvailabilityData_saveAvailability_profile,
  GSaveAvailabilityData_saveAvailability_profile_availability,
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
  GSaveAvailabilityData_saveAvailability_profile_pastRace,
  GSaveAvailabilityReq,
  GSaveAvailabilityVars,
  GSaveExtrasData,
  GSaveExtrasData_saveExtras,
  GSaveExtrasData_saveExtras_profile,
  GSaveExtrasData_saveExtras_profile_availability,
  GSaveExtrasData_saveExtras_profile_injuryHistory,
  GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate,
  GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate,
  GSaveExtrasData_saveExtras_profile_pastRace,
  GSaveExtrasReq,
  GSaveExtrasVars,
  GSaveGoalData,
  GSaveGoalData_saveGoal,
  GSaveGoalData_saveGoal_profile,
  GSaveGoalData_saveGoal_profile_availability,
  GSaveGoalData_saveGoal_profile_injuryHistory,
  GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate,
  GSaveGoalData_saveGoal_profile_measuredMaxHeartRate,
  GSaveGoalData_saveGoal_profile_pastRace,
  GSaveGoalReq,
  GSaveGoalVars,
  GSaveHealthData,
  GSaveHealthData_saveHealth,
  GSaveHealthData_saveHealth_profile,
  GSaveHealthData_saveHealth_profile_availability,
  GSaveHealthData_saveHealth_profile_injuryHistory,
  GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate,
  GSaveHealthData_saveHealth_profile_measuredMaxHeartRate,
  GSaveHealthData_saveHealth_profile_pastRace,
  GSaveHealthReq,
  GSaveHealthVars,
  GSaveRunningNowData,
  GSaveRunningNowData_saveRunningNow,
  GSaveRunningNowData_saveRunningNow_profile,
  GSaveRunningNowData_saveRunningNow_profile_availability,
  GSaveRunningNowData_saveRunningNow_profile_injuryHistory,
  GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate,
  GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate,
  GSaveRunningNowData_saveRunningNow_profile_pastRace,
  GSaveRunningNowReq,
  GSaveRunningNowVars,
  GUserRole,
  GWeekday,
])
final Serializers serializers = _serializersBuilder.build();
