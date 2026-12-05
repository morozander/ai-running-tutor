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
