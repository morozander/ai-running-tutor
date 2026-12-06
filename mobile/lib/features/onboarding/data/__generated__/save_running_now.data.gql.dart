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

part 'save_running_now.data.gql.g.dart';

abstract class GSaveRunningNowData
    implements Built<GSaveRunningNowData, GSaveRunningNowDataBuilder> {
  GSaveRunningNowData._();

  factory GSaveRunningNowData([
    void Function(GSaveRunningNowDataBuilder b) updates,
  ]) = _$GSaveRunningNowData;

  static void _initializeBuilder(GSaveRunningNowDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSaveRunningNowData_saveRunningNow get saveRunningNow;
  static Serializer<GSaveRunningNowData> get serializer =>
      _$gSaveRunningNowDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveRunningNowData.serializer, this)
          as Map<String, dynamic>);

  static GSaveRunningNowData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveRunningNowData.serializer, json);
}

abstract class GSaveRunningNowData_saveRunningNow
    implements
        Built<
          GSaveRunningNowData_saveRunningNow,
          GSaveRunningNowData_saveRunningNowBuilder
        >,
        _i2.GOnboardingFields {
  GSaveRunningNowData_saveRunningNow._();

  factory GSaveRunningNowData_saveRunningNow([
    void Function(GSaveRunningNowData_saveRunningNowBuilder b) updates,
  ]) = _$GSaveRunningNowData_saveRunningNow;

  static void _initializeBuilder(GSaveRunningNowData_saveRunningNowBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GSaveRunningNowData_saveRunningNow_profile? get profile;
  static Serializer<GSaveRunningNowData_saveRunningNow> get serializer =>
      _$gSaveRunningNowDataSaveRunningNowSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow.serializer,
    json,
  );
}

abstract class GSaveRunningNowData_saveRunningNow_profile
    implements
        Built<
          GSaveRunningNowData_saveRunningNow_profile,
          GSaveRunningNowData_saveRunningNow_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GSaveRunningNowData_saveRunningNow_profile._();

  factory GSaveRunningNowData_saveRunningNow_profile([
    void Function(GSaveRunningNowData_saveRunningNow_profileBuilder b) updates,
  ]) = _$GSaveRunningNowData_saveRunningNow_profile;

  static void _initializeBuilder(
    GSaveRunningNowData_saveRunningNow_profileBuilder b,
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
  BuiltList<GSaveRunningNowData_saveRunningNow_profile_availability>?
  get availability;
  @override
  GSaveRunningNowData_saveRunningNow_profile_injuryHistory? get injuryHistory;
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
  GSaveRunningNowData_saveRunningNow_profile_pastRace? get pastRace;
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
  GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GSaveRunningNowData_saveRunningNow_profile>
  get serializer => _$gSaveRunningNowDataSaveRunningNowProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow_profile.serializer,
    json,
  );
}

abstract class GSaveRunningNowData_saveRunningNow_profile_availability
    implements
        Built<
          GSaveRunningNowData_saveRunningNow_profile_availability,
          GSaveRunningNowData_saveRunningNow_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GSaveRunningNowData_saveRunningNow_profile_availability._();

  factory GSaveRunningNowData_saveRunningNow_profile_availability([
    void Function(
      GSaveRunningNowData_saveRunningNow_profile_availabilityBuilder b,
    )
    updates,
  ]) = _$GSaveRunningNowData_saveRunningNow_profile_availability;

  static void _initializeBuilder(
    GSaveRunningNowData_saveRunningNow_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GSaveRunningNowData_saveRunningNow_profile_availability>
  get serializer =>
      _$gSaveRunningNowDataSaveRunningNowProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow_profile_availability.serializer,
    json,
  );
}

abstract class GSaveRunningNowData_saveRunningNow_profile_injuryHistory
    implements
        Built<
          GSaveRunningNowData_saveRunningNow_profile_injuryHistory,
          GSaveRunningNowData_saveRunningNow_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GSaveRunningNowData_saveRunningNow_profile_injuryHistory._();

  factory GSaveRunningNowData_saveRunningNow_profile_injuryHistory([
    void Function(
      GSaveRunningNowData_saveRunningNow_profile_injuryHistoryBuilder b,
    )
    updates,
  ]) = _$GSaveRunningNowData_saveRunningNow_profile_injuryHistory;

  static void _initializeBuilder(
    GSaveRunningNowData_saveRunningNow_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GSaveRunningNowData_saveRunningNow_profile_injuryHistory>
  get serializer =>
      _$gSaveRunningNowDataSaveRunningNowProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GSaveRunningNowData_saveRunningNow_profile_pastRace
    implements
        Built<
          GSaveRunningNowData_saveRunningNow_profile_pastRace,
          GSaveRunningNowData_saveRunningNow_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GSaveRunningNowData_saveRunningNow_profile_pastRace._();

  factory GSaveRunningNowData_saveRunningNow_profile_pastRace([
    void Function(GSaveRunningNowData_saveRunningNow_profile_pastRaceBuilder b)
    updates,
  ]) = _$GSaveRunningNowData_saveRunningNow_profile_pastRace;

  static void _initializeBuilder(
    GSaveRunningNowData_saveRunningNow_profile_pastRaceBuilder b,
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
  static Serializer<GSaveRunningNowData_saveRunningNow_profile_pastRace>
  get serializer =>
      _$gSaveRunningNowDataSaveRunningNowProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow_profile_pastRace.serializer,
    json,
  );
}

abstract class GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate
    implements
        Built<
          GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate,
          GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate._();

  factory GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate([
    void Function(
      GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRateBuilder
      b,
    )
    updates,
  ]) = _$GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRateBuilder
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
    GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gSaveRunningNowDataSaveRunningNowProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow_profile_lactateThresholdHeartRate
        .serializer,
    json,
  );
}

abstract class GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate
    implements
        Built<
          GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate,
          GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate._();

  factory GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate([
    void Function(
      GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<
    GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate
  >
  get serializer =>
      _$gSaveRunningNowDataSaveRunningNowProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GSaveRunningNowData_saveRunningNow_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
