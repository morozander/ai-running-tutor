// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i1;

part 'report_pain_stopped.var.gql.g.dart';

abstract class GReportPainStoppedVars
    implements Built<GReportPainStoppedVars, GReportPainStoppedVarsBuilder> {
  GReportPainStoppedVars._();

  factory GReportPainStoppedVars([
    void Function(GReportPainStoppedVarsBuilder b) updates,
  ]) = _$GReportPainStoppedVars;

  static Serializer<GReportPainStoppedVars> get serializer =>
      _$gReportPainStoppedVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GReportPainStoppedVars.serializer, this)
          as Map<String, dynamic>);

  static GReportPainStoppedVars? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GReportPainStoppedVars.serializer, json);
}
