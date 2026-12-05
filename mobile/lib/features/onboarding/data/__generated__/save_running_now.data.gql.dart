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
