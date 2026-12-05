// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finish_onboarding.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GFinishOnboardingVars> _$gFinishOnboardingVarsSerializer =
    _$GFinishOnboardingVarsSerializer();

class _$GFinishOnboardingVarsSerializer
    implements StructuredSerializer<GFinishOnboardingVars> {
  @override
  final Iterable<Type> types = const [
    GFinishOnboardingVars,
    _$GFinishOnboardingVars,
  ];
  @override
  final String wireName = 'GFinishOnboardingVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GFinishOnboardingVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return <Object?>[];
  }

  @override
  GFinishOnboardingVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return GFinishOnboardingVarsBuilder().build();
  }
}

class _$GFinishOnboardingVars extends GFinishOnboardingVars {
  factory _$GFinishOnboardingVars([
    void Function(GFinishOnboardingVarsBuilder)? updates,
  ]) => (GFinishOnboardingVarsBuilder()..update(updates))._build();

  _$GFinishOnboardingVars._() : super._();
  @override
  GFinishOnboardingVars rebuild(
    void Function(GFinishOnboardingVarsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GFinishOnboardingVarsBuilder toBuilder() =>
      GFinishOnboardingVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GFinishOnboardingVars;
  }

  @override
  int get hashCode {
    return 98058945;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GFinishOnboardingVars').toString();
  }
}

class GFinishOnboardingVarsBuilder
    implements Builder<GFinishOnboardingVars, GFinishOnboardingVarsBuilder> {
  _$GFinishOnboardingVars? _$v;

  GFinishOnboardingVarsBuilder();

  @override
  void replace(GFinishOnboardingVars other) {
    _$v = other as _$GFinishOnboardingVars;
  }

  @override
  void update(void Function(GFinishOnboardingVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GFinishOnboardingVars build() => _build();

  _$GFinishOnboardingVars _build() {
    final _$result = _$v ?? _$GFinishOnboardingVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
