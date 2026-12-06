// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_fields.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GOnboardingFieldsVars> _$gOnboardingFieldsVarsSerializer =
    _$GOnboardingFieldsVarsSerializer();

class _$GOnboardingFieldsVarsSerializer
    implements StructuredSerializer<GOnboardingFieldsVars> {
  @override
  final Iterable<Type> types = const [
    GOnboardingFieldsVars,
    _$GOnboardingFieldsVars,
  ];
  @override
  final String wireName = 'GOnboardingFieldsVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GOnboardingFieldsVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return <Object?>[];
  }

  @override
  GOnboardingFieldsVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return GOnboardingFieldsVarsBuilder().build();
  }
}

class _$GOnboardingFieldsVars extends GOnboardingFieldsVars {
  factory _$GOnboardingFieldsVars([
    void Function(GOnboardingFieldsVarsBuilder)? updates,
  ]) => (GOnboardingFieldsVarsBuilder()..update(updates))._build();

  _$GOnboardingFieldsVars._() : super._();
  @override
  GOnboardingFieldsVars rebuild(
    void Function(GOnboardingFieldsVarsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GOnboardingFieldsVarsBuilder toBuilder() =>
      GOnboardingFieldsVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GOnboardingFieldsVars;
  }

  @override
  int get hashCode {
    return 227798963;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GOnboardingFieldsVars').toString();
  }
}

class GOnboardingFieldsVarsBuilder
    implements Builder<GOnboardingFieldsVars, GOnboardingFieldsVarsBuilder> {
  _$GOnboardingFieldsVars? _$v;

  GOnboardingFieldsVarsBuilder();

  @override
  void replace(GOnboardingFieldsVars other) {
    _$v = other as _$GOnboardingFieldsVars;
  }

  @override
  void update(void Function(GOnboardingFieldsVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GOnboardingFieldsVars build() => _build();

  _$GOnboardingFieldsVars _build() {
    final _$result = _$v ?? _$GOnboardingFieldsVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
