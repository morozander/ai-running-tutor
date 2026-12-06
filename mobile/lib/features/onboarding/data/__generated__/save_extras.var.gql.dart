// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'save_extras.var.gql.g.dart';

abstract class GSaveExtrasVars
    implements Built<GSaveExtrasVars, GSaveExtrasVarsBuilder> {
  GSaveExtrasVars._();

  factory GSaveExtrasVars([void Function(GSaveExtrasVarsBuilder b) updates]) =
      _$GSaveExtrasVars;

  _i1.GExtrasInput get input;
  static Serializer<GSaveExtrasVars> get serializer =>
      _$gSaveExtrasVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GSaveExtrasVars.serializer, this)
          as Map<String, dynamic>);

  static GSaveExtrasVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GSaveExtrasVars.serializer, json);
}
