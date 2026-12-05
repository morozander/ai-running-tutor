// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'save_health.var.gql.g.dart';

abstract class GSaveHealthVars
    implements Built<GSaveHealthVars, GSaveHealthVarsBuilder> {
  GSaveHealthVars._();

  factory GSaveHealthVars([void Function(GSaveHealthVarsBuilder b) updates]) =
      _$GSaveHealthVars;

  _i1.GHealthInput get input;
  static Serializer<GSaveHealthVars> get serializer =>
      _$gSaveHealthVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GSaveHealthVars.serializer, this)
          as Map<String, dynamic>);

  static GSaveHealthVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GSaveHealthVars.serializer, json);
}
