// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    as _i1;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i2;

part 'schema.schema.gql.g.dart';

abstract class GDateTime implements Built<GDateTime, GDateTimeBuilder> {
  GDateTime._();

  factory GDateTime([String? value]) =>
      _$GDateTime((b) => value != null ? (b..value = value) : b);

  String get value;
  @BuiltValueSerializer(custom: true)
  static Serializer<GDateTime> get serializer =>
      _i1.DefaultScalarSerializer<GDateTime>(
        (Object serialized) => GDateTime((serialized as String?)),
      );
}

abstract class GPresignedDownloadUrlInput
    implements
        Built<GPresignedDownloadUrlInput, GPresignedDownloadUrlInputBuilder> {
  GPresignedDownloadUrlInput._();

  factory GPresignedDownloadUrlInput([
    void Function(GPresignedDownloadUrlInputBuilder b) updates,
  ]) = _$GPresignedDownloadUrlInput;

  String get key;
  static Serializer<GPresignedDownloadUrlInput> get serializer =>
      _$gPresignedDownloadUrlInputSerializer;

  Map<String, dynamic> toJson() => (_i2.serializers.serializeWith(
    GPresignedDownloadUrlInput.serializer,
    this,
  ) as Map<String, dynamic>);

  static GPresignedDownloadUrlInput? fromJson(Map<String, dynamic> json) => _i2
      .serializers
      .deserializeWith(GPresignedDownloadUrlInput.serializer, json);
}

abstract class GPresignedUploadUrlInput
    implements
        Built<GPresignedUploadUrlInput, GPresignedUploadUrlInputBuilder> {
  GPresignedUploadUrlInput._();

  factory GPresignedUploadUrlInput([
    void Function(GPresignedUploadUrlInputBuilder b) updates,
  ]) = _$GPresignedUploadUrlInput;

  String get contentType;
  String? get folder;
  static Serializer<GPresignedUploadUrlInput> get serializer =>
      _$gPresignedUploadUrlInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i2.serializers.serializeWith(GPresignedUploadUrlInput.serializer, this)
          as Map<String, dynamic>);

  static GPresignedUploadUrlInput? fromJson(Map<String, dynamic> json) => _i2
      .serializers
      .deserializeWith(GPresignedUploadUrlInput.serializer, json);
}

class GUserRole extends EnumClass {
  const GUserRole._(String name) : super(name);

  static const GUserRole ADMIN = _$gUserRoleADMIN;

  static const GUserRole USER = _$gUserRoleUSER;

  static Serializer<GUserRole> get serializer => _$gUserRoleSerializer;

  static BuiltSet<GUserRole> get values => _$gUserRoleValues;

  static GUserRole valueOf(String name) => _$gUserRoleValueOf(name);
}

const Map<String, Set<String>> possibleTypesMap = {};
