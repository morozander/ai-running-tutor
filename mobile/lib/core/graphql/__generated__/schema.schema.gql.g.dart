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

Serializer<GConfirmRegistrationInput> _$gConfirmRegistrationInputSerializer =
    _$GConfirmRegistrationInputSerializer();
Serializer<GLoginInput> _$gLoginInputSerializer = _$GLoginInputSerializer();
Serializer<GPresignedDownloadUrlInput> _$gPresignedDownloadUrlInputSerializer =
    _$GPresignedDownloadUrlInputSerializer();
Serializer<GPresignedUploadUrlInput> _$gPresignedUploadUrlInputSerializer =
    _$GPresignedUploadUrlInputSerializer();
Serializer<GRefreshTokenInput> _$gRefreshTokenInputSerializer =
    _$GRefreshTokenInputSerializer();
Serializer<GRegisterUserInput> _$gRegisterUserInputSerializer =
    _$GRegisterUserInputSerializer();
Serializer<GResendVerificationInput> _$gResendVerificationInputSerializer =
    _$GResendVerificationInputSerializer();
Serializer<GUserRole> _$gUserRoleSerializer = _$GUserRoleSerializer();

class _$GConfirmRegistrationInputSerializer
    implements StructuredSerializer<GConfirmRegistrationInput> {
  @override
  final Iterable<Type> types = const [
    GConfirmRegistrationInput,
    _$GConfirmRegistrationInput,
  ];
  @override
  final String wireName = 'GConfirmRegistrationInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GConfirmRegistrationInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'code',
      serializers.serialize(object.code, specifiedType: const FullType(String)),
      'email',
      serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  GConfirmRegistrationInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GConfirmRegistrationInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'code':
          result.code =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'email':
          result.email =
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

class _$GLoginInputSerializer implements StructuredSerializer<GLoginInput> {
  @override
  final Iterable<Type> types = const [GLoginInput, _$GLoginInput];
  @override
  final String wireName = 'GLoginInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GLoginInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'email',
      serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      ),
      'password',
      serializers.serialize(
        object.password,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  GLoginInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GLoginInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'email':
          result.email =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'password':
          result.password =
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

class _$GRefreshTokenInputSerializer
    implements StructuredSerializer<GRefreshTokenInput> {
  @override
  final Iterable<Type> types = const [GRefreshTokenInput, _$GRefreshTokenInput];
  @override
  final String wireName = 'GRefreshTokenInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GRefreshTokenInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'refreshToken',
      serializers.serialize(
        object.refreshToken,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  GRefreshTokenInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GRefreshTokenInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'refreshToken':
          result.refreshToken =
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

class _$GRegisterUserInputSerializer
    implements StructuredSerializer<GRegisterUserInput> {
  @override
  final Iterable<Type> types = const [GRegisterUserInput, _$GRegisterUserInput];
  @override
  final String wireName = 'GRegisterUserInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GRegisterUserInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'email',
      serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      ),
      'firstName',
      serializers.serialize(
        object.firstName,
        specifiedType: const FullType(String),
      ),
      'password',
      serializers.serialize(
        object.password,
        specifiedType: const FullType(String),
      ),
    ];
    Object? value;
    value = object.lastName;
    if (value != null) {
      result
        ..add('lastName')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  GRegisterUserInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GRegisterUserInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'email':
          result.email =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'firstName':
          result.firstName =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'lastName':
          result.lastName = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
        case 'password':
          result.password =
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

class _$GResendVerificationInputSerializer
    implements StructuredSerializer<GResendVerificationInput> {
  @override
  final Iterable<Type> types = const [
    GResendVerificationInput,
    _$GResendVerificationInput,
  ];
  @override
  final String wireName = 'GResendVerificationInput';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GResendVerificationInput object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'email',
      serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  GResendVerificationInput deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GResendVerificationInputBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'email':
          result.email =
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

class _$GConfirmRegistrationInput extends GConfirmRegistrationInput {
  @override
  final String code;
  @override
  final String email;

  factory _$GConfirmRegistrationInput([
    void Function(GConfirmRegistrationInputBuilder)? updates,
  ]) => (GConfirmRegistrationInputBuilder()..update(updates))._build();

  _$GConfirmRegistrationInput._({required this.code, required this.email})
    : super._();
  @override
  GConfirmRegistrationInput rebuild(
    void Function(GConfirmRegistrationInputBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GConfirmRegistrationInputBuilder toBuilder() =>
      GConfirmRegistrationInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GConfirmRegistrationInput &&
        code == other.code &&
        email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GConfirmRegistrationInput')
          ..add('code', code)
          ..add('email', email))
        .toString();
  }
}

class GConfirmRegistrationInputBuilder
    implements
        Builder<GConfirmRegistrationInput, GConfirmRegistrationInputBuilder> {
  _$GConfirmRegistrationInput? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  GConfirmRegistrationInputBuilder();

  GConfirmRegistrationInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GConfirmRegistrationInput other) {
    _$v = other as _$GConfirmRegistrationInput;
  }

  @override
  void update(void Function(GConfirmRegistrationInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GConfirmRegistrationInput build() => _build();

  _$GConfirmRegistrationInput _build() {
    final _$result =
        _$v ??
        _$GConfirmRegistrationInput._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'GConfirmRegistrationInput',
            'code',
          ),
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'GConfirmRegistrationInput',
            'email',
          ),
        );
    replace(_$result);
    return _$result;
  }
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

class _$GLoginInput extends GLoginInput {
  @override
  final String email;
  @override
  final String password;

  factory _$GLoginInput([void Function(GLoginInputBuilder)? updates]) =>
      (GLoginInputBuilder()..update(updates))._build();

  _$GLoginInput._({required this.email, required this.password}) : super._();
  @override
  GLoginInput rebuild(void Function(GLoginInputBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GLoginInputBuilder toBuilder() => GLoginInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GLoginInput &&
        email == other.email &&
        password == other.password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GLoginInput')
          ..add('email', email)
          ..add('password', password))
        .toString();
  }
}

class GLoginInputBuilder implements Builder<GLoginInput, GLoginInputBuilder> {
  _$GLoginInput? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  GLoginInputBuilder();

  GLoginInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GLoginInput other) {
    _$v = other as _$GLoginInput;
  }

  @override
  void update(void Function(GLoginInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GLoginInput build() => _build();

  _$GLoginInput _build() {
    final _$result =
        _$v ??
        _$GLoginInput._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'GLoginInput',
            'email',
          ),
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'GLoginInput',
            'password',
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

class _$GRefreshTokenInput extends GRefreshTokenInput {
  @override
  final String refreshToken;

  factory _$GRefreshTokenInput([
    void Function(GRefreshTokenInputBuilder)? updates,
  ]) => (GRefreshTokenInputBuilder()..update(updates))._build();

  _$GRefreshTokenInput._({required this.refreshToken}) : super._();
  @override
  GRefreshTokenInput rebuild(
    void Function(GRefreshTokenInputBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GRefreshTokenInputBuilder toBuilder() =>
      GRefreshTokenInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRefreshTokenInput && refreshToken == other.refreshToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GRefreshTokenInput',
    )..add('refreshToken', refreshToken)).toString();
  }
}

class GRefreshTokenInputBuilder
    implements Builder<GRefreshTokenInput, GRefreshTokenInputBuilder> {
  _$GRefreshTokenInput? _$v;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(String? refreshToken) => _$this._refreshToken = refreshToken;

  GRefreshTokenInputBuilder();

  GRefreshTokenInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _refreshToken = $v.refreshToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRefreshTokenInput other) {
    _$v = other as _$GRefreshTokenInput;
  }

  @override
  void update(void Function(GRefreshTokenInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRefreshTokenInput build() => _build();

  _$GRefreshTokenInput _build() {
    final _$result =
        _$v ??
        _$GRefreshTokenInput._(
          refreshToken: BuiltValueNullFieldError.checkNotNull(
            refreshToken,
            r'GRefreshTokenInput',
            'refreshToken',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GRegisterUserInput extends GRegisterUserInput {
  @override
  final String email;
  @override
  final String firstName;
  @override
  final String? lastName;
  @override
  final String password;

  factory _$GRegisterUserInput([
    void Function(GRegisterUserInputBuilder)? updates,
  ]) => (GRegisterUserInputBuilder()..update(updates))._build();

  _$GRegisterUserInput._({
    required this.email,
    required this.firstName,
    this.lastName,
    required this.password,
  }) : super._();
  @override
  GRegisterUserInput rebuild(
    void Function(GRegisterUserInputBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GRegisterUserInputBuilder toBuilder() =>
      GRegisterUserInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GRegisterUserInput &&
        email == other.email &&
        firstName == other.firstName &&
        lastName == other.lastName &&
        password == other.password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GRegisterUserInput')
          ..add('email', email)
          ..add('firstName', firstName)
          ..add('lastName', lastName)
          ..add('password', password))
        .toString();
  }
}

class GRegisterUserInputBuilder
    implements Builder<GRegisterUserInput, GRegisterUserInputBuilder> {
  _$GRegisterUserInput? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(String? firstName) => _$this._firstName = firstName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(String? lastName) => _$this._lastName = lastName;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  GRegisterUserInputBuilder();

  GRegisterUserInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _firstName = $v.firstName;
      _lastName = $v.lastName;
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GRegisterUserInput other) {
    _$v = other as _$GRegisterUserInput;
  }

  @override
  void update(void Function(GRegisterUserInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GRegisterUserInput build() => _build();

  _$GRegisterUserInput _build() {
    final _$result =
        _$v ??
        _$GRegisterUserInput._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'GRegisterUserInput',
            'email',
          ),
          firstName: BuiltValueNullFieldError.checkNotNull(
            firstName,
            r'GRegisterUserInput',
            'firstName',
          ),
          lastName: lastName,
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'GRegisterUserInput',
            'password',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GResendVerificationInput extends GResendVerificationInput {
  @override
  final String email;

  factory _$GResendVerificationInput([
    void Function(GResendVerificationInputBuilder)? updates,
  ]) => (GResendVerificationInputBuilder()..update(updates))._build();

  _$GResendVerificationInput._({required this.email}) : super._();
  @override
  GResendVerificationInput rebuild(
    void Function(GResendVerificationInputBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GResendVerificationInputBuilder toBuilder() =>
      GResendVerificationInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GResendVerificationInput && email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'GResendVerificationInput',
    )..add('email', email)).toString();
  }
}

class GResendVerificationInputBuilder
    implements
        Builder<GResendVerificationInput, GResendVerificationInputBuilder> {
  _$GResendVerificationInput? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  GResendVerificationInputBuilder();

  GResendVerificationInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GResendVerificationInput other) {
    _$v = other as _$GResendVerificationInput;
  }

  @override
  void update(void Function(GResendVerificationInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GResendVerificationInput build() => _build();

  _$GResendVerificationInput _build() {
    final _$result =
        _$v ??
        _$GResendVerificationInput._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'GResendVerificationInput',
            'email',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
