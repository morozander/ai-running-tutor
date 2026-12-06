// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'save_running_now.var.gql.g.dart';

abstract class GSaveRunningNowVars
    implements Built<GSaveRunningNowVars, GSaveRunningNowVarsBuilder> {
  GSaveRunningNowVars._();

  factory GSaveRunningNowVars([
    void Function(GSaveRunningNowVarsBuilder b) updates,
  ]) = _$GSaveRunningNowVars;

  _i1.GRunningNowInput get input;
  static Serializer<GSaveRunningNowVars> get serializer =>
      _$gSaveRunningNowVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GSaveRunningNowVars.serializer, this)
          as Map<String, dynamic>);

  static GSaveRunningNowVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GSaveRunningNowVars.serializer, json);
}
