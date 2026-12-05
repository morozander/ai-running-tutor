// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schema.schema.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GUserRole _$gUserRoleADMIN = const GUserRole._('ADMIN');
const GUserRole _$gUserRoleUSER = const GUserRole._('USER');

GUserRole _$gUserRoleValueOf(String name) {
  switch (name) {
    case 'ADMIN':
      return _$gUserRoleADMIN;
    case 'USER':
      return _$gUserRoleUSER;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GUserRole> _$gUserRoleValues = BuiltSet<GUserRole>(
  const <GUserRole>[_$gUserRoleADMIN, _$gUserRoleUSER],
);

Serializer<GPresignedDownloadUrlInput> _$gPresignedDownloadUrlInputSerializer =
    _$GPresignedDownloadUrlInputSerializer();
Serializer<GPresignedUploadUrlInput> _$gPresignedUploadUrlInputSerializer =
    _$GPresignedUploadUrlInputSerializer();
Serializer<GUserRole> _$gUserRoleSerializer = _$GUserRoleSerializer();

class _$GPresignedDownloadUrlInputSerializer
    implements StructuredSerializer<GPresignedDownloadUrlInput> {
  @override
  final Iterable<Type> types = const [
    GPresignedDownloadUrlInput,
    _$GPresignedDownloadUrlInput,
  ];
  @override
  final String wireName = 'GPresignedDownloadUrlInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GPresignedDownloadUrlInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'key',
      serializers.serialize(object.key, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GPresignedDownloadUrlInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GPresignedDownloadUrlInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'key':
          result.key =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
      }
    }

    return result.build();
  }
}

class _$GPresignedUploadUrlInputSerializer
    implements StructuredSerializer<GPresignedUploadUrlInput> {
  @override
  final Iterable<Type> types = const [
    GPresignedUploadUrlInput,
    _$GPresignedUploadUrlInput,
  ];
  @override
  final String wireName = 'GPresignedUploadUrlInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GPresignedUploadUrlInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'contentType',
      serializers.serialize(
        object.contentType,
        specifiedType: const FullType(String),
      ),
    ];
    Object? value;
    value = object.folder;
    if (value != null) {
      result
        ..add('folder')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  GPresignedUploadUrlInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GPresignedUploadUrlInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'contentType':
          result.contentType =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'folder':
          result.folder = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GUserRoleSerializer implements PrimitiveSerializer<GUserRole> {
  @override
  final Iterable<Type> types = const <Type>[GUserRole];
  @override
  final String wireName = 'GUserRole';

  @override
  Object serialize(
    Serializers serializers,
    GUserRole object, {
    FullType specifiedType = FullType.unspecified,
  }) => object.name;

  @override
  GUserRole deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GUserRole.valueOf(serialized as String);
}

class _$GDateTime extends GDateTime {
  @override
  final String value;

  factory _$GDateTime([void Function(GDateTimeBuilder)? updates]) =>
      (GDateTimeBuilder()..update(updates))._build();

  _$GDateTime._({required this.value}) : super._();
  @override
  GDateTime rebuild(void Function(GDateTimeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GDateTimeBuilder toBuilder() => GDateTimeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GDateTime && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GDateTime',
    )..add('value', value)).toString();
  }
}

class GDateTimeBuilder implements Builder<GDateTime, GDateTimeBuilder> {
  _$GDateTime? _$v;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  GDateTimeBuilder();

  GDateTimeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GDateTime other) {
    _$v = other as _$GDateTime;
  }

  @override
  void update(void Function(GDateTimeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GDateTime build() => _build();

  _$GDateTime _build() {
    final _$result =
        _$v ??
        _$GDateTime._(
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'GDateTime',
            'value',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GPresignedDownloadUrlInput extends GPresignedDownloadUrlInput {
  @override
  final String key;

  factory _$GPresignedDownloadUrlInput([
    void Function(GPresignedDownloadUrlInputBuilder)? updates,
  ]) => (GPresignedDownloadUrlInputBuilder()..update(updates))._build();

  _$GPresignedDownloadUrlInput._({required this.key}) : super._();
  @override
  GPresignedDownloadUrlInput rebuild(
    void Function(GPresignedDownloadUrlInputBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GPresignedDownloadUrlInputBuilder toBuilder() =>
      GPresignedDownloadUrlInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GPresignedDownloadUrlInput && key == other.key;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GPresignedDownloadUrlInput',
    )..add('key', key)).toString();
  }
}

class GPresignedDownloadUrlInputBuilder
    implements
        Builder<GPresignedDownloadUrlInput, GPresignedDownloadUrlInputBuilder> {
  _$GPresignedDownloadUrlInput? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  GPresignedDownloadUrlInputBuilder();

  GPresignedDownloadUrlInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GPresignedDownloadUrlInput other) {
    _$v = other as _$GPresignedDownloadUrlInput;
  }

  @override
  void update(void Function(GPresignedDownloadUrlInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GPresignedDownloadUrlInput build() => _build();

  _$GPresignedDownloadUrlInput _build() {
    final _$result =
        _$v ??
        _$GPresignedDownloadUrlInput._(
          key: BuiltValueNullFieldError.checkNotNull(
            key,
            r'GPresignedDownloadUrlInput',
            'key',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GPresignedUploadUrlInput extends GPresignedUploadUrlInput {
  @override
  final String contentType;
  @override
  final String? folder;

  factory _$GPresignedUploadUrlInput([
    void Function(GPresignedUploadUrlInputBuilder)? updates,
  ]) => (GPresignedUploadUrlInputBuilder()..update(updates))._build();

  _$GPresignedUploadUrlInput._({required this.contentType, this.folder})
    : super._();
  @override
  GPresignedUploadUrlInput rebuild(
    void Function(GPresignedUploadUrlInputBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GPresignedUploadUrlInputBuilder toBuilder() =>
      GPresignedUploadUrlInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GPresignedUploadUrlInput &&
        contentType == other.contentType &&
        folder == other.folder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contentType.hashCode);
    _$hash = $jc(_$hash, folder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GPresignedUploadUrlInput')
          ..add('contentType', contentType)
          ..add('folder', folder))
        .toString();
  }
}

class GPresignedUploadUrlInputBuilder
    implements
        Builder<GPresignedUploadUrlInput, GPresignedUploadUrlInputBuilder> {
  _$GPresignedUploadUrlInput? _$v;

  String? _contentType;
  String? get contentType => _$this._contentType;
  set contentType(String? contentType) => _$this._contentType = contentType;

  String? _folder;
  String? get folder => _$this._folder;
  set folder(String? folder) => _$this._folder = folder;

  GPresignedUploadUrlInputBuilder();

  GPresignedUploadUrlInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contentType = $v.contentType;
      _folder = $v.folder;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GPresignedUploadUrlInput other) {
    _$v = other as _$GPresignedUploadUrlInput;
  }

  @override
  void update(void Function(GPresignedUploadUrlInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GPresignedUploadUrlInput build() => _build();

  _$GPresignedUploadUrlInput _build() {
    final _$result =
        _$v ??
        _$GPresignedUploadUrlInput._(
          contentType: BuiltValueNullFieldError.checkNotNull(
            contentType,
            r'GPresignedUploadUrlInput',
            'contentType',
          ),
          folder: folder,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
