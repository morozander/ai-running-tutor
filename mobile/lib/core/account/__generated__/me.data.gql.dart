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

part 'me.data.gql.g.dart';

abstract class GMeData implements Built<GMeData, GMeDataBuilder> {
  GMeData._();

  factory GMeData([void Function(GMeDataBuilder b) updates]) = _$GMeData;

  static void _initializeBuilder(GMeDataBuilder b) => b..G__typename = 'Query';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  GMeData_me get me;
  static Serializer<GMeData> get serializer => _$gMeDataSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GMeData.serializer, this)
          as Map<String, dynamic>);

  static GMeData? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GMeData.serializer, json);
}

abstract class GMeData_me implements Built<GMeData_me, GMeData_meBuilder> {
  GMeData_me._();

  factory GMeData_me([void Function(GMeData_meBuilder b) updates]) =
      _$GMeData_me;

  static void _initializeBuilder(GMeData_meBuilder b) =>
      b..G__typename = 'User';

  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  String get id;
  String get email;
  String get fullName;
  GMeData_me_onboarding get onboarding;
  static Serializer<GMeData_me> get serializer => _$gMeDataMeSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GMeData_me.serializer, this)
          as Map<String, dynamic>);

  static GMeData_me? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GMeData_me.serializer, json);
}

abstract class GMeData_me_onboarding
    implements
        Built<GMeData_me_onboarding, GMeData_me_onboardingBuilder>,
        _i2.GOnboardingFields {
  GMeData_me_onboarding._();

  factory GMeData_me_onboarding([
    void Function(GMeData_me_onboardingBuilder b) updates,
  ]) = _$GMeData_me_onboarding;

  static void _initializeBuilder(GMeData_me_onboardingBuilder b) =>
      b..G__typename = 'Onboarding';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GOnboardingState get state;
  @override
  BuiltList<_i3.GMissingFact> get missingFacts;
  @override
  GMeData_me_onboarding_profile? get profile;
  static Serializer<GMeData_me_onboarding> get serializer =>
      _$gMeDataMeOnboardingSerializer;

  @override
  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GMeData_me_onboarding.serializer, this)
          as Map<String, dynamic>);

  static GMeData_me_onboarding? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GMeData_me_onboarding.serializer, json);
}

abstract class GMeData_me_onboarding_profile
    implements
        Built<
          GMeData_me_onboarding_profile,
          GMeData_me_onboarding_profileBuilder
        >,
        _i2.GOnboardingFields_profile {
  GMeData_me_onboarding_profile._();

  factory GMeData_me_onboarding_profile([
    void Function(GMeData_me_onboarding_profileBuilder b) updates,
  ]) = _$GMeData_me_onboarding_profile;

  static void _initializeBuilder(GMeData_me_onboarding_profileBuilder b) =>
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
  BuiltList<GMeData_me_onboarding_profile_availability>? get availability;
  @override
  GMeData_me_onboarding_profile_injuryHistory? get injuryHistory;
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
  GMeData_me_onboarding_profile_pastRace? get pastRace;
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
  GMeData_me_onboarding_profile_lactateThresholdHeartRate?
  get lactateThresholdHeartRate;
  @override
  GMeData_me_onboarding_profile_measuredMaxHeartRate? get measuredMaxHeartRate;
  static Serializer<GMeData_me_onboarding_profile> get serializer =>
      _$gMeDataMeOnboardingProfileSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GMeData_me_onboarding_profile.serializer,
    this,
  ) as Map<String, dynamic>);

  static GMeData_me_onboarding_profile? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(
        GMeData_me_onboarding_profile.serializer,
        json,
      );
}

abstract class GMeData_me_onboarding_profile_availability
    implements
        Built<
          GMeData_me_onboarding_profile_availability,
          GMeData_me_onboarding_profile_availabilityBuilder
        >,
        _i2.GOnboardingFields_profile_availability {
  GMeData_me_onboarding_profile_availability._();

  factory GMeData_me_onboarding_profile_availability([
    void Function(GMeData_me_onboarding_profile_availabilityBuilder b) updates,
  ]) = _$GMeData_me_onboarding_profile_availability;

  static void _initializeBuilder(
    GMeData_me_onboarding_profile_availabilityBuilder b,
  ) => b..G__typename = 'AvailabilityDay';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  _i3.GWeekday get day;
  @override
  int get minutes;
  static Serializer<GMeData_me_onboarding_profile_availability>
  get serializer => _$gMeDataMeOnboardingProfileAvailabilitySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GMeData_me_onboarding_profile_availability.serializer,
    this,
  ) as Map<String, dynamic>);

  static GMeData_me_onboarding_profile_availability? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GMeData_me_onboarding_profile_availability.serializer,
    json,
  );
}

abstract class GMeData_me_onboarding_profile_injuryHistory
    implements
        Built<
          GMeData_me_onboarding_profile_injuryHistory,
          GMeData_me_onboarding_profile_injuryHistoryBuilder
        >,
        _i2.GOnboardingFields_profile_injuryHistory {
  GMeData_me_onboarding_profile_injuryHistory._();

  factory GMeData_me_onboarding_profile_injuryHistory([
    void Function(GMeData_me_onboarding_profile_injuryHistoryBuilder b) updates,
  ]) = _$GMeData_me_onboarding_profile_injuryHistory;

  static void _initializeBuilder(
    GMeData_me_onboarding_profile_injuryHistoryBuilder b,
  ) => b..G__typename = 'InjuryHistory';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  bool get noPastInjuries;
  @override
  BuiltList<String> get injuries;
  static Serializer<GMeData_me_onboarding_profile_injuryHistory>
  get serializer => _$gMeDataMeOnboardingProfileInjuryHistorySerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GMeData_me_onboarding_profile_injuryHistory.serializer,
    this,
  ) as Map<String, dynamic>);

  static GMeData_me_onboarding_profile_injuryHistory? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GMeData_me_onboarding_profile_injuryHistory.serializer,
    json,
  );
}

abstract class GMeData_me_onboarding_profile_pastRace
    implements
        Built<
          GMeData_me_onboarding_profile_pastRace,
          GMeData_me_onboarding_profile_pastRaceBuilder
        >,
        _i2.GOnboardingFields_profile_pastRace {
  GMeData_me_onboarding_profile_pastRace._();

  factory GMeData_me_onboarding_profile_pastRace([
    void Function(GMeData_me_onboarding_profile_pastRaceBuilder b) updates,
  ]) = _$GMeData_me_onboarding_profile_pastRace;

  static void _initializeBuilder(
    GMeData_me_onboarding_profile_pastRaceBuilder b,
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
  static Serializer<GMeData_me_onboarding_profile_pastRace> get serializer =>
      _$gMeDataMeOnboardingProfilePastRaceSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GMeData_me_onboarding_profile_pastRace.serializer,
    this,
  ) as Map<String, dynamic>);

  static GMeData_me_onboarding_profile_pastRace? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GMeData_me_onboarding_profile_pastRace.serializer,
    json,
  );
}

abstract class GMeData_me_onboarding_profile_lactateThresholdHeartRate
    implements
        Built<
          GMeData_me_onboarding_profile_lactateThresholdHeartRate,
          GMeData_me_onboarding_profile_lactateThresholdHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_lactateThresholdHeartRate {
  GMeData_me_onboarding_profile_lactateThresholdHeartRate._();

  factory GMeData_me_onboarding_profile_lactateThresholdHeartRate([
    void Function(
      GMeData_me_onboarding_profile_lactateThresholdHeartRateBuilder b,
    )
    updates,
  ]) = _$GMeData_me_onboarding_profile_lactateThresholdHeartRate;

  static void _initializeBuilder(
    GMeData_me_onboarding_profile_lactateThresholdHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GMeData_me_onboarding_profile_lactateThresholdHeartRate>
  get serializer =>
      _$gMeDataMeOnboardingProfileLactateThresholdHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GMeData_me_onboarding_profile_lactateThresholdHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GMeData_me_onboarding_profile_lactateThresholdHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GMeData_me_onboarding_profile_lactateThresholdHeartRate.serializer,
    json,
  );
}

abstract class GMeData_me_onboarding_profile_measuredMaxHeartRate
    implements
        Built<
          GMeData_me_onboarding_profile_measuredMaxHeartRate,
          GMeData_me_onboarding_profile_measuredMaxHeartRateBuilder
        >,
        _i2.GOnboardingFields_profile_measuredMaxHeartRate {
  GMeData_me_onboarding_profile_measuredMaxHeartRate._();

  factory GMeData_me_onboarding_profile_measuredMaxHeartRate([
    void Function(GMeData_me_onboarding_profile_measuredMaxHeartRateBuilder b)
    updates,
  ]) = _$GMeData_me_onboarding_profile_measuredMaxHeartRate;

  static void _initializeBuilder(
    GMeData_me_onboarding_profile_measuredMaxHeartRateBuilder b,
  ) => b..G__typename = 'HeartRateMeasurement';

  @override
  @BuiltValueField(wireName: '__typename')
  String get G__typename;
  @override
  int get bpm;
  @override
  String get measuredOn;
  static Serializer<GMeData_me_onboarding_profile_measuredMaxHeartRate>
  get serializer => _$gMeDataMeOnboardingProfileMeasuredMaxHeartRateSerializer;

  @override
  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GMeData_me_onboarding_profile_measuredMaxHeartRate.serializer,
    this,
  ) as Map<String, dynamic>);

  static GMeData_me_onboarding_profile_measuredMaxHeartRate? fromJson(
    Map<String, dynamic> json,
  ) => _i1.serializers.deserializeWith(
    GMeData_me_onboarding_profile_measuredMaxHeartRate.serializer,
    json,
  );
}
