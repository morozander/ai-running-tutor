// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GMeData> _$gMeDataSerializer = _$GMeDataSerializer();
Serializer<GMeData_me> _$gMeDataMeSerializer = _$GMeData_meSerializer();
Serializer<GMeData_me_onboarding> _$gMeDataMeOnboardingSerializer =
    _$GMeData_me_onboardingSerializer();
Serializer<GMeData_me_onboarding_profile>
_$gMeDataMeOnboardingProfileSerializer =
    _$GMeData_me_onboarding_profileSerializer();

class _$GMeDataSerializer implements StructuredSerializer<GMeData> {
  @override
  final Iterable<Type> types = const [GMeData, _$GMeData];
  @override
  final String wireName = 'GMeData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GMeData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'me',
      serializers.serialize(
        object.me,
        specifiedType: const FullType(GMeData_me),
      ),
    ];

    return result;
  }

  @override
  GMeData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GMeDataBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'me':
          result.me.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(GMeData_me),
                )!
                as GMeData_me,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GMeData_meSerializer implements StructuredSerializer<GMeData_me> {
  @override
  final Iterable<Type> types = const [GMeData_me, _$GMeData_me];
  @override
  final String wireName = 'GMeData_me';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GMeData_me object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'email',
      serializers.serialize(
        object.email,
        specifiedType: const FullType(String),
      ),
      'fullName',
      serializers.serialize(
        object.fullName,
        specifiedType: const FullType(String),
      ),
      'onboarding',
      serializers.serialize(
        object.onboarding,
        specifiedType: const FullType(GMeData_me_onboarding),
      ),
    ];

    return result;
  }

  @override
  GMeData_me deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GMeData_meBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'id':
          result.id =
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
        case 'fullName':
          result.fullName =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'onboarding':
          result.onboarding.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(GMeData_me_onboarding),
                )!
                as GMeData_me_onboarding,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GMeData_me_onboardingSerializer
    implements StructuredSerializer<GMeData_me_onboarding> {
  @override
  final Iterable<Type> types = const [
    GMeData_me_onboarding,
    _$GMeData_me_onboarding,
  ];
  @override
  final String wireName = 'GMeData_me_onboarding';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GMeData_me_onboarding object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'state',
      serializers.serialize(
        object.state,
        specifiedType: const FullType(_i3.GOnboardingState),
      ),
      'missingFacts',
      serializers.serialize(
        object.missingFacts,
        specifiedType: const FullType(BuiltList, const [
          const FullType(_i3.GMissingFact),
        ]),
      ),
    ];
    Object? value;
    value = object.profile;
    if (value != null) {
      result
        ..add('profile')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(GMeData_me_onboarding_profile),
          ),
        );
    }
    return result;
  }

  @override
  GMeData_me_onboarding deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GMeData_me_onboardingBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'state':
          result.state =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(_i3.GOnboardingState),
                  )!
                  as _i3.GOnboardingState;
          break;
        case 'missingFacts':
          result.missingFacts.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(_i3.GMissingFact),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
        case 'profile':
          result.profile.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(GMeData_me_onboarding_profile),
                )!
                as GMeData_me_onboarding_profile,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GMeData_me_onboarding_profileSerializer
    implements StructuredSerializer<GMeData_me_onboarding_profile> {
  @override
  final Iterable<Type> types = const [
    GMeData_me_onboarding_profile,
    _$GMeData_me_onboarding_profile,
  ];
  @override
  final String wireName = 'GMeData_me_onboarding_profile';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GMeData_me_onboarding_profile object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
    ];
    Object? value;
    value = object.dateOfBirth;
    if (value != null) {
      result
        ..add('dateOfBirth')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  GMeData_me_onboarding_profile deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GMeData_me_onboarding_profileBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case '__typename':
          result.G__typename =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'id':
          result.id =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'dateOfBirth':
          result.dateOfBirth = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
      }
    }

    return result.build();
  }
}

class _$GMeData extends GMeData {
  @override
  final String G__typename;
  @override
  final GMeData_me me;

  factory _$GMeData([void Function(GMeDataBuilder)? updates]) =>
      (GMeDataBuilder()..update(updates))._build();

  _$GMeData._({required this.G__typename, required this.me}) : super._();
  @override
  GMeData rebuild(void Function(GMeDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMeDataBuilder toBuilder() => GMeDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMeData &&
        G__typename == other.G__typename &&
        me == other.me;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, me.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMeData')
          ..add('G__typename', G__typename)
          ..add('me', me))
        .toString();
  }
}

class GMeDataBuilder implements Builder<GMeData, GMeDataBuilder> {
  _$GMeData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GMeData_meBuilder? _me;
  GMeData_meBuilder get me => _$this._me ??= GMeData_meBuilder();
  set me(GMeData_meBuilder? me) => _$this._me = me;

  GMeDataBuilder() {
    GMeData._initializeBuilder(this);
  }

  GMeDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _me = $v.me.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMeData other) {
    _$v = other as _$GMeData;
  }

  @override
  void update(void Function(GMeDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMeData build() => _build();

  _$GMeData _build() {
    _$GMeData _$result;
    try {
      _$result =
          _$v ??
          _$GMeData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GMeData',
              'G__typename',
            ),
            me: me.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'me';
        me.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GMeData',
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

class _$GMeData_me extends GMeData_me {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String email;
  @override
  final String fullName;
  @override
  final GMeData_me_onboarding onboarding;

  factory _$GMeData_me([void Function(GMeData_meBuilder)? updates]) =>
      (GMeData_meBuilder()..update(updates))._build();

  _$GMeData_me._({
    required this.G__typename,
    required this.id,
    required this.email,
    required this.fullName,
    required this.onboarding,
  }) : super._();
  @override
  GMeData_me rebuild(void Function(GMeData_meBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GMeData_meBuilder toBuilder() => GMeData_meBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMeData_me &&
        G__typename == other.G__typename &&
        id == other.id &&
        email == other.email &&
        fullName == other.fullName &&
        onboarding == other.onboarding;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, fullName.hashCode);
    _$hash = $jc(_$hash, onboarding.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMeData_me')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('email', email)
          ..add('fullName', fullName)
          ..add('onboarding', onboarding))
        .toString();
  }
}

class GMeData_meBuilder implements Builder<GMeData_me, GMeData_meBuilder> {
  _$GMeData_me? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _fullName;
  String? get fullName => _$this._fullName;
  set fullName(String? fullName) => _$this._fullName = fullName;

  GMeData_me_onboardingBuilder? _onboarding;
  GMeData_me_onboardingBuilder get onboarding =>
      _$this._onboarding ??= GMeData_me_onboardingBuilder();
  set onboarding(GMeData_me_onboardingBuilder? onboarding) =>
      _$this._onboarding = onboarding;

  GMeData_meBuilder() {
    GMeData_me._initializeBuilder(this);
  }

  GMeData_meBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _email = $v.email;
      _fullName = $v.fullName;
      _onboarding = $v.onboarding.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMeData_me other) {
    _$v = other as _$GMeData_me;
  }

  @override
  void update(void Function(GMeData_meBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMeData_me build() => _build();

  _$GMeData_me _build() {
    _$GMeData_me _$result;
    try {
      _$result =
          _$v ??
          _$GMeData_me._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GMeData_me',
              'G__typename',
            ),
            id: BuiltValueNullFieldError.checkNotNull(id, r'GMeData_me', 'id'),
            email: BuiltValueNullFieldError.checkNotNull(
              email,
              r'GMeData_me',
              'email',
            ),
            fullName: BuiltValueNullFieldError.checkNotNull(
              fullName,
              r'GMeData_me',
              'fullName',
            ),
            onboarding: onboarding.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'onboarding';
        onboarding.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GMeData_me',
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

class _$GMeData_me_onboarding extends GMeData_me_onboarding {
  @override
  final String G__typename;
  @override
  final _i3.GOnboardingState state;
  @override
  final BuiltList<_i3.GMissingFact> missingFacts;
  @override
  final GMeData_me_onboarding_profile? profile;

  factory _$GMeData_me_onboarding([
    void Function(GMeData_me_onboardingBuilder)? updates,
  ]) => (GMeData_me_onboardingBuilder()..update(updates))._build();

  _$GMeData_me_onboarding._({
    required this.G__typename,
    required this.state,
    required this.missingFacts,
    this.profile,
  }) : super._();
  @override
  GMeData_me_onboarding rebuild(
    void Function(GMeData_me_onboardingBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GMeData_me_onboardingBuilder toBuilder() =>
      GMeData_me_onboardingBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMeData_me_onboarding &&
        G__typename == other.G__typename &&
        state == other.state &&
        missingFacts == other.missingFacts &&
        profile == other.profile;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, missingFacts.hashCode);
    _$hash = $jc(_$hash, profile.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMeData_me_onboarding')
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingFacts', missingFacts)
          ..add('profile', profile))
        .toString();
  }
}

class GMeData_me_onboardingBuilder
    implements Builder<GMeData_me_onboarding, GMeData_me_onboardingBuilder> {
  _$GMeData_me_onboarding? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  _i3.GOnboardingState? _state;
  _i3.GOnboardingState? get state => _$this._state;
  set state(_i3.GOnboardingState? state) => _$this._state = state;

  ListBuilder<_i3.GMissingFact>? _missingFacts;
  ListBuilder<_i3.GMissingFact> get missingFacts =>
      _$this._missingFacts ??= ListBuilder<_i3.GMissingFact>();
  set missingFacts(ListBuilder<_i3.GMissingFact>? missingFacts) =>
      _$this._missingFacts = missingFacts;

  GMeData_me_onboarding_profileBuilder? _profile;
  GMeData_me_onboarding_profileBuilder get profile =>
      _$this._profile ??= GMeData_me_onboarding_profileBuilder();
  set profile(GMeData_me_onboarding_profileBuilder? profile) =>
      _$this._profile = profile;

  GMeData_me_onboardingBuilder() {
    GMeData_me_onboarding._initializeBuilder(this);
  }

  GMeData_me_onboardingBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _state = $v.state;
      _missingFacts = $v.missingFacts.toBuilder();
      _profile = $v.profile?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMeData_me_onboarding other) {
    _$v = other as _$GMeData_me_onboarding;
  }

  @override
  void update(void Function(GMeData_me_onboardingBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMeData_me_onboarding build() => _build();

  _$GMeData_me_onboarding _build() {
    _$GMeData_me_onboarding _$result;
    try {
      _$result =
          _$v ??
          _$GMeData_me_onboarding._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GMeData_me_onboarding',
              'G__typename',
            ),
            state: BuiltValueNullFieldError.checkNotNull(
              state,
              r'GMeData_me_onboarding',
              'state',
            ),
            missingFacts: missingFacts.build(),
            profile: _profile?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'missingFacts';
        missingFacts.build();
        _$failedField = 'profile';
        _profile?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GMeData_me_onboarding',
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

class _$GMeData_me_onboarding_profile extends GMeData_me_onboarding_profile {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? dateOfBirth;

  factory _$GMeData_me_onboarding_profile([
    void Function(GMeData_me_onboarding_profileBuilder)? updates,
  ]) => (GMeData_me_onboarding_profileBuilder()..update(updates))._build();

  _$GMeData_me_onboarding_profile._({
    required this.G__typename,
    required this.id,
    this.dateOfBirth,
  }) : super._();
  @override
  GMeData_me_onboarding_profile rebuild(
    void Function(GMeData_me_onboarding_profileBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GMeData_me_onboarding_profileBuilder toBuilder() =>
      GMeData_me_onboarding_profileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GMeData_me_onboarding_profile &&
        G__typename == other.G__typename &&
        id == other.id &&
        dateOfBirth == other.dateOfBirth;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, dateOfBirth.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GMeData_me_onboarding_profile')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('dateOfBirth', dateOfBirth))
        .toString();
  }
}

class GMeData_me_onboarding_profileBuilder
    implements
        Builder<
          GMeData_me_onboarding_profile,
          GMeData_me_onboarding_profileBuilder
        > {
  _$GMeData_me_onboarding_profile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _dateOfBirth;
  String? get dateOfBirth => _$this._dateOfBirth;
  set dateOfBirth(String? dateOfBirth) => _$this._dateOfBirth = dateOfBirth;

  GMeData_me_onboarding_profileBuilder() {
    GMeData_me_onboarding_profile._initializeBuilder(this);
  }

  GMeData_me_onboarding_profileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _dateOfBirth = $v.dateOfBirth;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GMeData_me_onboarding_profile other) {
    _$v = other as _$GMeData_me_onboarding_profile;
  }

  @override
  void update(void Function(GMeData_me_onboarding_profileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GMeData_me_onboarding_profile build() => _build();

  _$GMeData_me_onboarding_profile _build() {
    final _$result =
        _$v ??
        _$GMeData_me_onboarding_profile._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GMeData_me_onboarding_profile',
            'G__typename',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'GMeData_me_onboarding_profile',
            'id',
          ),
          dateOfBirth: dateOfBirth,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
