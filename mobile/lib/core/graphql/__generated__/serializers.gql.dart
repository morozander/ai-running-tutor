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
        GMeData_me_onboarding_profile;
import 'package:running_tutor/core/account/__generated__/me.req.gql.dart'
    show GMeReq;
import 'package:running_tutor/core/account/__generated__/me.var.gql.dart'
    show GMeVars;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.data.gql.dart'
    show GOnboardingFieldsData, GOnboardingFieldsData_profile;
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
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.data.gql.dart'
    show
        GSaveAboutYouData,
        GSaveAboutYouData_saveAboutYou,
        GSaveAboutYouData_saveAboutYou_profile;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.req.gql.dart'
    show GSaveAboutYouReq;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.var.gql.dart'
    show GSaveAboutYouVars;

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
  GMeReq,
  GMeVars,
  GMissingFact,
  GOnboardingFieldsData,
  GOnboardingFieldsData_profile,
  GOnboardingFieldsReq,
  GOnboardingFieldsVars,
  GOnboardingState,
  GPastRaceInput,
  GPresignedDownloadUrlInput,
  GPresignedUploadUrlInput,
  GRaceDistance,
  GRunningNowInput,
  GSaveAboutYouData,
  GSaveAboutYouData_saveAboutYou,
  GSaveAboutYouData_saveAboutYou_profile,
  GSaveAboutYouReq,
  GSaveAboutYouVars,
  GUserRole,
  GWeekday,
])
final Serializers serializers = _serializersBuilder.build();
