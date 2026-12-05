// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'save_goal.var.gql.g.dart';

abstract class GSaveGoalVars
    implements Built<GSaveGoalVars, GSaveGoalVarsBuilder> {
  GSaveGoalVars._();

  factory GSaveGoalVars([void Function(GSaveGoalVarsBuilder b) updates]) =
      _$GSaveGoalVars;

  _i1.GGoalInput get input;
  static Serializer<GSaveGoalVars> get serializer => _$gSaveGoalVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GSaveGoalVars.serializer, this)
          as Map<String, dynamic>);

  static GSaveGoalVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GSaveGoalVars.serializer, json);
}
