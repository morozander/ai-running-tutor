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

part 'save_health.data.gql.g.dart';

abstract class GSaveHealthData
    implements Built<GSaveHealthData, GSaveHealthDataBuilder> {
  GSaveHealthData._();

  factory GSaveHealthData([void Function(GSaveHealthDataBuilder b) updates]) =
      _$GSaveHealthData;

  static void _initializeBuilder(GSaveHealthDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSaveHealthData_saveHealth get saveHealth;
  static Serializer<GSaveHealthData> get serializer =>
      _$gSaveHealthDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveHealthData.serializer, this)
          as Map<String, dynamic>);

  static GSaveHealthData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveHealthData.serializer, json);
}

abstract class GSaveHealthData_saveHealth
    implements
        Built<GSaveHealthData_saveHealth, GSaveHealthData_saveHealthBuilder>,
        _i2.GOnboardingFields {
  GSaveHealthData_saveHealth._();

  factory GSaveHealthData_saveHealth([
    void Function(GSaveHealthData_saveHealthBuilder b) updates,
  ]) = _$GSaveHealthData_saveHealth;

  static void _initializeBuilder(GSaveHealthData_saveHealthBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GSaveHealthData_saveHealth_profile? get profile;
  static Serializer<GSaveHealthData_saveHealth> get serializer =>
      _$gSaveHealthDataSaveHealthSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GSaveHealthData_saveHealth.serializer, json);
}

abstract class GSaveHealthData_saveHealth_profile
    implements
        Built<
          GSaveHealthData_saveHealth_profile,
          GSaveHealthData_saveHealth_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GSaveHealthData_saveHealth_profile._();

  factory GSaveHealthData_saveHealth_profile([
    void Function(GSaveHealthData_saveHealth_profileBuilder b) updates,
  ]) = _$GSaveHealthData_saveHealth_profile;

  static void _initializeBuilder(GSaveHealthData_saveHealth_profileBuilder b) =>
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
  BuiltList<GSaveHealthData_saveHealth_profile_availability>? get availability;
  @override
  GSaveHealthData_saveHealth_profile_injuryHistory? get injuryHistory;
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
  GSaveHealthData_saveHealth_profile_pastRace? get pastRace;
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
  GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GSaveHealthData_saveHealth_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GSaveHealthData_saveHealth_profile> get serializer =>
      _$gSaveHealthDataSaveHealthProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveHealthData_saveHealth_profile.serializer,
    json,
  );
}

abstract class GSaveHealthData_saveHealth_profile_availability
    implements
        Built<
          GSaveHealthData_saveHealth_profile_availability,
          GSaveHealthData_saveHealth_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GSaveHealthData_saveHealth_profile_availability._();

  factory GSaveHealthData_saveHealth_profile_availability([
    void Function(GSaveHealthData_saveHealth_profile_availabilityBuilder b)
    updates,
  ]) = _$GSaveHealthData_saveHealth_profile_availability;

  static void _initializeBuilder(
    GSaveHealthData_saveHealth_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GSaveHealthData_saveHealth_profile_availability>
  get serializer => _$gSaveHealthDataSaveHealthProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveHealthData_saveHealth_profile_availability.serializer,
    json,
  );
}

abstract class GSaveHealthData_saveHealth_profile_injuryHistory
    implements
        Built<
          GSaveHealthData_saveHealth_profile_injuryHistory,
          GSaveHealthData_saveHealth_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GSaveHealthData_saveHealth_profile_injuryHistory._();

  factory GSaveHealthData_saveHealth_profile_injuryHistory([
    void Function(GSaveHealthData_saveHealth_profile_injuryHistoryBuilder b)
    updates,
  ]) = _$GSaveHealthData_saveHealth_profile_injuryHistory;

  static void _initializeBuilder(
    GSaveHealthData_saveHealth_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GSaveHealthData_saveHealth_profile_injuryHistory>
  get serializer => _$gSaveHealthDataSaveHealthProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveHealthData_saveHealth_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GSaveHealthData_saveHealth_profile_pastRace
    implements
        Built<
          GSaveHealthData_saveHealth_profile_pastRace,
          GSaveHealthData_saveHealth_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GSaveHealthData_saveHealth_profile_pastRace._();

  factory GSaveHealthData_saveHealth_profile_pastRace([
    void Function(GSaveHealthData_saveHealth_profile_pastRaceBuilder b) updates,
  ]) = _$GSaveHealthData_saveHealth_profile_pastRace;

  static void _initializeBuilder(
    GSaveHealthData_saveHealth_profile_pastRaceBuilder b,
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
  static Serializer<GSaveHealthData_saveHealth_profile_pastRace>
  get serializer => _$gSaveHealthDataSaveHealthProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveHealthData_saveHealth_profile_pastRace.serializer,
    json,
  );
}

abstract class GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate
    implements
        Built<
          GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate,
          GSaveHealthData_saveHealth_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate._();

  factory GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate([
    void Function(
      GSaveHealthData_saveHealth_profile_lactateThresholdHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GSaveHealthData_saveHealth_profile_lactateThresholdHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<
    GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gSaveHealthDataSaveHealthProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveHealthData_saveHealth_profile_lactateThresholdHeartRate.serializer,
    json,
  );
}

abstract class GSaveHealthData_saveHealth_profile_measuredMaxHeartRate
    implements
        Built<
          GSaveHealthData_saveHealth_profile_measuredMaxHeartRate,
          GSaveHealthData_saveHealth_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GSaveHealthData_saveHealth_profile_measuredMaxHeartRate._();

  factory GSaveHealthData_saveHealth_profile_measuredMaxHeartRate([
    void Function(
      GSaveHealthData_saveHealth_profile_measuredMaxHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveHealthData_saveHealth_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GSaveHealthData_saveHealth_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GSaveHealthData_saveHealth_profile_measuredMaxHeartRate>
  get serializer =>
      _$gSaveHealthDataSaveHealthProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveHealthData_saveHealth_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveHealthData_saveHealth_profile_measuredMaxHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveHealthData_saveHealth_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
