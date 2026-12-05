// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_about_you.var.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveAboutYouVars> _$gSaveAboutYouVarsSerializer =
    _$GSaveAboutYouVarsSerializer();

class _$GSaveAboutYouVarsSerializer
    implements StructuredSerializer<GSaveAboutYouVars> {
  @override
  final Iterable<Type> types = const [GSaveAboutYouVars, _$GSaveAboutYouVars];
  @override
  final String wireName = 'GSaveAboutYouVars';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAboutYouVars object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'input',
      serializers.serialize(
        object.input,
        specifiedType: const FullType(_i1.GAboutYouInput),
      ),
    ];

    return result;
  }

  @override
  GSaveAboutYouVars deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAboutYouVarsBuilder();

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
                  specifiedType: const FullType(_i1.GAboutYouInput),
                )!
                as _i1.GAboutYouInput,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAboutYouVars extends GSaveAboutYouVars {
  @override
  final _i1.GAboutYouInput input;

  factory _$GSaveAboutYouVars([
    void Function(GSaveAboutYouVarsBuilder)? updates,
  ]) => (GSaveAboutYouVarsBuilder()..update(updates))._build();

  _$GSaveAboutYouVars._({required this.input}) : super._();
  @override
  GSaveAboutYouVars rebuild(void Function(GSaveAboutYouVarsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSaveAboutYouVarsBuilder toBuilder() =>
      GSaveAboutYouVarsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAboutYouVars && input == other.input;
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
      r'GSaveAboutYouVars',
    )..add('input', input)).toString();
  }
}

class GSaveAboutYouVarsBuilder
    implements Builder<GSaveAboutYouVars, GSaveAboutYouVarsBuilder> {
  _$GSaveAboutYouVars? _$v;

  _i1.GAboutYouInputBuilder? _input;
  _i1.GAboutYouInputBuilder get input =>
      _$this._input ??= _i1.GAboutYouInputBuilder();
  set input(_i1.GAboutYouInputBuilder? input) => _$this._input = input;

  GSaveAboutYouVarsBuilder();

  GSaveAboutYouVarsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _input = $v.input.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveAboutYouVars other) {
    _$v = other as _$GSaveAboutYouVars;
  }

  @override
  void update(void Function(GSaveAboutYouVarsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAboutYouVars build() => _build();

  _$GSaveAboutYouVars _build() {
    _$GSaveAboutYouVars _$result;
    try {
      _$result = _$v ?? _$GSaveAboutYouVars._(input: input.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'input';
        input.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveAboutYouVars',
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
