// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i1;

part 'finish_onboarding.var.gql.g.dart';

abstract class GFinishOnboardingVars
    implements Built<GFinishOnboardingVars, GFinishOnboardingVarsBuilder> {
  GFinishOnboardingVars._();

  factory GFinishOnboardingVars([
    void Function(GFinishOnboardingVarsBuilder b) updates,
  ]) = _$GFinishOnboardingVars;

  static Serializer<GFinishOnboardingVars> get serializer =>
      _$gFinishOnboardingVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GFinishOnboardingVars.serializer, this)
          as Map<String, dynamic>);

  static GFinishOnboardingVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GFinishOnboardingVars.serializer, json);
}
