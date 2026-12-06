// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i1;

part 'onboarding_fields.var.gql.g.dart';

abstract class GOnboardingFieldsVars
    implements Built<GOnboardingFieldsVars, GOnboardingFieldsVarsBuilder> {
  GOnboardingFieldsVars._();

  factory GOnboardingFieldsVars([
    void Function(GOnboardingFieldsVarsBuilder b) updates,
  ]) = _$GOnboardingFieldsVars;

  static Serializer<GOnboardingFieldsVars> get serializer =>
      _$gOnboardingFieldsVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GOnboardingFieldsVars.serializer, this)
          as Map<String, dynamic>);

  static GOnboardingFieldsVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GOnboardingFieldsVars.serializer, json);
}
