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

part 'save_availability.data.gql.g.dart';

abstract class GSaveAvailabilityData
    implements Built<GSaveAvailabilityData, GSaveAvailabilityDataBuilder> {
  GSaveAvailabilityData._();

  factory GSaveAvailabilityData([
    void Function(GSaveAvailabilityDataBuilder b) updates,
  ]) = _$GSaveAvailabilityData;

  static void _initializeBuilder(GSaveAvailabilityDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSaveAvailabilityData_saveAvailability get saveAvailability;
  static Serializer<GSaveAvailabilityData> get serializer =>
      _$gSaveAvailabilityDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveAvailabilityData.serializer, this)
          as Map<String, dynamic>);

  static GSaveAvailabilityData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveAvailabilityData.serializer, json);
}

abstract class GSaveAvailabilityData_saveAvailability
    implements
        Built<
          GSaveAvailabilityData_saveAvailability,
          GSaveAvailabilityData_saveAvailabilityBuilder
        >,
        _i2.GOnboardingFields {
  GSaveAvailabilityData_saveAvailability._();

  factory GSaveAvailabilityData_saveAvailability([
    void Function(GSaveAvailabilityData_saveAvailabilityBuilder b) updates,
  ]) = _$GSaveAvailabilityData_saveAvailability;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailabilityBuilder b,
  ) => b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GSaveAvailabilityData_saveAvailability_profile? get profile;
  static Serializer<GSaveAvailabilityData_saveAvailability> get serializer =>
      _$gSaveAvailabilityDataSaveAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability.serializer,
    json,
  );
}

abstract class GSaveAvailabilityData_saveAvailability_profile
    implements
        Built<
          GSaveAvailabilityData_saveAvailability_profile,
          GSaveAvailabilityData_saveAvailability_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GSaveAvailabilityData_saveAvailability_profile._();

  factory GSaveAvailabilityData_saveAvailability_profile([
    void Function(GSaveAvailabilityData_saveAvailability_profileBuilder b)
    updates,
  ]) = _$GSaveAvailabilityData_saveAvailability_profile;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailability_profileBuilder b,
  ) => b..G__typename = 'RunnerProfile';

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
  BuiltList<GSaveAvailabilityData_saveAvailability_profile_availability>?
  get availability;
  @override
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory?
  get injuryHistory;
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
  GSaveAvailabilityData_saveAvailability_profile_pastRace? get pastRace;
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
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GSaveAvailabilityData_saveAvailability_profile>
  get serializer => _$gSaveAvailabilityDataSaveAvailabilityProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability_profile.serializer,
    json,
  );
}

abstract class GSaveAvailabilityData_saveAvailability_profile_availability
    implements
        Built<
          GSaveAvailabilityData_saveAvailability_profile_availability,
          GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GSaveAvailabilityData_saveAvailability_profile_availability._();

  factory GSaveAvailabilityData_saveAvailability_profile_availability([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder b,
    )
    updates,
  ]) = _$GSaveAvailabilityData_saveAvailability_profile_availability;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GSaveAvailabilityData_saveAvailability_profile_availability>
  get serializer =>
      _$gSaveAvailabilityDataSaveAvailabilityProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability_profile_availability.serializer,
    json,
  );
}

abstract class GSaveAvailabilityData_saveAvailability_profile_injuryHistory
    implements
        Built<
          GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
          GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory._();

  factory GSaveAvailabilityData_saveAvailability_profile_injuryHistory([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder b,
    )
    updates,
  ]) = _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory
  >
  get serializer =>
      _$gSaveAvailabilityDataSaveAvailabilityProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GSaveAvailabilityData_saveAvailability_profile_pastRace
    implements
        Built<
          GSaveAvailabilityData_saveAvailability_profile_pastRace,
          GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GSaveAvailabilityData_saveAvailability_profile_pastRace._();

  factory GSaveAvailabilityData_saveAvailability_profile_pastRace([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder b,
    )
    updates,
  ]) = _$GSaveAvailabilityData_saveAvailability_profile_pastRace;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder b,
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
  static Serializer<GSaveAvailabilityData_saveAvailability_profile_pastRace>
  get serializer =>
      _$gSaveAvailabilityDataSaveAvailabilityProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability_profile_pastRace.serializer,
    json,
  );
}

abstract class GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
    implements
        Built<
          GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
          GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate._();

  factory GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
      b,
    )
    updates,
  ]) =
      _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
    b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gSaveAvailabilityDataSaveAvailabilityProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
        .serializer,
    json,
  );
}

abstract class GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
    implements
        Built<
          GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
          GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate._();

  factory GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
      b,
    )
    updates,
  ]) = _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
    b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
  >
  get serializer =>
      _$gSaveAvailabilityDataSaveAvailabilityProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
        .serializer,
    json,
  );
}
