// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql/ast.dart' as _i5;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.ast.gql.dart'
    as _i4;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.data.gql.dart'
    as _i2;
import 'package:running_tutor/core/account/__generated__/onboarding_fields.var.gql.dart'
    as _i3;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i6;

part 'onboarding_fields.req.gql.g.dart';

abstract class GOnboardingFieldsReq
    implements
        Built<GOnboardingFieldsReq, GOnboardingFieldsReqBuilder>,
        _i1.FragmentRequest<
          _i2.GOnboardingFieldsData,
          _i3.GOnboardingFieldsVars
        > {
  GOnboardingFieldsReq._();

  factory GOnboardingFieldsReq([
    void Function(GOnboardingFieldsReqBuilder b) updates,
  ]) = _$GOnboardingFieldsReq;

  static void _initializeBuilder(GOnboardingFieldsReqBuilder b) => b
    ..document = _i4.document
    ..fragmentName = 'OnboardingFields';

  @override
  _i3.GOnboardingFieldsVars get vars;
  @override
  _i5.DocumentNode get document;
  @override
  String? get fragmentName;
  @override
  Map<String, dynamic> get idFields;
  @override
  _i2.GOnboardingFieldsData? parseData(Map<String, dynamic> json) =>
      _i2.GOnboardingFieldsData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GOnboardingFieldsData data) =>
      data.toJson();

  static Serializer<GOnboardingFieldsReq> get serializer =>
      _$gOnboardingFieldsReqSerializer;

  Map<String, dynamic> toJson() =>
      (_i6.serializers.serializeWith(GOnboardingFieldsReq.serializer, this)
          as Map<String, dynamic>);

  static GOnboardingFieldsReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(GOnboardingFieldsReq.serializer, json);
}
