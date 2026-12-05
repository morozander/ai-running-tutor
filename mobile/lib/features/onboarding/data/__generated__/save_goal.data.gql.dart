// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/account/__generated__/onboarding_fields.data.gql.dart'
    as _i2;
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i3;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i1;

part 'save_goal.data.gql.g.dart';

abstract class GSaveGoalData
    implements Built<GSaveGoalData, GSaveGoalDataBuilder> {
  GSaveGoalData._();

  factory GSaveGoalData([void Function(GSaveGoalDataBuilder b) updates]) =
      _$GSaveGoalData;

  static void _initializeBuilder(GSaveGoalDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSaveGoalData_saveGoal get saveGoal;
  static Serializer<GSaveGoalData> get serializer => _$gSaveGoalDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveGoalData.serializer, this)
          as Map<String, dynamic>);

  static GSaveGoalData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveGoalData.serializer, json);
}

abstract class GSaveGoalData_saveGoal
    implements
        Built<GSaveGoalData_saveGoal, GSaveGoalData_saveGoalBuilder>,
        _i2.GOnboardingFields {
  GSaveGoalData_saveGoal._();

  factory GSaveGoalData_saveGoal([
    void Function(GSaveGoalData_saveGoalBuilder b) updates,
  ]) = _$GSaveGoalData_saveGoal;

  static void _initializeBuilder(GSaveGoalData_saveGoalBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GSaveGoalData_saveGoal_profile? get profile;
  static Serializer<GSaveGoalData_saveGoal> get serializer =>
      _$gSaveGoalDataSaveGoalSerializer;

  @override
  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveGoalData_saveGoal.serializer, this)
          as Map<String, dynamic>);

  static GSaveGoalData_saveGoal? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveGoalData_saveGoal.serializer, json);
}

abstract class GSaveGoalData_saveGoal_profile
    implements
        Built<
          GSaveGoalData_saveGoal_profile,
          GSaveGoalData_saveGoal_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GSaveGoalData_saveGoal_profile._();

  factory GSaveGoalData_saveGoal_profile([
    void Function(GSaveGoalData_saveGoal_profileBuilder b) updates,
  ]) = _$GSaveGoalData_saveGoal_profile;

  static void _initializeBuilder(GSaveGoalData_saveGoal_profileBuilder b) =>
      b..G__typename = 'RunnerProfile';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get dateOfBirth;
  @override
  _i3.GDistanceUnit? get distanceUnit;
  @override
  int? get weeklyDistanceMetres;
  @override
  int? get weeklyMinutes;
  @override
  int? get longestEasyMinutes;
  @override
  BuiltList<GSaveGoalData_saveGoal_profile_availability>? get availability;
  @override
  GSaveGoalData_saveGoal_profile_injuryHistory? get injuryHistory;
  @override
  _i3.GCurrentPain? get currentPain;
  @override
  _i3.GGoalTrack? get goalTrack;
  @override
  _i3.GRaceDistance? get raceDistance;
  @override
  int? get targetTimeSeconds;
  @override
  String? get goalDate;
  @override
  GSaveGoalData_saveGoal_profile_pastRace? get pastRace;
  @override
  int? get cooperResultMetres;
  @override
  _i3.GWeekday? get longRunDay;
  @override
  bool? get hasCrossTrainingAccess;
  @override
  int? get perceivedAerobicComfort;
  @override
  bool? get hasHeartRateMonitor;
  @override
  GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GSaveGoalData_saveGoal_profile_measuredMaxHeartRate? get measuredMaxHeartRate;
  static Serializer<GSaveGoalData_saveGoal_profile> get serializer =>
      _$gSaveGoalDataSaveGoalProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveGoalData_saveGoal_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveGoalData_saveGoal_profile? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSaveGoalData_saveGoal_profile.serializer,
        json,
      );
}

abstract class GSaveGoalData_saveGoal_profile_availability
    implements
        Built<
          GSaveGoalData_saveGoal_profile_availability,
          GSaveGoalData_saveGoal_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GSaveGoalData_saveGoal_profile_availability._();

  factory GSaveGoalData_saveGoal_profile_availability([
    void Function(GSaveGoalData_saveGoal_profile_availabilityBuilder b) updates,
  ]) = _$GSaveGoalData_saveGoal_profile_availability;

  static void _initializeBuilder(
    GSaveGoalData_saveGoal_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GSaveGoalData_saveGoal_profile_availability>
  get serializer => _$gSaveGoalDataSaveGoalProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveGoalData_saveGoal_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveGoalData_saveGoal_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveGoalData_saveGoal_profile_availability.serializer,
    json,
  );
}

abstract class GSaveGoalData_saveGoal_profile_injuryHistory
    implements
        Built<
          GSaveGoalData_saveGoal_profile_injuryHistory,
          GSaveGoalData_saveGoal_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GSaveGoalData_saveGoal_profile_injuryHistory._();

  factory GSaveGoalData_saveGoal_profile_injuryHistory([
    void Function(GSaveGoalData_saveGoal_profile_injuryHistoryBuilder b)
    updates,
  ]) = _$GSaveGoalData_saveGoal_profile_injuryHistory;

  static void _initializeBuilder(
    GSaveGoalData_saveGoal_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GSaveGoalData_saveGoal_profile_injuryHistory>
  get serializer => _$gSaveGoalDataSaveGoalProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveGoalData_saveGoal_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveGoalData_saveGoal_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveGoalData_saveGoal_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GSaveGoalData_saveGoal_profile_pastRace
    implements
        Built<
          GSaveGoalData_saveGoal_profile_pastRace,
          GSaveGoalData_saveGoal_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GSaveGoalData_saveGoal_profile_pastRace._();

  factory GSaveGoalData_saveGoal_profile_pastRace([
    void Function(GSaveGoalData_saveGoal_profile_pastRaceBuilder b) updates,
  ]) = _$GSaveGoalData_saveGoal_profile_pastRace;

  static void _initializeBuilder(
    GSaveGoalData_saveGoal_profile_pastRaceBuilder b,
  ) => b..G__typename = 'PastRace';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GRaceDistance get distance;
  @override
  int get timeSeconds;
  @override
  String get date;
  static Serializer<GSaveGoalData_saveGoal_profile_pastRace> get serializer =>
      _$gSaveGoalDataSaveGoalProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveGoalData_saveGoal_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveGoalData_saveGoal_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveGoalData_saveGoal_profile_pastRace.serializer,
    json,
  );
}

abstract class GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate
    implements
        Built<
          GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate,
          GSaveGoalData_saveGoal_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate._();

  factory GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate([
    void Function(
      GSaveGoalData_saveGoal_profile_lactateThresholdHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GSaveGoalData_saveGoal_profile_lactateThresholdHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate>
  get serializer =>
      _$gSaveGoalDataSaveGoalProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveGoalData_saveGoal_profile_lactateThresholdHeartRate.serializer,
    json,
  );
}

abstract class GSaveGoalData_saveGoal_profile_measuredMaxHeartRate
    implements
        Built<
          GSaveGoalData_saveGoal_profile_measuredMaxHeartRate,
          GSaveGoalData_saveGoal_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GSaveGoalData_saveGoal_profile_measuredMaxHeartRate._();

  factory GSaveGoalData_saveGoal_profile_measuredMaxHeartRate([
    void Function(GSaveGoalData_saveGoal_profile_measuredMaxHeartRateBuilder b)
    updates,
  ]) = _$GSaveGoalData_saveGoal_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GSaveGoalData_saveGoal_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GSaveGoalData_saveGoal_profile_measuredMaxHeartRate>
  get serializer =>
      _$gSaveGoalDataSaveGoalProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveGoalData_saveGoal_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveGoalData_saveGoal_profile_measuredMaxHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveGoalData_saveGoal_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
