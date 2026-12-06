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

part 'report_pain_stopped.data.gql.g.dart';

abstract class GReportPainStoppedData
    implements Built<GReportPainStoppedData, GReportPainStoppedDataBuilder> {
  GReportPainStoppedData._();

  factory GReportPainStoppedData([
    void Function(GReportPainStoppedDataBuilder b) updates,
  ]) = _$GReportPainStoppedData;

  static void _initializeBuilder(GReportPainStoppedDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GReportPainStoppedData_reportPainStopped get reportPainStopped;
  static Serializer<GReportPainStoppedData> get serializer =>
      _$gReportPainStoppedDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GReportPainStoppedData.serializer, this)
          as Map<String, dynamic>);

  static GReportPainStoppedData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GReportPainStoppedData.serializer, json);
}

abstract class GReportPainStoppedData_reportPainStopped
    implements
        Built<
          GReportPainStoppedData_reportPainStopped,
          GReportPainStoppedData_reportPainStoppedBuilder
        >,
        _i2.GOnboardingFields {
  GReportPainStoppedData_reportPainStopped._();

  factory GReportPainStoppedData_reportPainStopped([
    void Function(GReportPainStoppedData_reportPainStoppedBuilder b) updates,
  ]) = _$GReportPainStoppedData_reportPainStopped;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStoppedBuilder b,
  ) => b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GReportPainStoppedData_reportPainStopped_profile? get profile;
  static Serializer<GReportPainStoppedData_reportPainStopped> get serializer =>
      _$gReportPainStoppedDataReportPainStoppedSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped.serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped.serializer,
    json,
  );
}

abstract class GReportPainStoppedData_reportPainStopped_profile
    implements
        Built<
          GReportPainStoppedData_reportPainStopped_profile,
          GReportPainStoppedData_reportPainStopped_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GReportPainStoppedData_reportPainStopped_profile._();

  factory GReportPainStoppedData_reportPainStopped_profile([
    void Function(GReportPainStoppedData_reportPainStopped_profileBuilder b)
    updates,
  ]) = _$GReportPainStoppedData_reportPainStopped_profile;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStopped_profileBuilder b,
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
  BuiltList<GReportPainStoppedData_reportPainStopped_profile_availability>?
  get availability;
  @override
  GReportPainStoppedData_reportPainStopped_profile_injuryHistory?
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
  GReportPainStoppedData_reportPainStopped_profile_pastRace? get pastRace;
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
  GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GReportPainStoppedData_reportPainStopped_profile>
  get serializer => _$gReportPainStoppedDataReportPainStoppedProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped_profile.serializer,
    json,
  );
}

abstract class GReportPainStoppedData_reportPainStopped_profile_availability
    implements
        Built<
          GReportPainStoppedData_reportPainStopped_profile_availability,
          GReportPainStoppedData_reportPainStopped_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GReportPainStoppedData_reportPainStopped_profile_availability._();

  factory GReportPainStoppedData_reportPainStopped_profile_availability([
    void Function(
      GReportPainStoppedData_reportPainStopped_profile_availabilityBuilder b,
    )
    updates,
  ]) = _$GReportPainStoppedData_reportPainStopped_profile_availability;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStopped_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<
    GReportPainStoppedData_reportPainStopped_profile_availability
  >
  get serializer =>
      _$gReportPainStoppedDataReportPainStoppedProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped_profile_availability?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped_profile_availability.serializer,
    json,
  );
}

abstract class GReportPainStoppedData_reportPainStopped_profile_injuryHistory
    implements
        Built<
          GReportPainStoppedData_reportPainStopped_profile_injuryHistory,
          GReportPainStoppedData_reportPainStopped_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GReportPainStoppedData_reportPainStopped_profile_injuryHistory._();

  factory GReportPainStoppedData_reportPainStopped_profile_injuryHistory([
    void Function(
      GReportPainStoppedData_reportPainStopped_profile_injuryHistoryBuilder b,
    )
    updates,
  ]) = _$GReportPainStoppedData_reportPainStopped_profile_injuryHistory;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStopped_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<
    GReportPainStoppedData_reportPainStopped_profile_injuryHistory
  >
  get serializer =>
      _$gReportPainStoppedDataReportPainStoppedProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped_profile_injuryHistory?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GReportPainStoppedData_reportPainStopped_profile_pastRace
    implements
        Built<
          GReportPainStoppedData_reportPainStopped_profile_pastRace,
          GReportPainStoppedData_reportPainStopped_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GReportPainStoppedData_reportPainStopped_profile_pastRace._();

  factory GReportPainStoppedData_reportPainStopped_profile_pastRace([
    void Function(
      GReportPainStoppedData_reportPainStopped_profile_pastRaceBuilder b,
    )
    updates,
  ]) = _$GReportPainStoppedData_reportPainStopped_profile_pastRace;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStopped_profile_pastRaceBuilder b,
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
  static Serializer<GReportPainStoppedData_reportPainStopped_profile_pastRace>
  get serializer =>
      _$gReportPainStoppedDataReportPainStoppedProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped_profile_pastRace.serializer,
    json,
  );
}

abstract class GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate
    implements
        Built<
          GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate,
          GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate._();

  factory GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate([
    void Function(
      GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRateBuilder
      b,
    )
    updates,
  ]) =
      _$GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRateBuilder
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
    GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gReportPainStoppedDataReportPainStoppedProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped_profile_lactateThresholdHeartRate
        .serializer,
    json,
  );
}

abstract class GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate
    implements
        Built<
          GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate,
          GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate._();

  factory GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate([
    void Function(
      GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRateBuilder
      b,
    )
    updates,
  ]) = _$GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRateBuilder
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
    GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate
  >
  get serializer =>
      _$gReportPainStoppedDataReportPainStoppedProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate
        .serializer,
    this,
  ) as Map<String, dynamic>);

  static GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GReportPainStoppedData_reportPainStopped_profile_measuredMaxHeartRate
        .serializer,
    json,
  );
}
