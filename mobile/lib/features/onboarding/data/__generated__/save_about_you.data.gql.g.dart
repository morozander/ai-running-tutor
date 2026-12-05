// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_about_you.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveAboutYouData> _$gSaveAboutYouDataSerializer =
    _$GSaveAboutYouDataSerializer();
Serializer<GSaveAboutYouData_saveAboutYou>
_$gSaveAboutYouDataSaveAboutYouSerializer =
    _$GSaveAboutYouData_saveAboutYouSerializer();
Serializer<GSaveAboutYouData_saveAboutYou_profile>
_$gSaveAboutYouDataSaveAboutYouProfileSerializer =
    _$GSaveAboutYouData_saveAboutYou_profileSerializer();

class _$GSaveAboutYouDataSerializer
    implements StructuredSerializer<GSaveAboutYouData> {
  @override
  final Iterable<Type> types = const [GSaveAboutYouData, _$GSaveAboutYouData];
  @override
  final String wireName = 'GSaveAboutYouData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAboutYouData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'saveAboutYou',
      serializers.serialize(
        object.saveAboutYou,
        specifiedType: const FullType(GSaveAboutYouData_saveAboutYou),
      ),
    ];

    return result;
  }

  @override
  GSaveAboutYouData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAboutYouDataBuilder();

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
        case 'saveAboutYou':
          result.saveAboutYou.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(GSaveAboutYouData_saveAboutYou),
                )!
                as GSaveAboutYouData_saveAboutYou,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAboutYouData_saveAboutYouSerializer
    implements StructuredSerializer<GSaveAboutYouData_saveAboutYou> {
  @override
  final Iterable<Type> types = const [
    GSaveAboutYouData_saveAboutYou,
    _$GSaveAboutYouData_saveAboutYou,
  ];
  @override
  final String wireName = 'GSaveAboutYouData_saveAboutYou';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAboutYouData_saveAboutYou object, {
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
            specifiedType: const FullType(
              GSaveAboutYouData_saveAboutYou_profile,
            ),
          ),
        );
    }
    return result;
  }

  @override
  GSaveAboutYouData_saveAboutYou deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAboutYouData_saveAboutYouBuilder();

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
                  specifiedType: const FullType(
                    GSaveAboutYouData_saveAboutYou_profile,
                  ),
                )!
                as GSaveAboutYouData_saveAboutYou_profile,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAboutYouData_saveAboutYou_profileSerializer
    implements StructuredSerializer<GSaveAboutYouData_saveAboutYou_profile> {
  @override
  final Iterable<Type> types = const [
    GSaveAboutYouData_saveAboutYou_profile,
    _$GSaveAboutYouData_saveAboutYou_profile,
  ];
  @override
  final String wireName = 'GSaveAboutYouData_saveAboutYou_profile';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAboutYouData_saveAboutYou_profile object, {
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
  GSaveAboutYouData_saveAboutYou_profile deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAboutYouData_saveAboutYou_profileBuilder();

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

class _$GSaveAboutYouData extends GSaveAboutYouData {
  @override
  final String G__typename;
  @override
  final GSaveAboutYouData_saveAboutYou saveAboutYou;

  factory _$GSaveAboutYouData([
    void Function(GSaveAboutYouDataBuilder)? updates,
  ]) => (GSaveAboutYouDataBuilder()..update(updates))._build();

  _$GSaveAboutYouData._({required this.G__typename, required this.saveAboutYou})
    : super._();
  @override
  GSaveAboutYouData rebuild(void Function(GSaveAboutYouDataBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GSaveAboutYouDataBuilder toBuilder() =>
      GSaveAboutYouDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAboutYouData &&
        G__typename == other.G__typename &&
        saveAboutYou == other.saveAboutYou;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, saveAboutYou.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSaveAboutYouData')
          ..add('G__typename', G__typename)
          ..add('saveAboutYou', saveAboutYou))
        .toString();
  }
}

class GSaveAboutYouDataBuilder
    implements Builder<GSaveAboutYouData, GSaveAboutYouDataBuilder> {
  _$GSaveAboutYouData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GSaveAboutYouData_saveAboutYouBuilder? _saveAboutYou;
  GSaveAboutYouData_saveAboutYouBuilder get saveAboutYou =>
      _$this._saveAboutYou ??= GSaveAboutYouData_saveAboutYouBuilder();
  set saveAboutYou(GSaveAboutYouData_saveAboutYouBuilder? saveAboutYou) =>
      _$this._saveAboutYou = saveAboutYou;

  GSaveAboutYouDataBuilder() {
    GSaveAboutYouData._initializeBuilder(this);
  }

  GSaveAboutYouDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _saveAboutYou = $v.saveAboutYou.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveAboutYouData other) {
    _$v = other as _$GSaveAboutYouData;
  }

  @override
  void update(void Function(GSaveAboutYouDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAboutYouData build() => _build();

  _$GSaveAboutYouData _build() {
    _$GSaveAboutYouData _$result;
    try {
      _$result =
          _$v ??
          _$GSaveAboutYouData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSaveAboutYouData',
              'G__typename',
            ),
            saveAboutYou: saveAboutYou.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'saveAboutYou';
        saveAboutYou.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveAboutYouData',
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

class _$GSaveAboutYouData_saveAboutYou extends GSaveAboutYouData_saveAboutYou {
  @override
  final String G__typename;
  @override
  final _i3.GOnboardingState state;
  @override
  final BuiltList<_i3.GMissingFact> missingFacts;
  @override
  final GSaveAboutYouData_saveAboutYou_profile? profile;

  factory _$GSaveAboutYouData_saveAboutYou([
    void Function(GSaveAboutYouData_saveAboutYouBuilder)? updates,
  ]) => (GSaveAboutYouData_saveAboutYouBuilder()..update(updates))._build();

  _$GSaveAboutYouData_saveAboutYou._({
    required this.G__typename,
    required this.state,
    required this.missingFacts,
    this.profile,
  }) : super._();
  @override
  GSaveAboutYouData_saveAboutYou rebuild(
    void Function(GSaveAboutYouData_saveAboutYouBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAboutYouData_saveAboutYouBuilder toBuilder() =>
      GSaveAboutYouData_saveAboutYouBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAboutYouData_saveAboutYou &&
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
    return (newBuiltValueToStringHelper(r'GSaveAboutYouData_saveAboutYou')
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingFacts', missingFacts)
          ..add('profile', profile))
        .toString();
  }
}

class GSaveAboutYouData_saveAboutYouBuilder
    implements
        Builder<
          GSaveAboutYouData_saveAboutYou,
          GSaveAboutYouData_saveAboutYouBuilder
        > {
  _$GSaveAboutYouData_saveAboutYou? _$v;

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

  GSaveAboutYouData_saveAboutYou_profileBuilder? _profile;
  GSaveAboutYouData_saveAboutYou_profileBuilder get profile =>
      _$this._profile ??= GSaveAboutYouData_saveAboutYou_profileBuilder();
  set profile(GSaveAboutYouData_saveAboutYou_profileBuilder? profile) =>
      _$this._profile = profile;

  GSaveAboutYouData_saveAboutYouBuilder() {
    GSaveAboutYouData_saveAboutYou._initializeBuilder(this);
  }

  GSaveAboutYouData_saveAboutYouBuilder get _$this {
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
  void replace(GSaveAboutYouData_saveAboutYou other) {
    _$v = other as _$GSaveAboutYouData_saveAboutYou;
  }

  @override
  void update(void Function(GSaveAboutYouData_saveAboutYouBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAboutYouData_saveAboutYou build() => _build();

  _$GSaveAboutYouData_saveAboutYou _build() {
    _$GSaveAboutYouData_saveAboutYou _$result;
    try {
      _$result =
          _$v ??
          _$GSaveAboutYouData_saveAboutYou._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSaveAboutYouData_saveAboutYou',
              'G__typename',
            ),
            state: BuiltValueNullFieldError.checkNotNull(
              state,
              r'GSaveAboutYouData_saveAboutYou',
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
          r'GSaveAboutYouData_saveAboutYou',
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

class _$GSaveAboutYouData_saveAboutYou_profile
    extends GSaveAboutYouData_saveAboutYou_profile {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? dateOfBirth;

  factory _$GSaveAboutYouData_saveAboutYou_profile([
    void Function(GSaveAboutYouData_saveAboutYou_profileBuilder)? updates,
  ]) => (GSaveAboutYouData_saveAboutYou_profileBuilder()..update(updates))
      ._build();

  _$GSaveAboutYouData_saveAboutYou_profile._({
    required this.G__typename,
    required this.id,
    this.dateOfBirth,
  }) : super._();
  @override
  GSaveAboutYouData_saveAboutYou_profile rebuild(
    void Function(GSaveAboutYouData_saveAboutYou_profileBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAboutYouData_saveAboutYou_profileBuilder toBuilder() =>
      GSaveAboutYouData_saveAboutYou_profileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAboutYouData_saveAboutYou_profile &&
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
    return (newBuiltValueToStringHelper(
            r'GSaveAboutYouData_saveAboutYou_profile',
          )
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('dateOfBirth', dateOfBirth))
        .toString();
  }
}

class GSaveAboutYouData_saveAboutYou_profileBuilder
    implements
        Builder<
          GSaveAboutYouData_saveAboutYou_profile,
          GSaveAboutYouData_saveAboutYou_profileBuilder
        > {
  _$GSaveAboutYouData_saveAboutYou_profile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _dateOfBirth;
  String? get dateOfBirth => _$this._dateOfBirth;
  set dateOfBirth(String? dateOfBirth) => _$this._dateOfBirth = dateOfBirth;

  GSaveAboutYouData_saveAboutYou_profileBuilder() {
    GSaveAboutYouData_saveAboutYou_profile._initializeBuilder(this);
  }

  GSaveAboutYouData_saveAboutYou_profileBuilder get _$this {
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
  void replace(GSaveAboutYouData_saveAboutYou_profile other) {
    _$v = other as _$GSaveAboutYouData_saveAboutYou_profile;
  }

  @override
  void update(
    void Function(GSaveAboutYouData_saveAboutYou_profileBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAboutYouData_saveAboutYou_profile build() => _build();

  _$GSaveAboutYouData_saveAboutYou_profile _build() {
    final _$result =
        _$v ??
        _$GSaveAboutYouData_saveAboutYou_profile._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GSaveAboutYouData_saveAboutYou_profile',
            'G__typename',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'GSaveAboutYouData_saveAboutYou_profile',
            'id',
          ),
          dateOfBirth: dateOfBirth,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
