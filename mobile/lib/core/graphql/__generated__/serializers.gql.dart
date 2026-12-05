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
        GMeData_me_onboarding_profile_injuryHistory;
import 'package:running_tutor/core/account/__generated__/me.req.gql.dart'
    show GMeReq;
import 'package:running_tutor/core/account/__generated__/me.var.gql.dart'
    show GMeVars;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.data.gql.dart'
    show
        GOnboardingFieldsData,
        GOnboardingFieldsData_profile,
        GOnboardingFieldsData_profile_availability,
        GOnboardingFieldsData_profile_injuryHistory;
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
import 'package:running_tutor/features/onboarding/data/__generated__/report_pain_stopped.data.gql.dart'
    show
        GReportPainStoppedData,
        GReportPainStoppedData_reportPainStopped,
        GReportPainStoppedData_reportPainStopped_profile,
        GReportPainStoppedData_reportPainStopped_profile_availability,
        GReportPainStoppedData_reportPainStopped_profile_injuryHistory;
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
        GSaveAboutYouData_saveAboutYou_profile_injuryHistory;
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
        GSaveAvailabilityData_saveAvailability_profile_injuryHistory;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.req.gql.dart'
    show GSaveAvailabilityReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.var.gql.dart'
    show GSaveAvailabilityVars;
import 'package:running_tutor/features/onboarding/data/__generated__/save_goal.data.gql.dart'
    show
        GSaveGoalData,
        GSaveGoalData_saveGoal,
        GSaveGoalData_saveGoal_profile,
        GSaveGoalData_saveGoal_profile_availability,
        GSaveGoalData_saveGoal_profile_injuryHistory;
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
        GSaveHealthData_saveHealth_profile_injuryHistory;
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
        GSaveRunningNowData_saveRunningNow_profile_injuryHistory;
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
  GMeReq,
  GMeVars,
  GMissingFact,
  GOnboardingFieldsData,
  GOnboardingFieldsData_profile,
  GOnboardingFieldsData_profile_availability,
  GOnboardingFieldsData_profile_injuryHistory,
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
  GReportPainStoppedReq,
  GReportPainStoppedVars,
  GRunningNowInput,
  GSaveAboutYouData,
  GSaveAboutYouData_saveAboutYou,
  GSaveAboutYouData_saveAboutYou_profile,
  GSaveAboutYouData_saveAboutYou_profile_availability,
  GSaveAboutYouData_saveAboutYou_profile_injuryHistory,
  GSaveAboutYouReq,
  GSaveAboutYouVars,
  GSaveAvailabilityData,
  GSaveAvailabilityData_saveAvailability,
  GSaveAvailabilityData_saveAvailability_profile,
  GSaveAvailabilityData_saveAvailability_profile_availability,
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
  GSaveAvailabilityReq,
  GSaveAvailabilityVars,
  GSaveGoalData,
  GSaveGoalData_saveGoal,
  GSaveGoalData_saveGoal_profile,
  GSaveGoalData_saveGoal_profile_availability,
  GSaveGoalData_saveGoal_profile_injuryHistory,
  GSaveGoalReq,
  GSaveGoalVars,
  GSaveHealthData,
  GSaveHealthData_saveHealth,
  GSaveHealthData_saveHealth_profile,
  GSaveHealthData_saveHealth_profile_availability,
  GSaveHealthData_saveHealth_profile_injuryHistory,
  GSaveHealthReq,
  GSaveHealthVars,
  GSaveRunningNowData,
  GSaveRunningNowData_saveRunningNow,
  GSaveRunningNowData_saveRunningNow_profile,
  GSaveRunningNowData_saveRunningNow_profile_availability,
  GSaveRunningNowData_saveRunningNow_profile_injuryHistory,
  GSaveRunningNowReq,
  GSaveRunningNowVars,
  GUserRole,
  GWeekday,
])
final Serializers serializers = _serializersBuilder.build();
