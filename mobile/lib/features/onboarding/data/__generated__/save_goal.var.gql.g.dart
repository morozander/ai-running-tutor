// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_goal.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveGoalVars> _$gSaveGoalVarsSerializer =
    _$GSaveGoalVarsSerializer();

class _$GSaveGoalVarsSerializer implements StructuredSerializer<GSaveGoalVars> {
  @override
  final Iterable<Type> types = const [GSaveGoalVars, _$GSaveGoalVars];
  @override
  final String wireName = 'GSaveGoalVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveGoalVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'input',
      serializers.serialize(
        object.input,
        specifiedType: const FullType(_i1.GGoalInput),
      ),
    ];

    return result;
  }

  @override
  GSaveGoalVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveGoalVarsBuilder();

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
                  specifiedType: const FullType(_i1.GGoalInput),
                )!
                as _i1.GGoalInput,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveGoalVars extends GSaveGoalVars {
  @override
  final _i1.GGoalInput input;

  factory _$GSaveGoalVars([void Function(GSaveGoalVarsBuilder)? updates]) =>
      (GSaveGoalVarsBuilder()..update(updates))._build();

  _$GSaveGoalVars._({required this.input}) : super._();
  @override
  GSaveGoalVars rebuild(void Function(GSaveGoalVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSaveGoalVarsBuilder toBuilder() => GSaveGoalVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveGoalVars && input == other.input;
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
      r'GSaveGoalVars',
    )..add('input', input)).toString();
  }
}

class GSaveGoalVarsBuilder
    implements Builder<GSaveGoalVars, GSaveGoalVarsBuilder> {
  _$GSaveGoalVars? _$v;

  _i1.GGoalInputBuilder? _input;
  _i1.GGoalInputBuilder get input => _$this._input ??= _i1.GGoalInputBuilder();
  set input(_i1.GGoalInputBuilder? input) => _$this._input = input;

  GSaveGoalVarsBuilder();

  GSaveGoalVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveGoalVars other) {
    _$v = other as _$GSaveGoalVars;
  }

  @override
  void update(void Function(GSaveGoalVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveGoalVars build() => _build();

  _$GSaveGoalVars _build() {
    _$GSaveGoalVars _$result;
    try {
      _$result = _$v ?? _$GSaveGoalVars._(input: input.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveGoalVars',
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
