// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_health.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveHealthVars> _$gSaveHealthVarsSerializer =
    _$GSaveHealthVarsSerializer();

class _$GSaveHealthVarsSerializer
    implements StructuredSerializer<GSaveHealthVars> {
  @override
  final Iterable<Type> types = const [GSaveHealthVars, _$GSaveHealthVars];
  @override
  final String wireName = 'GSaveHealthVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveHealthVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'input',
      serializers.serialize(
        object.input,
        specifiedType: const FullType(_i1.GHealthInput),
      ),
    ];

    return result;
  }

  @override
  GSaveHealthVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveHealthVarsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'input':
          result.input.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(_i1.GHealthInput),
                )!
                as _i1.GHealthInput,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveHealthVars extends GSaveHealthVars {
  @override
  final _i1.GHealthInput input;

  factory _$GSaveHealthVars([void Function(GSaveHealthVarsBuilder)? updates]) =>
      (GSaveHealthVarsBuilder()..update(updates))._build();

  _$GSaveHealthVars._({required this.input}) : super._();
  @override
  GSaveHealthVars rebuild(void Function(GSaveHealthVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSaveHealthVarsBuilder toBuilder() => GSaveHealthVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveHealthVars && input == other.input;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, input.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GSaveHealthVars',
    )..add('input', input)).toString();
  }
}

class GSaveHealthVarsBuilder
    implements Builder<GSaveHealthVars, GSaveHealthVarsBuilder> {
  _$GSaveHealthVars? _$v;

  _i1.GHealthInputBuilder? _input;
  _i1.GHealthInputBuilder get input =>
      _$this._input ??= _i1.GHealthInputBuilder();
  set input(_i1.GHealthInputBuilder? input) => _$this._input = input;

  GSaveHealthVarsBuilder();

  GSaveHealthVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveHealthVars other) {
    _$v = other as _$GSaveHealthVars;
  }

  @override
  void update(void Function(GSaveHealthVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveHealthVars build() => _build();

  _$GSaveHealthVars _build() {
    _$GSaveHealthVars _$result;
    try {
      _$result = _$v ?? _$GSaveHealthVars._(input: input.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveHealthVars',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
