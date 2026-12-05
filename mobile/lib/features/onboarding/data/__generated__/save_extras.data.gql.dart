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

part 'save_extras.data.gql.g.dart';

abstract class GSaveExtrasData
    implements Built<GSaveExtrasData, GSaveExtrasDataBuilder> {
  GSaveExtrasData._();

  factory GSaveExtrasData([void Function(GSaveExtrasDataBuilder b) updates]) =
      _$GSaveExtrasData;

  static void _initializeBuilder(GSaveExtrasDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSaveExtrasData_saveExtras get saveExtras;
  static Serializer<GSaveExtrasData> get serializer =>
      _$gSaveExtrasDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveExtrasData.serializer, this)
          as Map<String, dynamic>);

  static GSaveExtrasData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveExtrasData.serializer, json);
}

abstract class GSaveExtrasData_saveExtras
    implements
        Built<GSaveExtrasData_saveExtras, GSaveExtrasData_saveExtrasBuilder>,
        _i2.GOnboardingFields {
  GSaveExtrasData_saveExtras._();

  factory GSaveExtrasData_saveExtras([
    void Function(GSaveExtrasData_saveExtrasBuilder b) updates,
  ]) = _$GSaveExtrasData_saveExtras;

  static void _initializeBuilder(GSaveExtrasData_saveExtrasBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GSaveExtrasData_saveExtras_profile? get profile;
  static Serializer<GSaveExtrasData_saveExtras> get serializer =>
      _$gSaveExtrasDataSaveExtrasSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GSaveExtrasData_saveExtras.serializer, json);
}

abstract class GSaveExtrasData_saveExtras_profile
    implements
        Built<
          GSaveExtrasData_saveExtras_profile,
          GSaveExtrasData_saveExtras_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GSaveExtrasData_saveExtras_profile._();

  factory GSaveExtrasData_saveExtras_profile([
    void Function(GSaveExtrasData_saveExtras_profileBuilder b) updates,
  ]) = _$GSaveExtrasData_saveExtras_profile;

  static void _initializeBuilder(GSaveExtrasData_saveExtras_profileBuilder b) =>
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
  BuiltList<GSaveExtrasData_saveExtras_profile_availability>? get availability;
  @override
  GSaveExtrasData_saveExtras_profile_injuryHistory? get injuryHistory;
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
  GSaveExtrasData_saveExtras_profile_pastRace? get pastRace;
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
  GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GSaveExtrasData_saveExtras_profile> get serializer =>
      _$gSaveExtrasDataSaveExtrasProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveExtrasData_saveExtras_profile.serializer,
    json,
  );
}

abstract class GSaveExtrasData_saveExtras_profile_availability
    implements
        Built<
          GSaveExtrasData_saveExtras_profile_availability,
          GSaveExtrasData_saveExtras_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GSaveExtrasData_saveExtras_profile_availability._();

  factory GSaveExtrasData_saveExtras_profile_availability([
    void Function(GSaveExtrasData_saveExtras_profile_availabilityBuilder b)
    updates,
  ]) = _$GSaveExtrasData_saveExtras_profile_availability;

  static void _initializeBuilder(
    GSaveExtrasData_saveExtras_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GSaveExtrasData_saveExtras_profile_availability>
  get serializer => _$gSaveExtrasDataSaveExtrasProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveExtrasData_saveExtras_profile_availability.serializer,
    json,
  );
}

abstract class GSaveExtrasData_saveExtras_profile_injuryHistory
    implements
        Built<
          GSaveExtrasData_saveExtras_profile_injuryHistory,
          GSaveExtrasData_saveExtras_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GSaveExtrasData_saveExtras_profile_injuryHistory._();

  factory GSaveExtrasData_saveExtras_profile_injuryHistory([
    void Function(GSaveExtrasData_saveExtras_profile_injuryHistoryBuilder b)
    updates,
  ]) = _$GSaveExtrasData_saveExtras_profile_injuryHistory;

  static void _initializeBuilder(
    GSaveExtrasData_saveExtras_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GSaveExtrasData_saveExtras_profile_injuryHistory>
  get serializer => _$gSaveExtrasDataSaveExtrasProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveExtrasData_saveExtras_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GSaveExtrasData_saveExtras_profile_pastRace
    implements
        Built<
          GSaveExtrasData_saveExtras_profile_pastRace,
          GSaveExtrasData_saveExtras_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GSaveExtrasData_saveExtras_profile_pastRace._();

  factory GSaveExtrasData_saveExtras_profile_pastRace([
    void Function(GSaveExtrasData_saveExtras_profile_pastRaceBuilder b) updates,
  ]) = _$GSaveExtrasData_saveExtras_profile_pastRace;

  static void _initializeBuilder(
    GSaveExtrasData_saveExtras_profile_pastRaceBuilder b,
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
  static Serializer<GSaveExtrasData_saveExtras_profile_pastRace>
  get serializer => _$gSaveExtrasDataSaveExtrasProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveExtrasData_saveExtras_profile_pastRace.serializer,
    json,
  );
}

abstract class GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate
    implements
        Built<
          GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate,
          GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate._();

  factory GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate([
    void Function(
      GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<
    GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gSaveExtrasDataSaveExtrasProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveExtrasData_saveExtras_profile_lactateThresholdHeartRate.serializer,
    json,
  );
}

abstract class GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate
    implements
        Built<
          GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate,
          GSaveExtrasData_saveExtras_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate._();

  factory GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate([
    void Function(
      GSaveExtrasData_saveExtras_profile_measuredMaxHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GSaveExtrasData_saveExtras_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate>
  get serializer =>
      _$gSaveExtrasDataSaveExtrasProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveExtrasData_saveExtras_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
