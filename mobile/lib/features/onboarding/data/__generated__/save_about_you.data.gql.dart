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
