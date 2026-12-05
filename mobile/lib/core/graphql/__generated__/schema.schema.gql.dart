// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    as _i2;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i1;

part 'schema.schema.gql.g.dart';

abstract class GAboutYouInput
    implements Built<GAboutYouInput, GAboutYouInputBuilder> {
  GAboutYouInput._();

  factory GAboutYouInput([void Function(GAboutYouInputBuilder b) updates]) =
      _$GAboutYouInput;

  String get dateOfBirth;
  static Serializer<GAboutYouInput> get serializer =>
      _$gAboutYouInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GAboutYouInput.serializer, this)
          as Map<String, dynamic>);

  static GAboutYouInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GAboutYouInput.serializer, json);
}

class GCurrentPain extends EnumClass {
  const GCurrentPain._(String name) : super(name);

  static const GCurrentPain NIGGLE = _$gCurrentPainNIGGLE;

  static const GCurrentPain NONE = _$gCurrentPainNONE;

  static const GCurrentPain SHARP = _$gCurrentPainSHARP;

  static Serializer<GCurrentPain> get serializer => _$gCurrentPainSerializer;

  static BuiltSet<GCurrentPain> get values => _$gCurrentPainValues;

  static GCurrentPain valueOf(String name) => _$gCurrentPainValueOf(name);
}

abstract class GDateTime implements Built<GDateTime, GDateTimeBuilder> {
  GDateTime._();

  factory GDateTime([String? value]) =>
      _$GDateTime((b) => value != null ? (b..value = value) : b);

  String get value;
  @BuiltValueSerializer(custom: true)
  static Serializer<GDateTime> get serializer =>
      _i2.DefaultScalarSerializer<GDateTime>(
        (Object serialized) => GDateTime((serialized as String?)),
      );
}

abstract class GGoalInput implements Built<GGoalInput, GGoalInputBuilder> {
  GGoalInput._();

  factory GGoalInput([void Function(GGoalInputBuilder b) updates]) =
      _$GGoalInput;

  String? get goalDate;
  GGoalTrack get goalTrack;
  GRaceDistance? get raceDistance;
  int? get targetTimeSeconds;
  static Serializer<GGoalInput> get serializer => _$gGoalInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GGoalInput.serializer, this)
          as Map<String, dynamic>);

  static GGoalInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GGoalInput.serializer, json);
}

class GGoalTrack extends EnumClass {
  const GGoalTrack._(String name) : super(name);

  static const GGoalTrack FINISH_LINE = _$gGoalTrackFINISH_LINE;

  static const GGoalTrack LONGEVITY = _$gGoalTrackLONGEVITY;

  static const GGoalTrack PERFORMANCE = _$gGoalTrackPERFORMANCE;

  static Serializer<GGoalTrack> get serializer => _$gGoalTrackSerializer;

  static BuiltSet<GGoalTrack> get values => _$gGoalTrackValues;

  static GGoalTrack valueOf(String name) => _$gGoalTrackValueOf(name);
}

abstract class GHealthInput
    implements Built<GHealthInput, GHealthInputBuilder> {
  GHealthInput._();

  factory GHealthInput([void Function(GHealthInputBuilder b) updates]) =
      _$GHealthInput;

  GCurrentPain get currentPain;
  BuiltList<String> get injuries;
  bool get noPastInjuries;
  static Serializer<GHealthInput> get serializer => _$gHealthInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GHealthInput.serializer, this)
          as Map<String, dynamic>);

  static GHealthInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GHealthInput.serializer, json);
}

class GMissingFact extends EnumClass {
  const GMissingFact._(String name) : super(name);

  static const GMissingFact AVAILABILITY = _$gMissingFactAVAILABILITY;

  static const GMissingFact CURRENT_PAIN = _$gMissingFactCURRENT_PAIN;

  static const GMissingFact DATE_OF_BIRTH = _$gMissingFactDATE_OF_BIRTH;

  static const GMissingFact GOAL_TRACK = _$gMissingFactGOAL_TRACK;

  static const GMissingFact INJURY_HISTORY = _$gMissingFactINJURY_HISTORY;

  static const GMissingFact LONGEST_EASY_TIME = _$gMissingFactLONGEST_EASY_TIME;

  static const GMissingFact RACE_DISTANCE = _$gMissingFactRACE_DISTANCE;

  static const GMissingFact TARGET_TIME = _$gMissingFactTARGET_TIME;

  static const GMissingFact WEEKLY_VOLUME = _$gMissingFactWEEKLY_VOLUME;

  static Serializer<GMissingFact> get serializer => _$gMissingFactSerializer;

  static BuiltSet<GMissingFact> get values => _$gMissingFactValues;

  static GMissingFact valueOf(String name) => _$gMissingFactValueOf(name);
}

class GOnboardingState extends EnumClass {
  const GOnboardingState._(String name) : super(name);

  static const GOnboardingState COMPLETE = _$gOnboardingStateCOMPLETE;

  static const GOnboardingState IN_PROGRESS = _$gOnboardingStateIN_PROGRESS;

  static const GOnboardingState NOT_STARTED = _$gOnboardingStateNOT_STARTED;

  static const GOnboardingState SHARP_PAIN = _$gOnboardingStateSHARP_PAIN;

  static const GOnboardingState UNDER_18 = _$gOnboardingStateUNDER_18;

  static Serializer<GOnboardingState> get serializer =>
      _$gOnboardingStateSerializer;

  static BuiltSet<GOnboardingState> get values => _$gOnboardingStateValues;

  static GOnboardingState valueOf(String name) =>
      _$gOnboardingStateValueOf(name);
}

abstract class GPresignedDownloadUrlInput
    implements
        Built<GPresignedDownloadUrlInput, GPresignedDownloadUrlInputBuilder> {
  GPresignedDownloadUrlInput._();

  factory GPresignedDownloadUrlInput([
    void Function(GPresignedDownloadUrlInputBuilder b) updates,
  ]) = _$GPresignedDownloadUrlInput;

  String get key;
  static Serializer<GPresignedDownloadUrlInput> get serializer =>
      _$gPresignedDownloadUrlInputSerializer;

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GPresignedDownloadUrlInput.serializer,
    this,
  ) as Map<String, dynamic>);

  static GPresignedDownloadUrlInput? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GPresignedDownloadUrlInput.serializer, json);
}

abstract class GPresignedUploadUrlInput
    implements
        Built<GPresignedUploadUrlInput, GPresignedUploadUrlInputBuilder> {
  GPresignedUploadUrlInput._();

  factory GPresignedUploadUrlInput([
    void Function(GPresignedUploadUrlInputBuilder b) updates,
  ]) = _$GPresignedUploadUrlInput;

  String get contentType;
  String? get folder;
  static Serializer<GPresignedUploadUrlInput> get serializer =>
      _$gPresignedUploadUrlInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GPresignedUploadUrlInput.serializer, this)
          as Map<String, dynamic>);

  static GPresignedUploadUrlInput? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GPresignedUploadUrlInput.serializer, json);
}

class GRaceDistance extends EnumClass {
  const GRaceDistance._(String name) : super(name);

  static const GRaceDistance FIVE_K = _$gRaceDistanceFIVE_K;

  static const GRaceDistance HALF_MARATHON = _$gRaceDistanceHALF_MARATHON;

  static const GRaceDistance MARATHON = _$gRaceDistanceMARATHON;

  static const GRaceDistance TEN_K = _$gRaceDistanceTEN_K;

  static Serializer<GRaceDistance> get serializer => _$gRaceDistanceSerializer;

  static BuiltSet<GRaceDistance> get values => _$gRaceDistanceValues;

  static GRaceDistance valueOf(String name) => _$gRaceDistanceValueOf(name);
}

class GUserRole extends EnumClass {
  const GUserRole._(String name) : super(name);

  static const GUserRole ADMIN = _$gUserRoleADMIN;

  static const GUserRole USER = _$gUserRoleUSER;

  static Serializer<GUserRole> get serializer => _$gUserRoleSerializer;

  static BuiltSet<GUserRole> get values => _$gUserRoleValues;

  static GUserRole valueOf(String name) => _$gUserRoleValueOf(name);
}

const Map<String, Set<String>> possibleTypesMap = {};
