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
