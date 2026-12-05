// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_pain_stopped.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GReportPainStoppedVars> _$gReportPainStoppedVarsSerializer =
    _$GReportPainStoppedVarsSerializer();

class _$GReportPainStoppedVarsSerializer
    implements StructuredSerializer<GReportPainStoppedVars> {
  @override
  final Iterable<Type> types = const [
    GReportPainStoppedVars,
    _$GReportPainStoppedVars,
  ];
  @override
  final String wireName = 'GReportPainStoppedVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GReportPainStoppedVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return <Object?>[];
  }

  @override
  GReportPainStoppedVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return GReportPainStoppedVarsBuilder().build();
  }
}

class _$GReportPainStoppedVars extends GReportPainStoppedVars {
  factory _$GReportPainStoppedVars([
    void Function(GReportPainStoppedVarsBuilder)? updates,
  ]) => (GReportPainStoppedVarsBuilder()..update(updates))._build();

  _$GReportPainStoppedVars._() : super._();
  @override
  GReportPainStoppedVars rebuild(
    void Function(GReportPainStoppedVarsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GReportPainStoppedVarsBuilder toBuilder() =>
      GReportPainStoppedVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GReportPainStoppedVars;
  }

  @override
  int get hashCode {
    return 810455311;
  }

  @override
  String toString() {
    return newBuiltValueToStringHelper(r'GReportPainStoppedVars').toString();
  }
}

class GReportPainStoppedVarsBuilder
    implements Builder<GReportPainStoppedVars, GReportPainStoppedVarsBuilder> {
  _$GReportPainStoppedVars? _$v;

  GReportPainStoppedVarsBuilder();

  @override
  void replace(GReportPainStoppedVars other) {
    _$v = other as _$GReportPainStoppedVars;
  }

  @override
  void update(void Function(GReportPainStoppedVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GReportPainStoppedVars build() => _build();

  _$GReportPainStoppedVars _build() {
    final _$result = _$v ?? _$GReportPainStoppedVars._();
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
