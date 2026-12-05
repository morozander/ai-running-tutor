// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart' show StandardJsonPlugin;
import 'package:ferry_exec/ferry_exec.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    show OperationSerializer;
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    show
        GAboutYouInput,
        GAvailabilityDayInput,
        GAvailabilityInput,
        GCurrentPain,
        GDateTime,
        GDistanceUnit,
        GGoalInput,
        GGoalTrack,
        GHealthInput,
        GMissingFact,
        GOnboardingState,
        GPresignedDownloadUrlInput,
        GPresignedUploadUrlInput,
        GRaceDistance,
        GRunningNowInput,
        GUserRole,
        GWeekday;
import 'package:running_tutor/features/home/data/__generated__/me.data.gql.dart'
    show GMeData, GMeData_me;
import 'package:running_tutor/features/home/data/__generated__/me.req.gql.dart'
    show GMeReq;
import 'package:running_tutor/features/home/data/__generated__/me.var.gql.dart'
    show GMeVars;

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
  GGoalInput,
  GGoalTrack,
  GHealthInput,
  GMeData,
  GMeData_me,
  GMeReq,
  GMeVars,
  GMissingFact,
  GOnboardingState,
  GPresignedDownloadUrlInput,
  GPresignedUploadUrlInput,
  GRaceDistance,
  GRunningNowInput,
  GUserRole,
  GWeekday,
])
final Serializers serializers = _serializersBuilder.build();
