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

part 'finish_onboarding.data.gql.g.dart';

abstract class GFinishOnboardingData
    implements Built<GFinishOnboardingData, GFinishOnboardingDataBuilder> {
  GFinishOnboardingData._();

  factory GFinishOnboardingData([
    void Function(GFinishOnboardingDataBuilder b) updates,
  ]) = _$GFinishOnboardingData;

  static void _initializeBuilder(GFinishOnboardingDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GFinishOnboardingData_finishOnboarding get finishOnboarding;
  static Serializer<GFinishOnboardingData> get serializer =>
      _$gFinishOnboardingDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GFinishOnboardingData.serializer, this)
          as Map<String, dynamic>);

  static GFinishOnboardingData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GFinishOnboardingData.serializer, json);
}

abstract class GFinishOnboardingData_finishOnboarding
    implements
        Built<
          GFinishOnboardingData_finishOnboarding,
          GFinishOnboardingData_finishOnboardingBuilder
        >,
        _i2.GOnboardingFields {
  GFinishOnboardingData_finishOnboarding._();

  factory GFinishOnboardingData_finishOnboarding([
    void Function(GFinishOnboardingData_finishOnboardingBuilder b) updates,
  ]) = _$GFinishOnboardingData_finishOnboarding;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboardingBuilder b,
  ) => b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GFinishOnboardingData_finishOnboarding_profile? get profile;
  static Serializer<GFinishOnboardingData_finishOnboarding> get serializer =>
      _$gFinishOnboardingDataFinishOnboardingSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding.serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding.serializer,
    json,
  );
}

abstract class GFinishOnboardingData_finishOnboarding_profile
    implements
        Built<
          GFinishOnboardingData_finishOnboarding_profile,
          GFinishOnboardingData_finishOnboarding_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GFinishOnboardingData_finishOnboarding_profile._();

  factory GFinishOnboardingData_finishOnboarding_profile([
    void Function(GFinishOnboardingData_finishOnboarding_profileBuilder b)
    updates,
  ]) = _$GFinishOnboardingData_finishOnboarding_profile;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboarding_profileBuilder b,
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
  BuiltList<GFinishOnboardingData_finishOnboarding_profile_availability>?
  get availability;
  @override
  GFinishOnboardingData_finishOnboarding_profile_injuryHistory?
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
  GFinishOnboardingData_finishOnboarding_profile_pastRace? get pastRace;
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
  GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GFinishOnboardingData_finishOnboarding_profile>
  get serializer => _$gFinishOnboardingDataFinishOnboardingProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding_profile.serializer,
    json,
  );
}

abstract class GFinishOnboardingData_finishOnboarding_profile_availability
    implements
        Built<
          GFinishOnboardingData_finishOnboarding_profile_availability,
          GFinishOnboardingData_finishOnboarding_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GFinishOnboardingData_finishOnboarding_profile_availability._();

  factory GFinishOnboardingData_finishOnboarding_profile_availability([
    void Function(
      GFinishOnboardingData_finishOnboarding_profile_availabilityBuilder b,
    )
    updates,
  ]) = _$GFinishOnboardingData_finishOnboarding_profile_availability;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboarding_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GFinishOnboardingData_finishOnboarding_profile_availability>
  get serializer =>
      _$gFinishOnboardingDataFinishOnboardingProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding_profile_availability.serializer,
    json,
  );
}

abstract class GFinishOnboardingData_finishOnboarding_profile_injuryHistory
    implements
        Built<
          GFinishOnboardingData_finishOnboarding_profile_injuryHistory,
          GFinishOnboardingData_finishOnboarding_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GFinishOnboardingData_finishOnboarding_profile_injuryHistory._();

  factory GFinishOnboardingData_finishOnboarding_profile_injuryHistory([
    void Function(
      GFinishOnboardingData_finishOnboarding_profile_injuryHistoryBuilder b,
    )
    updates,
  ]) = _$GFinishOnboardingData_finishOnboarding_profile_injuryHistory;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboarding_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<
    GFinishOnboardingData_finishOnboarding_profile_injuryHistory
  >
  get serializer =>
      _$gFinishOnboardingDataFinishOnboardingProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GFinishOnboardingData_finishOnboarding_profile_pastRace
    implements
        Built<
          GFinishOnboardingData_finishOnboarding_profile_pastRace,
          GFinishOnboardingData_finishOnboarding_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GFinishOnboardingData_finishOnboarding_profile_pastRace._();

  factory GFinishOnboardingData_finishOnboarding_profile_pastRace([
    void Function(
      GFinishOnboardingData_finishOnboarding_profile_pastRaceBuilder b,
    )
    updates,
  ]) = _$GFinishOnboardingData_finishOnboarding_profile_pastRace;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboarding_profile_pastRaceBuilder b,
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
  static Serializer<GFinishOnboardingData_finishOnboarding_profile_pastRace>
  get serializer =>
      _$gFinishOnboardingDataFinishOnboardingProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding_profile_pastRace.serializer,
    json,
  );
}

abstract class GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate
    implements
        Built<
          GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate,
          GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate._();

  factory GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate([
    void Function(
      GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRateBuilder
      b,
    )
    updates,
  ]) =
      _$GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRateBuilder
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
    GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gFinishOnboardingDataFinishOnboardingProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding_profile_lactateThresholdHeartRate
        .serializer,
    json,
  );
}

abstract class GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate
    implements
        Built<
          GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate,
          GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate._();

  factory GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate([
    void Function(
      GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRateBuilder
      b,
    )
    updates,
  ]) = _$GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRateBuilder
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
    GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate
  >
  get serializer =>
      _$gFinishOnboardingDataFinishOnboardingProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GFinishOnboardingData_finishOnboarding_profile_measuredMaxHeartRate
        .serializer,
    json,
  );
}
