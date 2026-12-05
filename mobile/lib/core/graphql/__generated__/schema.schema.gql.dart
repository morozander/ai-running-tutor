// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    as _i2;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i1;

part 'schema.schema.gql.g.dart';

abstract class GConfirmRegistrationInput
    implements
        Built<GConfirmRegistrationInput, GConfirmRegistrationInputBuilder> {
  GConfirmRegistrationInput._();

  factory GConfirmRegistrationInput([
    void Function(GConfirmRegistrationInputBuilder b) updates,
  ]) = _$GConfirmRegistrationInput;

  String get code;
  String get email;
  static Serializer<GConfirmRegistrationInput> get serializer =>
      _$gConfirmRegistrationInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GConfirmRegistrationInput.serializer, this)
          as Map<String, dynamic>);

  static GConfirmRegistrationInput? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GConfirmRegistrationInput.serializer, json);
}

abstract class GDateTime implements Built<GDateTime, GDateTimeBuilder> {
  GDateTime._();

  factory GDateTime([String? value]) =>
      _$GDateTime((b) => value != null ? (b..value = value) : b);

  String get value;
  @BuiltValueSerializer(custom: true)
  static Serializer<GDateTime> get serializer =>
      _i2.DefaultScalarSerializer<GDateTime>(
        (Object serialized) => GDateTime((serialized as String?)),
      );
}

abstract class GLoginInput implements Built<GLoginInput, GLoginInputBuilder> {
  GLoginInput._();

  factory GLoginInput([void Function(GLoginInputBuilder b) updates]) =
      _$GLoginInput;

  String get email;
  String get password;
  static Serializer<GLoginInput> get serializer => _$gLoginInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GLoginInput.serializer, this)
          as Map<String, dynamic>);

  static GLoginInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GLoginInput.serializer, json);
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

  Map<String, dynamic> toJson() => (_i1.serializers.serializeWith(
    GPresignedDownloadUrlInput.serializer,
    this,
  ) as Map<String, dynamic>);

  static GPresignedDownloadUrlInput? fromJson(Map<String, dynamic> json) => _i1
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
      (_i1.serializers.serializeWith(GPresignedUploadUrlInput.serializer, this)
          as Map<String, dynamic>);

  static GPresignedUploadUrlInput? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GPresignedUploadUrlInput.serializer, json);
}

abstract class GRefreshTokenInput
    implements Built<GRefreshTokenInput, GRefreshTokenInputBuilder> {
  GRefreshTokenInput._();

  factory GRefreshTokenInput([
    void Function(GRefreshTokenInputBuilder b) updates,
  ]) = _$GRefreshTokenInput;

  String get refreshToken;
  static Serializer<GRefreshTokenInput> get serializer =>
      _$gRefreshTokenInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GRefreshTokenInput.serializer, this)
          as Map<String, dynamic>);

  static GRefreshTokenInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GRefreshTokenInput.serializer, json);
}

abstract class GRegisterUserInput
    implements Built<GRegisterUserInput, GRegisterUserInputBuilder> {
  GRegisterUserInput._();

  factory GRegisterUserInput([
    void Function(GRegisterUserInputBuilder b) updates,
  ]) = _$GRegisterUserInput;

  String get email;
  String get firstName;
  String? get lastName;
  String get password;
  static Serializer<GRegisterUserInput> get serializer =>
      _$gRegisterUserInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GRegisterUserInput.serializer, this)
          as Map<String, dynamic>);

  static GRegisterUserInput? fromJson(Map<String, dynamic> json) =>
      _i1.serializers.deserializeWith(GRegisterUserInput.serializer, json);
}

abstract class GResendVerificationInput
    implements
        Built<GResendVerificationInput, GResendVerificationInputBuilder> {
  GResendVerificationInput._();

  factory GResendVerificationInput([
    void Function(GResendVerificationInputBuilder b) updates,
  ]) = _$GResendVerificationInput;

  String get email;
  static Serializer<GResendVerificationInput> get serializer =>
      _$gResendVerificationInputSerializer;

  Map<String, dynamic> toJson() =>
      (_i1.serializers.serializeWith(GResendVerificationInput.serializer, this)
          as Map<String, dynamic>);

  static GResendVerificationInput? fromJson(Map<String, dynamic> json) => _i1
      .serializers
      .deserializeWith(GResendVerificationInput.serializer, json);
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
