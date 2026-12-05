// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:running_tutor/core/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'save_about_you.var.gql.g.dart';

abstract class GSaveAboutYouVars
    implements Built<GSaveAboutYouVars, GSaveAboutYouVarsBuilder> {
  GSaveAboutYouVars._();

  factory GSaveAboutYouVars([
    void Function(GSaveAboutYouVarsBuilder b) updates,
  ]) = _$GSaveAboutYouVars;

  _i1.GAboutYouInput get input;
  static Serializer<GSaveAboutYouVars> get serializer =>
      _$gSaveAboutYouVarsSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GSaveAboutYouVars.serializer, this)
          as Map<String, dynamic>);

  static GSaveAboutYouVars? fromJson(Map<String, dynamic> json) =>
      _i2.serializers.deserializeWith(GSaveAboutYouVars.serializer, json);
}
