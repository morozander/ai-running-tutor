// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'save_availability.var.gql.g.dart';

abstract class GSaveAvailabilityVars
    implements Built<GSaveAvailabilityVars, GSaveAvailabilityVarsBuilder> {
  GSaveAvailabilityVars._();

  factory GSaveAvailabilityVars([
    void Function(GSaveAvailabilityVarsBuilder b) updates,
  ]) = _$GSaveAvailabilityVars;

  _i1.GAvailabilityInput get input;
  static Serializer<GSaveAvailabilityVars> get serializer =>
      _$gSaveAvailabilityVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GSaveAvailabilityVars.serializer, this)
          as Map<String, dynamic>);

  static GSaveAvailabilityVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GSaveAvailabilityVars.serializer, json);
}
