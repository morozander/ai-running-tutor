// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_extras.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveExtrasVars> _$gSaveExtrasVarsSerializer =
    _$GSaveExtrasVarsSerializer();

class _$GSaveExtrasVarsSerializer
    implements StructuredSerializer<GSaveExtrasVars> {
  @override
  final Iterable<Type> types = const [GSaveExtrasVars, _$GSaveExtrasVars];
  @override
  final String wireName = 'GSaveExtrasVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveExtrasVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'input',
      serializers.serialize(
        object.input,
        specifiedType: const FullType(_i1.GExtrasInput),
      ),
    ];

    return result;
  }

  @override
  GSaveExtrasVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveExtrasVarsBuilder();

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
                  specifiedType: const FullType(_i1.GExtrasInput),
                )!
                as _i1.GExtrasInput,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveExtrasVars extends GSaveExtrasVars {
  @override
  final _i1.GExtrasInput input;

  factory _$GSaveExtrasVars([void Function(GSaveExtrasVarsBuilder)? updates]) =>
      (GSaveExtrasVarsBuilder()..update(updates))._build();

  _$GSaveExtrasVars._({required this.input}) : super._();
  @override
  GSaveExtrasVars rebuild(void Function(GSaveExtrasVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSaveExtrasVarsBuilder toBuilder() => GSaveExtrasVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveExtrasVars && input == other.input;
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
      r'GSaveExtrasVars',
    )..add('input', input)).toString();
  }
}

class GSaveExtrasVarsBuilder
    implements Builder<GSaveExtrasVars, GSaveExtrasVarsBuilder> {
  _$GSaveExtrasVars? _$v;

  _i1.GExtrasInputBuilder? _input;
  _i1.GExtrasInputBuilder get input =>
      _$this._input ??= _i1.GExtrasInputBuilder();
  set input(_i1.GExtrasInputBuilder? input) => _$this._input = input;

  GSaveExtrasVarsBuilder();

  GSaveExtrasVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveExtrasVars other) {
    _$v = other as _$GSaveExtrasVars;
  }

  @override
  void update(void Function(GSaveExtrasVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveExtrasVars build() => _build();

  _$GSaveExtrasVars _build() {
    _$GSaveExtrasVars _$result;
    try {
      _$result = _$v ?? _$GSaveExtrasVars._(input: input.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveExtrasVars',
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
