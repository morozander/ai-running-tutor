// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'onboarding_fields.data.gql.g.dart';

abstract class GOnboardingFields {
  String get G__typename;
  _i1.GOnboardingState get state;
  BuiltList<_i1.GMissingFact> get missingFacts;
  GOnboardingFields_profile? get profile;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFields_profile {
  String get G__typename;
  String get id;
  String? get dateOfBirth;
  _i1.GDistanceUnit? get distanceUnit;
  int? get weeklyDistanceMetres;
  int? get weeklyMinutes;
  int? get longestEasyMinutes;
  BuiltList<GOnboardingFields_profile_availability>? get availability;
  GOnboardingFields_profile_injuryHistory? get injuryHistory;
  _i1.GCurrentPain? get currentPain;
  _i1.GGoalTrack? get goalTrack;
  _i1.GRaceDistance? get raceDistance;
  int? get targetTimeSeconds;
  String? get goalDate;
  GOnboardingFields_profile_pastRace? get pastRace;
  int? get cooperResultMetres;
  _i1.GWeekday? get longRunDay;
  bool? get hasCrossTrainingAccess;
  int? get perceivedAerobicComfort;
  bool? get hasHeartRateMonitor;
  GOnboardingFields_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  GOnboardingFields_profile_measuredMaxHeartRate? get measuredMaxHeartRate;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFields_profile_availability {
  String get G__typename;
  _i1.GWeekday get day;
  int get minutes;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFields_profile_injuryHistory {
  String get G__typename;
  bool get noPastInjuries;
  BuiltList<String> get injuries;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFields_profile_pastRace {
  String get G__typename;
  _i1.GRaceDistance get distance;
  int get timeSeconds;
  String get date;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFields_profile_lactateThresholdHeartRate {
  String get G__typename;
  int get bpm;
  String get measuredOn;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFields_profile_measuredMaxHeartRate {
  String get G__typename;
  int get bpm;
  String get measuredOn;
  Map<String, dynamic> toJson();
}

abstract class GOnboardingFieldsData
    implements
        Built<GOnboardingFieldsData, GOnboardingFieldsDataBuilder>,
        GOnboardingFields {
  GOnboardingFieldsData._();

  factory GOnboardingFieldsData([
    void Function(GOnboardingFieldsDataBuilder b) updates,
  ]) = _$GOnboardingFieldsData;

  static void _initializeBuilder(GOnboardingFieldsDataBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i1.GOnboardingState get state;
  @override
  BuiltList<_i1.GMissingFact> get missingFacts;
  @override
  GOnboardingFieldsData_profile? get profile;
  static Serializer<GOnboardingFieldsData> get serializer =>
      _$gOnboardingFieldsDataSerializer;

  @override
  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GOnboardingFieldsData.serializer, this)
          as Map<String, dynamic>);

  static GOnboardingFieldsData? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GOnboardingFieldsData.serializer, json);
}

abstract class GOnboardingFieldsData_profile
    implements
        Built<
          GOnboardingFieldsData_profile,
          GOnboardingFieldsData_profileBuilder
        >,
        GOnboardingFields_profile {
  GOnboardingFieldsData_profile._();

  factory GOnboardingFieldsData_profile([
    void Function(GOnboardingFieldsData_profileBuilder b) updates,
  ]) = _$GOnboardingFieldsData_profile;

  static void _initializeBuilder(GOnboardingFieldsData_profileBuilder b) =>
      b..G__typename = 'RunnerProfile';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  String get id;
  @override
  String? get dateOfBirth;
  @override
  _i1.GDistanceUnit? get distanceUnit;
  @override
  int? get weeklyDistanceMetres;
  @override
  int? get weeklyMinutes;
  @override
  int? get longestEasyMinutes;
  @override
  BuiltList<GOnboardingFieldsData_profile_availability>? get availability;
  @override
  GOnboardingFieldsData_profile_injuryHistory? get injuryHistory;
  @override
  _i1.GCurrentPain? get currentPain;
  @override
  _i1.GGoalTrack? get goalTrack;
  @override
  _i1.GRaceDistance? get raceDistance;
  @override
  int? get targetTimeSeconds;
  @override
  String? get goalDate;
  @override
  GOnboardingFieldsData_profile_pastRace? get pastRace;
  @override
  int? get cooperResultMetres;
  @override
  _i1.GWeekday? get longRunDay;
  @override
  bool? get hasCrossTrainingAccess;
  @override
  int? get perceivedAerobicComfort;
  @override
  bool? get hasHeartRateMonitor;
  @override
  GOnboardingFieldsData_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GOnboardingFieldsData_profile_measuredMaxHeartRate? get measuredMaxHeartRate;
  static Serializer<GOnboardingFieldsData_profile> get serializer =>
      _$gOnboardingFieldsDataProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GOnboardingFieldsData_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GOnboardingFieldsData_profile? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(
        GOnboardingFieldsData_profile.serializer,
        json,
      );
}

abstract class GOnboardingFieldsData_profile_availability
    implements
        Built<
          GOnboardingFieldsData_profile_availability,
          GOnboardingFieldsData_profile_availabilityBuilder
        >,
        GOnboardingFields_profile_availability {
  GOnboardingFieldsData_profile_availability._();

  factory GOnboardingFieldsData_profile_availability([
    void Function(GOnboardingFieldsData_profile_availabilityBuilder b) updates,
  ]) = _$GOnboardingFieldsData_profile_availability;

  static void _initializeBuilder(
    GOnboardingFieldsData_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i1.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GOnboardingFieldsData_profile_availability>
  get serializer => _$gOnboardingFieldsDataProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GOnboardingFieldsData_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GOnboardingFieldsData_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i2.serializers.deserializeWith(
    GOnboardingFieldsData_profile_availability.serializer,
    json,
  );
}

abstract class GOnboardingFieldsData_profile_injuryHistory
    implements
        Built<
          GOnboardingFieldsData_profile_injuryHistory,
          GOnboardingFieldsData_profile_injuryHistoryBuilder
        >,
        GOnboardingFields_profile_injuryHistory {
  GOnboardingFieldsData_profile_injuryHistory._();

  factory GOnboardingFieldsData_profile_injuryHistory([
    void Function(GOnboardingFieldsData_profile_injuryHistoryBuilder b) updates,
  ]) = _$GOnboardingFieldsData_profile_injuryHistory;

  static void _initializeBuilder(
    GOnboardingFieldsData_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GOnboardingFieldsData_profile_injuryHistory>
  get serializer => _$gOnboardingFieldsDataProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GOnboardingFieldsData_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GOnboardingFieldsData_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i2.serializers.deserializeWith(
    GOnboardingFieldsData_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GOnboardingFieldsData_profile_pastRace
    implements
        Built<
          GOnboardingFieldsData_profile_pastRace,
          GOnboardingFieldsData_profile_pastRaceBuilder
        >,
        GOnboardingFields_profile_pastRace {
  GOnboardingFieldsData_profile_pastRace._();

  factory GOnboardingFieldsData_profile_pastRace([
    void Function(GOnboardingFieldsData_profile_pastRaceBuilder b) updates,
  ]) = _$GOnboardingFieldsData_profile_pastRace;

  static void _initializeBuilder(
    GOnboardingFieldsData_profile_pastRaceBuilder b,
  ) => b..G__typename = 'PastRace';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i1.GRaceDistance get distance;
  @override
  int get timeSeconds;
  @override
  String get date;
  static Serializer<GOnboardingFieldsData_profile_pastRace> get serializer =>
      _$gOnboardingFieldsDataProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GOnboardingFieldsData_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GOnboardingFieldsData_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i2.serializers.deserializeWith(
    GOnboardingFieldsData_profile_pastRace.serializer,
    json,
  );
}

abstract class GOnboardingFieldsData_profile_lactateThresholdHeartRate
    implements
        Built<
          GOnboardingFieldsData_profile_lactateThresholdHeartRate,
          GOnboardingFieldsData_profile_lactateThresholdHeartRateBuilder
        >,
        GOnboardingFields_profile_lactateThresholdHeartRate {
  GOnboardingFieldsData_profile_lactateThresholdHeartRate._();

  factory GOnboardingFieldsData_profile_lactateThresholdHeartRate([
    void Function(
      GOnboardingFieldsData_profile_lactateThresholdHeartRateBuilder b,
    )
    updates,
  ]) = _$GOnboardingFieldsData_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GOnboardingFieldsData_profile_lactateThresholdHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GOnboardingFieldsData_profile_lactateThresholdHeartRate>
  get serializer =>
      _$gOnboardingFieldsDataProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GOnboardingFieldsData_profile_lactateThresholdHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GOnboardingFieldsData_profile_lactateThresholdHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i2.serializers.deserializeWith(
    GOnboardingFieldsData_profile_lactateThresholdHeartRate.serializer,
    json,
  );
}

abstract class GOnboardingFieldsData_profile_measuredMaxHeartRate
    implements
        Built<
          GOnboardingFieldsData_profile_measuredMaxHeartRate,
          GOnboardingFieldsData_profile_measuredMaxHeartRateBuilder
        >,
        GOnboardingFields_profile_measuredMaxHeartRate {
  GOnboardingFieldsData_profile_measuredMaxHeartRate._();

  factory GOnboardingFieldsData_profile_measuredMaxHeartRate([
    void Function(GOnboardingFieldsData_profile_measuredMaxHeartRateBuilder b)
    updates,
  ]) = _$GOnboardingFieldsData_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GOnboardingFieldsData_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GOnboardingFieldsData_profile_measuredMaxHeartRate>
  get serializer =>
      _$gOnboardingFieldsDataProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GOnboardingFieldsData_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GOnboardingFieldsData_profile_measuredMaxHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i2.serializers.deserializeWith(
    GOnboardingFieldsData_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
