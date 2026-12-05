// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_running_now.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveRunningNowVars> _$gSaveRunningNowVarsSerializer =
    _$GSaveRunningNowVarsSerializer();

class _$GSaveRunningNowVarsSerializer
    implements StructuredSerializer<GSaveRunningNowVars> {
  @override
  final Iterable<Type> types = const [
    GSaveRunningNowVars,
    _$GSaveRunningNowVars,
  ];
  @override
  final String wireName = 'GSaveRunningNowVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveRunningNowVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'input',
      serializers.serialize(
        object.input,
        specifiedType: const FullType(_i1.GRunningNowInput),
      ),
    ];

    return result;
  }

  @override
  GSaveRunningNowVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveRunningNowVarsBuilder();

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
                  specifiedType: const FullType(_i1.GRunningNowInput),
                )!
                as _i1.GRunningNowInput,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveRunningNowVars extends GSaveRunningNowVars {
  @override
  final _i1.GRunningNowInput input;

  factory _$GSaveRunningNowVars([
    void Function(GSaveRunningNowVarsBuilder)? updates,
  ]) => (GSaveRunningNowVarsBuilder()..update(updates))._build();

  _$GSaveRunningNowVars._({required this.input}) : super._();
  @override
  GSaveRunningNowVars rebuild(
    void Function(GSaveRunningNowVarsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveRunningNowVarsBuilder toBuilder() =>
      GSaveRunningNowVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveRunningNowVars && input == other.input;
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
      r'GSaveRunningNowVars',
    )..add('input', input)).toString();
  }
}

class GSaveRunningNowVarsBuilder
    implements Builder<GSaveRunningNowVars, GSaveRunningNowVarsBuilder> {
  _$GSaveRunningNowVars? _$v;

  _i1.GRunningNowInputBuilder? _input;
  _i1.GRunningNowInputBuilder get input =>
      _$this._input ??= _i1.GRunningNowInputBuilder();
  set input(_i1.GRunningNowInputBuilder? input) => _$this._input = input;

  GSaveRunningNowVarsBuilder();

  GSaveRunningNowVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveRunningNowVars other) {
    _$v = other as _$GSaveRunningNowVars;
  }

  @override
  void update(void Function(GSaveRunningNowVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveRunningNowVars build() => _build();

  _$GSaveRunningNowVars _build() {
    _$GSaveRunningNowVars _$result;
    try {
      _$result = _$v ?? _$GSaveRunningNowVars._(input: input.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveRunningNowVars',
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
