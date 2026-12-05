// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_fields.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GOnboardingFieldsData> _$gOnboardingFieldsDataSerializer =
    _$GOnboardingFieldsDataSerializer();
Serializer<GOnboardingFieldsData_profile>
_$gOnboardingFieldsDataProfileSerializer =
    _$GOnboardingFieldsData_profileSerializer();

class _$GOnboardingFieldsDataSerializer
    implements StructuredSerializer<GOnboardingFieldsData> {
  @override
  final Iterable<Type> types = const [
    GOnboardingFieldsData,
    _$GOnboardingFieldsData,
  ];
  @override
  final String wireName = 'GOnboardingFieldsData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GOnboardingFieldsData object, {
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
        specifiedType: const FullType(_i1.GOnboardingState),
      ),
      'missingFacts',
      serializers.serialize(
        object.missingFacts,
        specifiedType: const FullType(BuiltList, const [
          const FullType(_i1.GMissingFact),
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
            specifiedType: const FullType(GOnboardingFieldsData_profile),
          ),
        );
    }
    return result;
  }

  @override
  GOnboardingFieldsData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GOnboardingFieldsDataBuilder();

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
                    specifiedType: const FullType(_i1.GOnboardingState),
                  )!
                  as _i1.GOnboardingState;
          break;
        case 'missingFacts':
          result.missingFacts.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(_i1.GMissingFact),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
        case 'profile':
          result.profile.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(GOnboardingFieldsData_profile),
                )!
                as GOnboardingFieldsData_profile,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GOnboardingFieldsData_profileSerializer
    implements StructuredSerializer<GOnboardingFieldsData_profile> {
  @override
  final Iterable<Type> types = const [
    GOnboardingFieldsData_profile,
    _$GOnboardingFieldsData_profile,
  ];
  @override
  final String wireName = 'GOnboardingFieldsData_profile';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GOnboardingFieldsData_profile object, {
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
  GOnboardingFieldsData_profile deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GOnboardingFieldsData_profileBuilder();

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

class _$GOnboardingFieldsData extends GOnboardingFieldsData {
  @override
  final String G__typename;
  @override
  final _i1.GOnboardingState state;
  @override
  final BuiltList<_i1.GMissingFact> missingFacts;
  @override
  final GOnboardingFieldsData_profile? profile;

  factory _$GOnboardingFieldsData([
    void Function(GOnboardingFieldsDataBuilder)? updates,
  ]) => (GOnboardingFieldsDataBuilder()..update(updates))._build();

  _$GOnboardingFieldsData._({
    required this.G__typename,
    required this.state,
    required this.missingFacts,
    this.profile,
  }) : super._();
  @override
  GOnboardingFieldsData rebuild(
    void Function(GOnboardingFieldsDataBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GOnboardingFieldsDataBuilder toBuilder() =>
      GOnboardingFieldsDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GOnboardingFieldsData &&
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
    return (newBuiltValueToStringHelper(r'GOnboardingFieldsData')
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingFacts', missingFacts)
          ..add('profile', profile))
        .toString();
  }
}

class GOnboardingFieldsDataBuilder
    implements Builder<GOnboardingFieldsData, GOnboardingFieldsDataBuilder> {
  _$GOnboardingFieldsData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  _i1.GOnboardingState? _state;
  _i1.GOnboardingState? get state => _$this._state;
  set state(_i1.GOnboardingState? state) => _$this._state = state;

  ListBuilder<_i1.GMissingFact>? _missingFacts;
  ListBuilder<_i1.GMissingFact> get missingFacts =>
      _$this._missingFacts ??= ListBuilder<_i1.GMissingFact>();
  set missingFacts(ListBuilder<_i1.GMissingFact>? missingFacts) =>
      _$this._missingFacts = missingFacts;

  GOnboardingFieldsData_profileBuilder? _profile;
  GOnboardingFieldsData_profileBuilder get profile =>
      _$this._profile ??= GOnboardingFieldsData_profileBuilder();
  set profile(GOnboardingFieldsData_profileBuilder? profile) =>
      _$this._profile = profile;

  GOnboardingFieldsDataBuilder() {
    GOnboardingFieldsData._initializeBuilder(this);
  }

  GOnboardingFieldsDataBuilder get _$this {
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
  void replace(GOnboardingFieldsData other) {
    _$v = other as _$GOnboardingFieldsData;
  }

  @override
  void update(void Function(GOnboardingFieldsDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GOnboardingFieldsData build() => _build();

  _$GOnboardingFieldsData _build() {
    _$GOnboardingFieldsData _$result;
    try {
      _$result =
          _$v ??
          _$GOnboardingFieldsData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GOnboardingFieldsData',
              'G__typename',
            ),
            state: BuiltValueNullFieldError.checkNotNull(
              state,
              r'GOnboardingFieldsData',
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
          r'GOnboardingFieldsData',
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

class _$GOnboardingFieldsData_profile extends GOnboardingFieldsData_profile {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? dateOfBirth;

  factory _$GOnboardingFieldsData_profile([
    void Function(GOnboardingFieldsData_profileBuilder)? updates,
  ]) => (GOnboardingFieldsData_profileBuilder()..update(updates))._build();

  _$GOnboardingFieldsData_profile._({
    required this.G__typename,
    required this.id,
    this.dateOfBirth,
  }) : super._();
  @override
  GOnboardingFieldsData_profile rebuild(
    void Function(GOnboardingFieldsData_profileBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GOnboardingFieldsData_profileBuilder toBuilder() =>
      GOnboardingFieldsData_profileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GOnboardingFieldsData_profile &&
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
    return (newBuiltValueToStringHelper(r'GOnboardingFieldsData_profile')
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('dateOfBirth', dateOfBirth))
        .toString();
  }
}

class GOnboardingFieldsData_profileBuilder
    implements
        Builder<
          GOnboardingFieldsData_profile,
          GOnboardingFieldsData_profileBuilder
        > {
  _$GOnboardingFieldsData_profile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _dateOfBirth;
  String? get dateOfBirth => _$this._dateOfBirth;
  set dateOfBirth(String? dateOfBirth) => _$this._dateOfBirth = dateOfBirth;

  GOnboardingFieldsData_profileBuilder() {
    GOnboardingFieldsData_profile._initializeBuilder(this);
  }

  GOnboardingFieldsData_profileBuilder get _$this {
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
  void replace(GOnboardingFieldsData_profile other) {
    _$v = other as _$GOnboardingFieldsData_profile;
  }

  @override
  void update(void Function(GOnboardingFieldsData_profileBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GOnboardingFieldsData_profile build() => _build();

  _$GOnboardingFieldsData_profile _build() {
    final _$result =
        _$v ??
        _$GOnboardingFieldsData_profile._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GOnboardingFieldsData_profile',
            'G__typename',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'GOnboardingFieldsData_profile',
            'id',
          ),
          dateOfBirth: dateOfBirth,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
