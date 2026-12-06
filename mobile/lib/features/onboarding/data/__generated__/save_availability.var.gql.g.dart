// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_availability.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveAvailabilityVars> _$gSaveAvailabilityVarsSerializer =
    _$GSaveAvailabilityVarsSerializer();

class _$GSaveAvailabilityVarsSerializer
    implements StructuredSerializer<GSaveAvailabilityVars> {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityVars,
    _$GSaveAvailabilityVars,
  ];
  @override
  final String wireName = 'GSaveAvailabilityVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'input',
      serializers.serialize(
        object.input,
        specifiedType: const FullType(_i1.GAvailabilityInput),
      ),
    ];

    return result;
  }

  @override
  GSaveAvailabilityVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAvailabilityVarsBuilder();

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
                  specifiedType: const FullType(_i1.GAvailabilityInput),
                )!
                as _i1.GAvailabilityInput,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAvailabilityVars extends GSaveAvailabilityVars {
  @override
  final _i1.GAvailabilityInput input;

  factory _$GSaveAvailabilityVars([
    void Function(GSaveAvailabilityVarsBuilder)? updates,
  ]) => (GSaveAvailabilityVarsBuilder()..update(updates))._build();

  _$GSaveAvailabilityVars._({required this.input}) : super._();
  @override
  GSaveAvailabilityVars rebuild(
    void Function(GSaveAvailabilityVarsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityVarsBuilder toBuilder() =>
      GSaveAvailabilityVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAvailabilityVars && input == other.input;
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
      r'GSaveAvailabilityVars',
    )..add('input', input)).toString();
  }
}

class GSaveAvailabilityVarsBuilder
    implements Builder<GSaveAvailabilityVars, GSaveAvailabilityVarsBuilder> {
  _$GSaveAvailabilityVars? _$v;

  _i1.GAvailabilityInputBuilder? _input;
  _i1.GAvailabilityInputBuilder get input =>
      _$this._input ??= _i1.GAvailabilityInputBuilder();
  set input(_i1.GAvailabilityInputBuilder? input) => _$this._input = input;

  GSaveAvailabilityVarsBuilder();

  GSaveAvailabilityVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveAvailabilityVars other) {
    _$v = other as _$GSaveAvailabilityVars;
  }

  @override
  void update(void Function(GSaveAvailabilityVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityVars build() => _build();

  _$GSaveAvailabilityVars _build() {
    _$GSaveAvailabilityVars _$result;
    try {
      _$result = _$v ?? _$GSaveAvailabilityVars._(input: input.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveAvailabilityVars',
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
