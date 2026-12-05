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

abstract class GAvailabilityDayInput
    implements Built<GAvailabilityDayInput, GAvailabilityDayInputBuilder> {
  GAvailabilityDayInput._();

  factory GAvailabilityDayInput([
    void Function(GAvailabilityDayInputBuilder b) updates,
  ]) = _$GAvailabilityDayInput;

  GWeekday get day;
  int get minutes;
  static Serializer<GAvailabilityDayInput> get serializer =>
      _$gAvailabilityDayInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GAvailabilityDayInput.serializer, this)
          as Map<String, dynamic>);

  static GAvailabilityDayInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GAvailabilityDayInput.serializer, json);
}

abstract class GAvailabilityInput
    implements Built<GAvailabilityInput, GAvailabilityInputBuilder> {
  GAvailabilityInput._();

  factory GAvailabilityInput([
    void Function(GAvailabilityInputBuilder b) updates,
  ]) = _$GAvailabilityInput;

  BuiltList<GAvailabilityDayInput> get days;
  static Serializer<GAvailabilityInput> get serializer =>
      _$gAvailabilityInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GAvailabilityInput.serializer, this)
          as Map<String, dynamic>);

  static GAvailabilityInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GAvailabilityInput.serializer, json);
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

class GDistanceUnit extends EnumClass {
  const GDistanceUnit._(String name) : super(name);

  static const GDistanceUnit KILOMETRES = _$gDistanceUnitKILOMETRES;

  static const GDistanceUnit MILES = _$gDistanceUnitMILES;

  static Serializer<GDistanceUnit> get serializer => _$gDistanceUnitSerializer;

  static BuiltSet<GDistanceUnit> get values => _$gDistanceUnitValues;

  static GDistanceUnit valueOf(String name) => _$gDistanceUnitValueOf(name);
}

abstract class GExtrasInput
    implements Built<GExtrasInput, GExtrasInputBuilder> {
  GExtrasInput._();

  factory GExtrasInput([void Function(GExtrasInputBuilder b) updates]) =
      _$GExtrasInput;

  int? get cooperResultMetres;
  bool? get hasCrossTrainingAccess;
  bool? get hasHeartRateMonitor;
  GHeartRateInput? get lactateThresholdHeartRate;
  GWeekday? get longRunDay;
  GHeartRateInput? get measuredMaxHeartRate;
  GPastRaceInput? get pastRace;
  int? get perceivedAerobicComfort;
  static Serializer<GExtrasInput> get serializer => _$gExtrasInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GExtrasInput.serializer, this)
          as Map<String, dynamic>);

  static GExtrasInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GExtrasInput.serializer, json);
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

abstract class GHeartRateInput
    implements Built<GHeartRateInput, GHeartRateInputBuilder> {
  GHeartRateInput._();

  factory GHeartRateInput([void Function(GHeartRateInputBuilder b) updates]) =
      _$GHeartRateInput;

  int get bpm;
  String get measuredOn;
  static Serializer<GHeartRateInput> get serializer =>
      _$gHeartRateInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GHeartRateInput.serializer, this)
          as Map<String, dynamic>);

  static GHeartRateInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GHeartRateInput.serializer, json);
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

abstract class GPastRaceInput
    implements Built<GPastRaceInput, GPastRaceInputBuilder> {
  GPastRaceInput._();

  factory GPastRaceInput([void Function(GPastRaceInputBuilder b) updates]) =
      _$GPastRaceInput;

  String get date;
  GRaceDistance get distance;
  int get timeSeconds;
  static Serializer<GPastRaceInput> get serializer =>
      _$gPastRaceInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GPastRaceInput.serializer, this)
          as Map<String, dynamic>);

  static GPastRaceInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GPastRaceInput.serializer, json);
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

abstract class GRunningNowInput
    implements Built<GRunningNowInput, GRunningNowInputBuilder> {
  GRunningNowInput._();

  factory GRunningNowInput([void Function(GRunningNowInputBuilder b) updates]) =
      _$GRunningNowInput;

  GDistanceUnit get distanceUnit;
  int get longestEasyMinutes;
  int? get weeklyDistanceMetres;
  int? get weeklyMinutes;
  static Serializer<GRunningNowInput> get serializer =>
      _$gRunningNowInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GRunningNowInput.serializer, this)
          as Map<String, dynamic>);

  static GRunningNowInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GRunningNowInput.serializer, json);
}

class GUserRole extends EnumClass {
  const GUserRole._(String name) : super(name);

  static const GUserRole ADMIN = _$gUserRoleADMIN;

  static const GUserRole USER = _$gUserRoleUSER;

  static Serializer<GUserRole> get serializer => _$gUserRoleSerializer;

  static BuiltSet<GUserRole> get values => _$gUserRoleValues;

  static GUserRole valueOf(String name) => _$gUserRoleValueOf(name);
}

class GWeekday extends EnumClass {
  const GWeekday._(String name) : super(name);

  static const GWeekday FRIDAY = _$gWeekdayFRIDAY;

  static const GWeekday MONDAY = _$gWeekdayMONDAY;

  static const GWeekday SATURDAY = _$gWeekdaySATURDAY;

  static const GWeekday SUNDAY = _$gWeekdaySUNDAY;

  static const GWeekday THURSDAY = _$gWeekdayTHURSDAY;

  static const GWeekday TUESDAY = _$gWeekdayTUESDAY;

  static const GWeekday WEDNESDAY = _$gWeekdayWEDNESDAY;

  static Serializer<GWeekday> get serializer => _$gWeekdaySerializer;

  static BuiltSet<GWeekday> get values => _$gWeekdayValues;

  static GWeekday valueOf(String name) => _$gWeekdayValueOf(name);
}

const Map<String, Set<String>> possibleTypesMap = {};
