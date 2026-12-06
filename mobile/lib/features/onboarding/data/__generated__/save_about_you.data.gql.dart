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

part 'save_about_you.data.gql.g.dart';

abstract class GSaveAboutYouData
    implements Built<GSaveAboutYouData, GSaveAboutYouDataBuilder> {
  GSaveAboutYouData._();

  factory GSaveAboutYouData([
    void Function(GSaveAboutYouDataBuilder b) updates,
  ]) = _$GSaveAboutYouData;

  static void _initializeBuilder(GSaveAboutYouDataBuilder b) =>
      b..G__typename = 'Mutation';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GSaveAboutYouData_saveAboutYou get saveAboutYou;
  static Serializer<GSaveAboutYouData> get serializer =>
      _$gSaveAboutYouDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GSaveAboutYouData.serializer, this)
          as Map<String, dynamic>);

  static GSaveAboutYouData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GSaveAboutYouData.serializer, json);
}

abstract class GSaveAboutYouData_saveAboutYou
    implements
        Built<
          GSaveAboutYouData_saveAboutYou,
          GSaveAboutYouData_saveAboutYouBuilder
        >,
        _i2.GOnboardingFields {
  GSaveAboutYouData_saveAboutYou._();

  factory GSaveAboutYouData_saveAboutYou([
    void Function(GSaveAboutYouData_saveAboutYouBuilder b) updates,
  ]) = _$GSaveAboutYouData_saveAboutYou;

  static void _initializeBuilder(GSaveAboutYouData_saveAboutYouBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GSaveAboutYouData_saveAboutYou_profile? get profile;
  static Serializer<GSaveAboutYouData_saveAboutYou> get serializer =>
      _$gSaveAboutYouDataSaveAboutYouSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GSaveAboutYouData_saveAboutYou.serializer,
        json,
      );
}

abstract class GSaveAboutYouData_saveAboutYou_profile
    implements
        Built<
          GSaveAboutYouData_saveAboutYou_profile,
          GSaveAboutYouData_saveAboutYou_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GSaveAboutYouData_saveAboutYou_profile._();

  factory GSaveAboutYouData_saveAboutYou_profile([
    void Function(GSaveAboutYouData_saveAboutYou_profileBuilder b) updates,
  ]) = _$GSaveAboutYouData_saveAboutYou_profile;

  static void _initializeBuilder(
    GSaveAboutYouData_saveAboutYou_profileBuilder b,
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
  BuiltList<GSaveAboutYouData_saveAboutYou_profile_availability>?
  get availability;
  @override
  GSaveAboutYouData_saveAboutYou_profile_injuryHistory? get injuryHistory;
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
  GSaveAboutYouData_saveAboutYou_profile_pastRace? get pastRace;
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
  GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate?
  get measuredMaxHeartRate;
  static Serializer<GSaveAboutYouData_saveAboutYou_profile> get serializer =>
      _$gSaveAboutYouDataSaveAboutYouProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou_profile? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAboutYouData_saveAboutYou_profile.serializer,
    json,
  );
}

abstract class GSaveAboutYouData_saveAboutYou_profile_availability
    implements
        Built<
          GSaveAboutYouData_saveAboutYou_profile_availability,
          GSaveAboutYouData_saveAboutYou_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GSaveAboutYouData_saveAboutYou_profile_availability._();

  factory GSaveAboutYouData_saveAboutYou_profile_availability([
    void Function(GSaveAboutYouData_saveAboutYou_profile_availabilityBuilder b)
    updates,
  ]) = _$GSaveAboutYouData_saveAboutYou_profile_availability;

  static void _initializeBuilder(
    GSaveAboutYouData_saveAboutYou_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GSaveAboutYouData_saveAboutYou_profile_availability>
  get serializer =>
      _$gSaveAboutYouDataSaveAboutYouProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAboutYouData_saveAboutYou_profile_availability.serializer,
    json,
  );
}

abstract class GSaveAboutYouData_saveAboutYou_profile_injuryHistory
    implements
        Built<
          GSaveAboutYouData_saveAboutYou_profile_injuryHistory,
          GSaveAboutYouData_saveAboutYou_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GSaveAboutYouData_saveAboutYou_profile_injuryHistory._();

  factory GSaveAboutYouData_saveAboutYou_profile_injuryHistory([
    void Function(GSaveAboutYouData_saveAboutYou_profile_injuryHistoryBuilder b)
    updates,
  ]) = _$GSaveAboutYouData_saveAboutYou_profile_injuryHistory;

  static void _initializeBuilder(
    GSaveAboutYouData_saveAboutYou_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GSaveAboutYouData_saveAboutYou_profile_injuryHistory>
  get serializer =>
      _$gSaveAboutYouDataSaveAboutYouProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAboutYouData_saveAboutYou_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GSaveAboutYouData_saveAboutYou_profile_pastRace
    implements
        Built<
          GSaveAboutYouData_saveAboutYou_profile_pastRace,
          GSaveAboutYouData_saveAboutYou_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GSaveAboutYouData_saveAboutYou_profile_pastRace._();

  factory GSaveAboutYouData_saveAboutYou_profile_pastRace([
    void Function(GSaveAboutYouData_saveAboutYou_profile_pastRaceBuilder b)
    updates,
  ]) = _$GSaveAboutYouData_saveAboutYou_profile_pastRace;

  static void _initializeBuilder(
    GSaveAboutYouData_saveAboutYou_profile_pastRaceBuilder b,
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
  static Serializer<GSaveAboutYouData_saveAboutYou_profile_pastRace>
  get serializer => _$gSaveAboutYouDataSaveAboutYouProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAboutYouData_saveAboutYou_profile_pastRace.serializer,
    json,
  );
}

abstract class GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate
    implements
        Built<
          GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate,
          GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate._();

  factory GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate([
    void Function(
      GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<
    GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate
  >
  get serializer =>
      _$gSaveAboutYouDataSaveAboutYouProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate?
  fromJson(Map<String, dynamic> json) => _i1.serializers.deserializeWith(
    GSaveAboutYouData_saveAboutYou_profile_lactateThresholdHeartRate.serializer,
    json,
  );
}

abstract class GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate
    implements
        Built<
          GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate,
          GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate._();

  factory GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate([
    void Function(
      GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRateBuilder b,
    )
    updates,
  ]) = _$GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate>
  get serializer =>
      _$gSaveAboutYouDataSaveAboutYouProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GSaveAboutYouData_saveAboutYou_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
