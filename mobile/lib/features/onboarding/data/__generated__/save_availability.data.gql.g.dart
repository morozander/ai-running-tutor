// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_availability.data.gql.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<GSaveAvailabilityData> _$gSaveAvailabilityDataSerializer =
    _$GSaveAvailabilityDataSerializer();
Serializer<GSaveAvailabilityData_saveAvailability>
_$gSaveAvailabilityDataSaveAvailabilitySerializer =
    _$GSaveAvailabilityData_saveAvailabilitySerializer();
Serializer<GSaveAvailabilityData_saveAvailability_profile>
_$gSaveAvailabilityDataSaveAvailabilityProfileSerializer =
    _$GSaveAvailabilityData_saveAvailability_profileSerializer();
Serializer<GSaveAvailabilityData_saveAvailability_profile_availability>
_$gSaveAvailabilityDataSaveAvailabilityProfileAvailabilitySerializer =
    _$GSaveAvailabilityData_saveAvailability_profile_availabilitySerializer();
Serializer<GSaveAvailabilityData_saveAvailability_profile_injuryHistory>
_$gSaveAvailabilityDataSaveAvailabilityProfileInjuryHistorySerializer =
    _$GSaveAvailabilityData_saveAvailability_profile_injuryHistorySerializer();
Serializer<GSaveAvailabilityData_saveAvailability_profile_pastRace>
_$gSaveAvailabilityDataSaveAvailabilityProfilePastRaceSerializer =
    _$GSaveAvailabilityData_saveAvailability_profile_pastRaceSerializer();
Serializer<
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
>
_$gSaveAvailabilityDataSaveAvailabilityProfileLactateThresholdHeartRateSerializer =
    _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateSerializer();
Serializer<GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate>
_$gSaveAvailabilityDataSaveAvailabilityProfileMeasuredMaxHeartRateSerializer =
    _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateSerializer();

class _$GSaveAvailabilityDataSerializer
    implements StructuredSerializer<GSaveAvailabilityData> {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData,
    _$GSaveAvailabilityData,
  ];
  @override
  final String wireName = 'GSaveAvailabilityData';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'saveAvailability',
      serializers.serialize(
        object.saveAvailability,
        specifiedType: const FullType(GSaveAvailabilityData_saveAvailability),
      ),
    ];

    return result;
  }

  @override
  GSaveAvailabilityData deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAvailabilityDataBuilder();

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
        case 'saveAvailability':
          result.saveAvailability.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(
                    GSaveAvailabilityData_saveAvailability,
                  ),
                )!
                as GSaveAvailabilityData_saveAvailability,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAvailabilityData_saveAvailabilitySerializer
    implements StructuredSerializer<GSaveAvailabilityData_saveAvailability> {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability,
    _$GSaveAvailabilityData_saveAvailability,
  ];
  @override
  final String wireName = 'GSaveAvailabilityData_saveAvailability';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability object, {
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
              GSaveAvailabilityData_saveAvailability_profile,
            ),
          ),
        );
    }
    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAvailabilityData_saveAvailabilityBuilder();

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
                    GSaveAvailabilityData_saveAvailability_profile,
                  ),
                )!
                as GSaveAvailabilityData_saveAvailability_profile,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAvailabilityData_saveAvailability_profileSerializer
    implements
        StructuredSerializer<GSaveAvailabilityData_saveAvailability_profile> {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability_profile,
    _$GSaveAvailabilityData_saveAvailability_profile,
  ];
  @override
  final String wireName = 'GSaveAvailabilityData_saveAvailability_profile';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability_profile object, {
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
    value = object.distanceUnit;
    if (value != null) {
      result
        ..add('distanceUnit')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(_i3.GDistanceUnit),
          ),
        );
    }
    value = object.weeklyDistanceMetres;
    if (value != null) {
      result
        ..add('weeklyDistanceMetres')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.weeklyMinutes;
    if (value != null) {
      result
        ..add('weeklyMinutes')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.longestEasyMinutes;
    if (value != null) {
      result
        ..add('longestEasyMinutes')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.availability;
    if (value != null) {
      result
        ..add('availability')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(BuiltList, const [
              const FullType(
                GSaveAvailabilityData_saveAvailability_profile_availability,
              ),
            ]),
          ),
        );
    }
    value = object.injuryHistory;
    if (value != null) {
      result
        ..add('injuryHistory')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(
              GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
            ),
          ),
        );
    }
    value = object.currentPain;
    if (value != null) {
      result
        ..add('currentPain')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(_i3.GCurrentPain),
          ),
        );
    }
    value = object.goalTrack;
    if (value != null) {
      result
        ..add('goalTrack')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(_i3.GGoalTrack),
          ),
        );
    }
    value = object.raceDistance;
    if (value != null) {
      result
        ..add('raceDistance')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(_i3.GRaceDistance),
          ),
        );
    }
    value = object.targetTimeSeconds;
    if (value != null) {
      result
        ..add('targetTimeSeconds')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.goalDate;
    if (value != null) {
      result
        ..add('goalDate')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.pastRace;
    if (value != null) {
      result
        ..add('pastRace')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(
              GSaveAvailabilityData_saveAvailability_profile_pastRace,
            ),
          ),
        );
    }
    value = object.cooperResultMetres;
    if (value != null) {
      result
        ..add('cooperResultMetres')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.longRunDay;
    if (value != null) {
      result
        ..add('longRunDay')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(_i3.GWeekday),
          ),
        );
    }
    value = object.hasCrossTrainingAccess;
    if (value != null) {
      result
        ..add('hasCrossTrainingAccess')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
        );
    }
    value = object.perceivedAerobicComfort;
    if (value != null) {
      result
        ..add('perceivedAerobicComfort')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.hasHeartRateMonitor;
    if (value != null) {
      result
        ..add('hasHeartRateMonitor')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(bool)),
        );
    }
    value = object.lactateThresholdHeartRate;
    if (value != null) {
      result
        ..add('lactateThresholdHeartRate')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(
              GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
            ),
          ),
        );
    }
    value = object.measuredMaxHeartRate;
    if (value != null) {
      result
        ..add('measuredMaxHeartRate')
        ..add(
          serializers.serialize(
            value,
            specifiedType: const FullType(
              GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
            ),
          ),
        );
    }
    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GSaveAvailabilityData_saveAvailability_profileBuilder();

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
        case 'distanceUnit':
          result.distanceUnit = serializers.deserialize(
            value,
            specifiedType: const FullType(_i3.GDistanceUnit),
          ) as _i3.GDistanceUnit?;
          break;
        case 'weeklyDistanceMetres':
          result.weeklyDistanceMetres = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int?;
          break;
        case 'weeklyMinutes':
          result.weeklyMinutes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int?;
          break;
        case 'longestEasyMinutes':
          result.longestEasyMinutes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int?;
          break;
        case 'availability':
          result.availability.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(
                      GSaveAvailabilityData_saveAvailability_profile_availability,
                    ),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
        case 'injuryHistory':
          result.injuryHistory.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(
                    GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
                  ),
                )!
                as GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
          );
          break;
        case 'currentPain':
          result.currentPain = serializers.deserialize(
            value,
            specifiedType: const FullType(_i3.GCurrentPain),
          ) as _i3.GCurrentPain?;
          break;
        case 'goalTrack':
          result.goalTrack = serializers.deserialize(
            value,
            specifiedType: const FullType(_i3.GGoalTrack),
          ) as _i3.GGoalTrack?;
          break;
        case 'raceDistance':
          result.raceDistance = serializers.deserialize(
            value,
            specifiedType: const FullType(_i3.GRaceDistance),
          ) as _i3.GRaceDistance?;
          break;
        case 'targetTimeSeconds':
          result.targetTimeSeconds = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int?;
          break;
        case 'goalDate':
          result.goalDate = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String?;
          break;
        case 'pastRace':
          result.pastRace.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(
                    GSaveAvailabilityData_saveAvailability_profile_pastRace,
                  ),
                )!
                as GSaveAvailabilityData_saveAvailability_profile_pastRace,
          );
          break;
        case 'cooperResultMetres':
          result.cooperResultMetres = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int?;
          break;
        case 'longRunDay':
          result.longRunDay = serializers.deserialize(
            value,
            specifiedType: const FullType(_i3.GWeekday),
          ) as _i3.GWeekday?;
          break;
        case 'hasCrossTrainingAccess':
          result.hasCrossTrainingAccess = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool?;
          break;
        case 'perceivedAerobicComfort':
          result.perceivedAerobicComfort = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int?;
          break;
        case 'hasHeartRateMonitor':
          result.hasHeartRateMonitor = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool?;
          break;
        case 'lactateThresholdHeartRate':
          result.lactateThresholdHeartRate.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(
                    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
                  ),
                )!
                as GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
          );
          break;
        case 'measuredMaxHeartRate':
          result.measuredMaxHeartRate.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(
                    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
                  ),
                )!
                as GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAvailabilityData_saveAvailability_profile_availabilitySerializer
    implements
        StructuredSerializer<
          GSaveAvailabilityData_saveAvailability_profile_availability
        > {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability_profile_availability,
    _$GSaveAvailabilityData_saveAvailability_profile_availability,
  ];
  @override
  final String wireName =
      'GSaveAvailabilityData_saveAvailability_profile_availability';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability_profile_availability object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'day',
      serializers.serialize(
        object.day,
        specifiedType: const FullType(_i3.GWeekday),
      ),
      'minutes',
      serializers.serialize(object.minutes, specifiedType: const FullType(int)),
    ];

    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_availability deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result =
        GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder();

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
        case 'day':
          result.day =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(_i3.GWeekday),
                  )!
                  as _i3.GWeekday;
          break;
        case 'minutes':
          result.minutes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAvailabilityData_saveAvailability_profile_injuryHistorySerializer
    implements
        StructuredSerializer<
          GSaveAvailabilityData_saveAvailability_profile_injuryHistory
        > {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
    _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
  ];
  @override
  final String wireName =
      'GSaveAvailabilityData_saveAvailability_profile_injuryHistory';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'noPastInjuries',
      serializers.serialize(
        object.noPastInjuries,
        specifiedType: const FullType(bool),
      ),
      'injuries',
      serializers.serialize(
        object.injuries,
        specifiedType: const FullType(BuiltList, const [
          const FullType(String),
        ]),
      ),
    ];

    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result =
        GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder();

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
        case 'noPastInjuries':
          result.noPastInjuries =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )!
                  as bool;
          break;
        case 'injuries':
          result.injuries.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(String),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$GSaveAvailabilityData_saveAvailability_profile_pastRaceSerializer
    implements
        StructuredSerializer<
          GSaveAvailabilityData_saveAvailability_profile_pastRace
        > {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability_profile_pastRace,
    _$GSaveAvailabilityData_saveAvailability_profile_pastRace,
  ];
  @override
  final String wireName =
      'GSaveAvailabilityData_saveAvailability_profile_pastRace';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability_profile_pastRace object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'distance',
      serializers.serialize(
        object.distance,
        specifiedType: const FullType(_i3.GRaceDistance),
      ),
      'timeSeconds',
      serializers.serialize(
        object.timeSeconds,
        specifiedType: const FullType(int),
      ),
      'date',
      serializers.serialize(object.date, specifiedType: const FullType(String)),
    ];

    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_pastRace deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result =
        GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder();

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
        case 'distance':
          result.distance =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(_i3.GRaceDistance),
                  )!
                  as _i3.GRaceDistance;
          break;
        case 'timeSeconds':
          result.timeSeconds =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'date':
          result.date =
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

class _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateSerializer
    implements
        StructuredSerializer<
          GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
        > {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
    _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
  ];
  @override
  final String wireName =
      'GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
    object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'bpm',
      serializers.serialize(object.bpm, specifiedType: const FullType(int)),
      'measuredOn',
      serializers.serialize(
        object.measuredOn,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
  deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result =
        GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder();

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
        case 'bpm':
          result.bpm =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'measuredOn':
          result.measuredOn =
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

class _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateSerializer
    implements
        StructuredSerializer<
          GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
        > {
  @override
  final Iterable<Type> types = const [
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
    _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
  ];
  @override
  final String wireName =
      'GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
    object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      '__typename',
      serializers.serialize(
        object.G__typename,
        specifiedType: const FullType(String),
      ),
      'bpm',
      serializers.serialize(object.bpm, specifiedType: const FullType(int)),
      'measuredOn',
      serializers.serialize(
        object.measuredOn,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
  deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result =
        GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder();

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
        case 'bpm':
          result.bpm =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'measuredOn':
          result.measuredOn =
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

class _$GSaveAvailabilityData extends GSaveAvailabilityData {
  @override
  final String G__typename;
  @override
  final GSaveAvailabilityData_saveAvailability saveAvailability;

  factory _$GSaveAvailabilityData([
    void Function(GSaveAvailabilityDataBuilder)? updates,
  ]) => (GSaveAvailabilityDataBuilder()..update(updates))._build();

  _$GSaveAvailabilityData._({
    required this.G__typename,
    required this.saveAvailability,
  }) : super._();
  @override
  GSaveAvailabilityData rebuild(
    void Function(GSaveAvailabilityDataBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityDataBuilder toBuilder() =>
      GSaveAvailabilityDataBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAvailabilityData &&
        G__typename == other.G__typename &&
        saveAvailability == other.saveAvailability;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, saveAvailability.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GSaveAvailabilityData')
          ..add('G__typename', G__typename)
          ..add('saveAvailability', saveAvailability))
        .toString();
  }
}

class GSaveAvailabilityDataBuilder
    implements Builder<GSaveAvailabilityData, GSaveAvailabilityDataBuilder> {
  _$GSaveAvailabilityData? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  GSaveAvailabilityData_saveAvailabilityBuilder? _saveAvailability;
  GSaveAvailabilityData_saveAvailabilityBuilder get saveAvailability =>
      _$this._saveAvailability ??=
          GSaveAvailabilityData_saveAvailabilityBuilder();
  set saveAvailability(
    GSaveAvailabilityData_saveAvailabilityBuilder? saveAvailability,
  ) => _$this._saveAvailability = saveAvailability;

  GSaveAvailabilityDataBuilder() {
    GSaveAvailabilityData._initializeBuilder(this);
  }

  GSaveAvailabilityDataBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _saveAvailability = $v.saveAvailability.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveAvailabilityData other) {
    _$v = other as _$GSaveAvailabilityData;
  }

  @override
  void update(void Function(GSaveAvailabilityDataBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData build() => _build();

  _$GSaveAvailabilityData _build() {
    _$GSaveAvailabilityData _$result;
    try {
      _$result =
          _$v ??
          _$GSaveAvailabilityData._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSaveAvailabilityData',
              'G__typename',
            ),
            saveAvailability: saveAvailability.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'saveAvailability';
        saveAvailability.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveAvailabilityData',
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

class _$GSaveAvailabilityData_saveAvailability
    extends GSaveAvailabilityData_saveAvailability {
  @override
  final String G__typename;
  @override
  final _i3.GOnboardingState state;
  @override
  final BuiltList<_i3.GMissingFact> missingFacts;
  @override
  final GSaveAvailabilityData_saveAvailability_profile? profile;

  factory _$GSaveAvailabilityData_saveAvailability([
    void Function(GSaveAvailabilityData_saveAvailabilityBuilder)? updates,
  ]) => (GSaveAvailabilityData_saveAvailabilityBuilder()..update(updates))
      ._build();

  _$GSaveAvailabilityData_saveAvailability._({
    required this.G__typename,
    required this.state,
    required this.missingFacts,
    this.profile,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability rebuild(
    void Function(GSaveAvailabilityData_saveAvailabilityBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailabilityBuilder toBuilder() =>
      GSaveAvailabilityData_saveAvailabilityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAvailabilityData_saveAvailability &&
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
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability',
          )
          ..add('G__typename', G__typename)
          ..add('state', state)
          ..add('missingFacts', missingFacts)
          ..add('profile', profile))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailabilityBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability,
          GSaveAvailabilityData_saveAvailabilityBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability? _$v;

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

  GSaveAvailabilityData_saveAvailability_profileBuilder? _profile;
  GSaveAvailabilityData_saveAvailability_profileBuilder get profile =>
      _$this._profile ??=
          GSaveAvailabilityData_saveAvailability_profileBuilder();
  set profile(GSaveAvailabilityData_saveAvailability_profileBuilder? profile) =>
      _$this._profile = profile;

  GSaveAvailabilityData_saveAvailabilityBuilder() {
    GSaveAvailabilityData_saveAvailability._initializeBuilder(this);
  }

  GSaveAvailabilityData_saveAvailabilityBuilder get _$this {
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
  void replace(GSaveAvailabilityData_saveAvailability other) {
    _$v = other as _$GSaveAvailabilityData_saveAvailability;
  }

  @override
  void update(
    void Function(GSaveAvailabilityData_saveAvailabilityBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability build() => _build();

  _$GSaveAvailabilityData_saveAvailability _build() {
    _$GSaveAvailabilityData_saveAvailability _$result;
    try {
      _$result =
          _$v ??
          _$GSaveAvailabilityData_saveAvailability._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSaveAvailabilityData_saveAvailability',
              'G__typename',
            ),
            state: BuiltValueNullFieldError.checkNotNull(
              state,
              r'GSaveAvailabilityData_saveAvailability',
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
          r'GSaveAvailabilityData_saveAvailability',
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

class _$GSaveAvailabilityData_saveAvailability_profile
    extends GSaveAvailabilityData_saveAvailability_profile {
  @override
  final String G__typename;
  @override
  final String id;
  @override
  final String? dateOfBirth;
  @override
  final _i3.GDistanceUnit? distanceUnit;
  @override
  final int? weeklyDistanceMetres;
  @override
  final int? weeklyMinutes;
  @override
  final int? longestEasyMinutes;
  @override
  final BuiltList<GSaveAvailabilityData_saveAvailability_profile_availability>?
  availability;
  @override
  final GSaveAvailabilityData_saveAvailability_profile_injuryHistory?
  injuryHistory;
  @override
  final _i3.GCurrentPain? currentPain;
  @override
  final _i3.GGoalTrack? goalTrack;
  @override
  final _i3.GRaceDistance? raceDistance;
  @override
  final int? targetTimeSeconds;
  @override
  final String? goalDate;
  @override
  final GSaveAvailabilityData_saveAvailability_profile_pastRace? pastRace;
  @override
  final int? cooperResultMetres;
  @override
  final _i3.GWeekday? longRunDay;
  @override
  final bool? hasCrossTrainingAccess;
  @override
  final int? perceivedAerobicComfort;
  @override
  final bool? hasHeartRateMonitor;
  @override
  final GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate?
  lactateThresholdHeartRate;
  @override
  final GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate?
  measuredMaxHeartRate;

  factory _$GSaveAvailabilityData_saveAvailability_profile([
    void Function(GSaveAvailabilityData_saveAvailability_profileBuilder)?
    updates,
  ]) =>
      (GSaveAvailabilityData_saveAvailability_profileBuilder()..update(updates))
          ._build();

  _$GSaveAvailabilityData_saveAvailability_profile._({
    required this.G__typename,
    required this.id,
    this.dateOfBirth,
    this.distanceUnit,
    this.weeklyDistanceMetres,
    this.weeklyMinutes,
    this.longestEasyMinutes,
    this.availability,
    this.injuryHistory,
    this.currentPain,
    this.goalTrack,
    this.raceDistance,
    this.targetTimeSeconds,
    this.goalDate,
    this.pastRace,
    this.cooperResultMetres,
    this.longRunDay,
    this.hasCrossTrainingAccess,
    this.perceivedAerobicComfort,
    this.hasHeartRateMonitor,
    this.lactateThresholdHeartRate,
    this.measuredMaxHeartRate,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability_profile rebuild(
    void Function(GSaveAvailabilityData_saveAvailability_profileBuilder)
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailability_profileBuilder toBuilder() =>
      GSaveAvailabilityData_saveAvailability_profileBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAvailabilityData_saveAvailability_profile &&
        G__typename == other.G__typename &&
        id == other.id &&
        dateOfBirth == other.dateOfBirth &&
        distanceUnit == other.distanceUnit &&
        weeklyDistanceMetres == other.weeklyDistanceMetres &&
        weeklyMinutes == other.weeklyMinutes &&
        longestEasyMinutes == other.longestEasyMinutes &&
        availability == other.availability &&
        injuryHistory == other.injuryHistory &&
        currentPain == other.currentPain &&
        goalTrack == other.goalTrack &&
        raceDistance == other.raceDistance &&
        targetTimeSeconds == other.targetTimeSeconds &&
        goalDate == other.goalDate &&
        pastRace == other.pastRace &&
        cooperResultMetres == other.cooperResultMetres &&
        longRunDay == other.longRunDay &&
        hasCrossTrainingAccess == other.hasCrossTrainingAccess &&
        perceivedAerobicComfort == other.perceivedAerobicComfort &&
        hasHeartRateMonitor == other.hasHeartRateMonitor &&
        lactateThresholdHeartRate == other.lactateThresholdHeartRate &&
        measuredMaxHeartRate == other.measuredMaxHeartRate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, dateOfBirth.hashCode);
    _$hash = $jc(_$hash, distanceUnit.hashCode);
    _$hash = $jc(_$hash, weeklyDistanceMetres.hashCode);
    _$hash = $jc(_$hash, weeklyMinutes.hashCode);
    _$hash = $jc(_$hash, longestEasyMinutes.hashCode);
    _$hash = $jc(_$hash, availability.hashCode);
    _$hash = $jc(_$hash, injuryHistory.hashCode);
    _$hash = $jc(_$hash, currentPain.hashCode);
    _$hash = $jc(_$hash, goalTrack.hashCode);
    _$hash = $jc(_$hash, raceDistance.hashCode);
    _$hash = $jc(_$hash, targetTimeSeconds.hashCode);
    _$hash = $jc(_$hash, goalDate.hashCode);
    _$hash = $jc(_$hash, pastRace.hashCode);
    _$hash = $jc(_$hash, cooperResultMetres.hashCode);
    _$hash = $jc(_$hash, longRunDay.hashCode);
    _$hash = $jc(_$hash, hasCrossTrainingAccess.hashCode);
    _$hash = $jc(_$hash, perceivedAerobicComfort.hashCode);
    _$hash = $jc(_$hash, hasHeartRateMonitor.hashCode);
    _$hash = $jc(_$hash, lactateThresholdHeartRate.hashCode);
    _$hash = $jc(_$hash, measuredMaxHeartRate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability_profile',
          )
          ..add('G__typename', G__typename)
          ..add('id', id)
          ..add('dateOfBirth', dateOfBirth)
          ..add('distanceUnit', distanceUnit)
          ..add('weeklyDistanceMetres', weeklyDistanceMetres)
          ..add('weeklyMinutes', weeklyMinutes)
          ..add('longestEasyMinutes', longestEasyMinutes)
          ..add('availability', availability)
          ..add('injuryHistory', injuryHistory)
          ..add('currentPain', currentPain)
          ..add('goalTrack', goalTrack)
          ..add('raceDistance', raceDistance)
          ..add('targetTimeSeconds', targetTimeSeconds)
          ..add('goalDate', goalDate)
          ..add('pastRace', pastRace)
          ..add('cooperResultMetres', cooperResultMetres)
          ..add('longRunDay', longRunDay)
          ..add('hasCrossTrainingAccess', hasCrossTrainingAccess)
          ..add('perceivedAerobicComfort', perceivedAerobicComfort)
          ..add('hasHeartRateMonitor', hasHeartRateMonitor)
          ..add('lactateThresholdHeartRate', lactateThresholdHeartRate)
          ..add('measuredMaxHeartRate', measuredMaxHeartRate))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailability_profileBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability_profile,
          GSaveAvailabilityData_saveAvailability_profileBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability_profile? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _dateOfBirth;
  String? get dateOfBirth => _$this._dateOfBirth;
  set dateOfBirth(String? dateOfBirth) => _$this._dateOfBirth = dateOfBirth;

  _i3.GDistanceUnit? _distanceUnit;
  _i3.GDistanceUnit? get distanceUnit => _$this._distanceUnit;
  set distanceUnit(_i3.GDistanceUnit? distanceUnit) =>
      _$this._distanceUnit = distanceUnit;

  int? _weeklyDistanceMetres;
  int? get weeklyDistanceMetres => _$this._weeklyDistanceMetres;
  set weeklyDistanceMetres(int? weeklyDistanceMetres) =>
      _$this._weeklyDistanceMetres = weeklyDistanceMetres;

  int? _weeklyMinutes;
  int? get weeklyMinutes => _$this._weeklyMinutes;
  set weeklyMinutes(int? weeklyMinutes) =>
      _$this._weeklyMinutes = weeklyMinutes;

  int? _longestEasyMinutes;
  int? get longestEasyMinutes => _$this._longestEasyMinutes;
  set longestEasyMinutes(int? longestEasyMinutes) =>
      _$this._longestEasyMinutes = longestEasyMinutes;

  ListBuilder<GSaveAvailabilityData_saveAvailability_profile_availability>?
  _availability;
  ListBuilder<GSaveAvailabilityData_saveAvailability_profile_availability>
  get availability => _$this._availability ??=
      ListBuilder<
        GSaveAvailabilityData_saveAvailability_profile_availability
      >();
  set availability(
    ListBuilder<GSaveAvailabilityData_saveAvailability_profile_availability>?
    availability,
  ) => _$this._availability = availability;

  GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder?
  _injuryHistory;
  GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder
  get injuryHistory => _$this._injuryHistory ??=
      GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder();
  set injuryHistory(
    GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder?
    injuryHistory,
  ) => _$this._injuryHistory = injuryHistory;

  _i3.GCurrentPain? _currentPain;
  _i3.GCurrentPain? get currentPain => _$this._currentPain;
  set currentPain(_i3.GCurrentPain? currentPain) =>
      _$this._currentPain = currentPain;

  _i3.GGoalTrack? _goalTrack;
  _i3.GGoalTrack? get goalTrack => _$this._goalTrack;
  set goalTrack(_i3.GGoalTrack? goalTrack) => _$this._goalTrack = goalTrack;

  _i3.GRaceDistance? _raceDistance;
  _i3.GRaceDistance? get raceDistance => _$this._raceDistance;
  set raceDistance(_i3.GRaceDistance? raceDistance) =>
      _$this._raceDistance = raceDistance;

  int? _targetTimeSeconds;
  int? get targetTimeSeconds => _$this._targetTimeSeconds;
  set targetTimeSeconds(int? targetTimeSeconds) =>
      _$this._targetTimeSeconds = targetTimeSeconds;

  String? _goalDate;
  String? get goalDate => _$this._goalDate;
  set goalDate(String? goalDate) => _$this._goalDate = goalDate;

  GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder? _pastRace;
  GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder get pastRace =>
      _$this._pastRace ??=
          GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder();
  set pastRace(
    GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder? pastRace,
  ) => _$this._pastRace = pastRace;

  int? _cooperResultMetres;
  int? get cooperResultMetres => _$this._cooperResultMetres;
  set cooperResultMetres(int? cooperResultMetres) =>
      _$this._cooperResultMetres = cooperResultMetres;

  _i3.GWeekday? _longRunDay;
  _i3.GWeekday? get longRunDay => _$this._longRunDay;
  set longRunDay(_i3.GWeekday? longRunDay) => _$this._longRunDay = longRunDay;

  bool? _hasCrossTrainingAccess;
  bool? get hasCrossTrainingAccess => _$this._hasCrossTrainingAccess;
  set hasCrossTrainingAccess(bool? hasCrossTrainingAccess) =>
      _$this._hasCrossTrainingAccess = hasCrossTrainingAccess;

  int? _perceivedAerobicComfort;
  int? get perceivedAerobicComfort => _$this._perceivedAerobicComfort;
  set perceivedAerobicComfort(int? perceivedAerobicComfort) =>
      _$this._perceivedAerobicComfort = perceivedAerobicComfort;

  bool? _hasHeartRateMonitor;
  bool? get hasHeartRateMonitor => _$this._hasHeartRateMonitor;
  set hasHeartRateMonitor(bool? hasHeartRateMonitor) =>
      _$this._hasHeartRateMonitor = hasHeartRateMonitor;

  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder?
  _lactateThresholdHeartRate;
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
  get lactateThresholdHeartRate => _$this._lactateThresholdHeartRate ??=
      GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder();
  set lactateThresholdHeartRate(
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder?
    lactateThresholdHeartRate,
  ) => _$this._lactateThresholdHeartRate = lactateThresholdHeartRate;

  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder?
  _measuredMaxHeartRate;
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
  get measuredMaxHeartRate => _$this._measuredMaxHeartRate ??=
      GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder();
  set measuredMaxHeartRate(
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder?
    measuredMaxHeartRate,
  ) => _$this._measuredMaxHeartRate = measuredMaxHeartRate;

  GSaveAvailabilityData_saveAvailability_profileBuilder() {
    GSaveAvailabilityData_saveAvailability_profile._initializeBuilder(this);
  }

  GSaveAvailabilityData_saveAvailability_profileBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _id = $v.id;
      _dateOfBirth = $v.dateOfBirth;
      _distanceUnit = $v.distanceUnit;
      _weeklyDistanceMetres = $v.weeklyDistanceMetres;
      _weeklyMinutes = $v.weeklyMinutes;
      _longestEasyMinutes = $v.longestEasyMinutes;
      _availability = $v.availability?.toBuilder();
      _injuryHistory = $v.injuryHistory?.toBuilder();
      _currentPain = $v.currentPain;
      _goalTrack = $v.goalTrack;
      _raceDistance = $v.raceDistance;
      _targetTimeSeconds = $v.targetTimeSeconds;
      _goalDate = $v.goalDate;
      _pastRace = $v.pastRace?.toBuilder();
      _cooperResultMetres = $v.cooperResultMetres;
      _longRunDay = $v.longRunDay;
      _hasCrossTrainingAccess = $v.hasCrossTrainingAccess;
      _perceivedAerobicComfort = $v.perceivedAerobicComfort;
      _hasHeartRateMonitor = $v.hasHeartRateMonitor;
      _lactateThresholdHeartRate = $v.lactateThresholdHeartRate?.toBuilder();
      _measuredMaxHeartRate = $v.measuredMaxHeartRate?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveAvailabilityData_saveAvailability_profile other) {
    _$v = other as _$GSaveAvailabilityData_saveAvailability_profile;
  }

  @override
  void update(
    void Function(GSaveAvailabilityData_saveAvailability_profileBuilder)?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile build() => _build();

  _$GSaveAvailabilityData_saveAvailability_profile _build() {
    _$GSaveAvailabilityData_saveAvailability_profile _$result;
    try {
      _$result =
          _$v ??
          _$GSaveAvailabilityData_saveAvailability_profile._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSaveAvailabilityData_saveAvailability_profile',
              'G__typename',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'GSaveAvailabilityData_saveAvailability_profile',
              'id',
            ),
            dateOfBirth: dateOfBirth,
            distanceUnit: distanceUnit,
            weeklyDistanceMetres: weeklyDistanceMetres,
            weeklyMinutes: weeklyMinutes,
            longestEasyMinutes: longestEasyMinutes,
            availability: _availability?.build(),
            injuryHistory: _injuryHistory?.build(),
            currentPain: currentPain,
            goalTrack: goalTrack,
            raceDistance: raceDistance,
            targetTimeSeconds: targetTimeSeconds,
            goalDate: goalDate,
            pastRace: _pastRace?.build(),
            cooperResultMetres: cooperResultMetres,
            longRunDay: longRunDay,
            hasCrossTrainingAccess: hasCrossTrainingAccess,
            perceivedAerobicComfort: perceivedAerobicComfort,
            hasHeartRateMonitor: hasHeartRateMonitor,
            lactateThresholdHeartRate: _lactateThresholdHeartRate?.build(),
            measuredMaxHeartRate: _measuredMaxHeartRate?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'availability';
        _availability?.build();
        _$failedField = 'injuryHistory';
        _injuryHistory?.build();

        _$failedField = 'pastRace';
        _pastRace?.build();

        _$failedField = 'lactateThresholdHeartRate';
        _lactateThresholdHeartRate?.build();
        _$failedField = 'measuredMaxHeartRate';
        _measuredMaxHeartRate?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveAvailabilityData_saveAvailability_profile',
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

class _$GSaveAvailabilityData_saveAvailability_profile_availability
    extends GSaveAvailabilityData_saveAvailability_profile_availability {
  @override
  final String G__typename;
  @override
  final _i3.GWeekday day;
  @override
  final int minutes;

  factory _$GSaveAvailabilityData_saveAvailability_profile_availability([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder,
    )?
    updates,
  ]) =>
      (GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder()
            ..update(updates))
          ._build();

  _$GSaveAvailabilityData_saveAvailability_profile_availability._({
    required this.G__typename,
    required this.day,
    required this.minutes,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability_profile_availability rebuild(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder
  toBuilder() =>
      GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GSaveAvailabilityData_saveAvailability_profile_availability &&
        G__typename == other.G__typename &&
        day == other.day &&
        minutes == other.minutes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, day.hashCode);
    _$hash = $jc(_$hash, minutes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability_profile_availability',
          )
          ..add('G__typename', G__typename)
          ..add('day', day)
          ..add('minutes', minutes))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability_profile_availability,
          GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability_profile_availability? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  _i3.GWeekday? _day;
  _i3.GWeekday? get day => _$this._day;
  set day(_i3.GWeekday? day) => _$this._day = day;

  int? _minutes;
  int? get minutes => _$this._minutes;
  set minutes(int? minutes) => _$this._minutes = minutes;

  GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder() {
    GSaveAvailabilityData_saveAvailability_profile_availability._initializeBuilder(
      this,
    );
  }

  GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _day = $v.day;
      _minutes = $v.minutes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    GSaveAvailabilityData_saveAvailability_profile_availability other,
  ) {
    _$v =
        other as _$GSaveAvailabilityData_saveAvailability_profile_availability;
  }

  @override
  void update(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_availabilityBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_availability build() =>
      _build();

  _$GSaveAvailabilityData_saveAvailability_profile_availability _build() {
    final _$result =
        _$v ??
        _$GSaveAvailabilityData_saveAvailability_profile_availability._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GSaveAvailabilityData_saveAvailability_profile_availability',
            'G__typename',
          ),
          day: BuiltValueNullFieldError.checkNotNull(
            day,
            r'GSaveAvailabilityData_saveAvailability_profile_availability',
            'day',
          ),
          minutes: BuiltValueNullFieldError.checkNotNull(
            minutes,
            r'GSaveAvailabilityData_saveAvailability_profile_availability',
            'minutes',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory
    extends GSaveAvailabilityData_saveAvailability_profile_injuryHistory {
  @override
  final String G__typename;
  @override
  final bool noPastInjuries;
  @override
  final BuiltList<String> injuries;

  factory _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder,
    )?
    updates,
  ]) =>
      (GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder()
            ..update(updates))
          ._build();

  _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory._({
    required this.G__typename,
    required this.noPastInjuries,
    required this.injuries,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory rebuild(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder
  toBuilder() =>
      GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GSaveAvailabilityData_saveAvailability_profile_injuryHistory &&
        G__typename == other.G__typename &&
        noPastInjuries == other.noPastInjuries &&
        injuries == other.injuries;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, noPastInjuries.hashCode);
    _$hash = $jc(_$hash, injuries.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability_profile_injuryHistory',
          )
          ..add('G__typename', G__typename)
          ..add('noPastInjuries', noPastInjuries)
          ..add('injuries', injuries))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability_profile_injuryHistory,
          GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  bool? _noPastInjuries;
  bool? get noPastInjuries => _$this._noPastInjuries;
  set noPastInjuries(bool? noPastInjuries) =>
      _$this._noPastInjuries = noPastInjuries;

  ListBuilder<String>? _injuries;
  ListBuilder<String> get injuries =>
      _$this._injuries ??= ListBuilder<String>();
  set injuries(ListBuilder<String>? injuries) => _$this._injuries = injuries;

  GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder() {
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory._initializeBuilder(
      this,
    );
  }

  GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _noPastInjuries = $v.noPastInjuries;
      _injuries = $v.injuries.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    GSaveAvailabilityData_saveAvailability_profile_injuryHistory other,
  ) {
    _$v =
        other as _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory;
  }

  @override
  void update(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_injuryHistoryBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_injuryHistory build() =>
      _build();

  _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory _build() {
    _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory _$result;
    try {
      _$result =
          _$v ??
          _$GSaveAvailabilityData_saveAvailability_profile_injuryHistory._(
            G__typename: BuiltValueNullFieldError.checkNotNull(
              G__typename,
              r'GSaveAvailabilityData_saveAvailability_profile_injuryHistory',
              'G__typename',
            ),
            noPastInjuries: BuiltValueNullFieldError.checkNotNull(
              noPastInjuries,
              r'GSaveAvailabilityData_saveAvailability_profile_injuryHistory',
              'noPastInjuries',
            ),
            injuries: injuries.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'injuries';
        injuries.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GSaveAvailabilityData_saveAvailability_profile_injuryHistory',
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

class _$GSaveAvailabilityData_saveAvailability_profile_pastRace
    extends GSaveAvailabilityData_saveAvailability_profile_pastRace {
  @override
  final String G__typename;
  @override
  final _i3.GRaceDistance distance;
  @override
  final int timeSeconds;
  @override
  final String date;

  factory _$GSaveAvailabilityData_saveAvailability_profile_pastRace([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder,
    )?
    updates,
  ]) =>
      (GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder()
            ..update(updates))
          ._build();

  _$GSaveAvailabilityData_saveAvailability_profile_pastRace._({
    required this.G__typename,
    required this.distance,
    required this.timeSeconds,
    required this.date,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability_profile_pastRace rebuild(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder toBuilder() =>
      GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GSaveAvailabilityData_saveAvailability_profile_pastRace &&
        G__typename == other.G__typename &&
        distance == other.distance &&
        timeSeconds == other.timeSeconds &&
        date == other.date;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, distance.hashCode);
    _$hash = $jc(_$hash, timeSeconds.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability_profile_pastRace',
          )
          ..add('G__typename', G__typename)
          ..add('distance', distance)
          ..add('timeSeconds', timeSeconds)
          ..add('date', date))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability_profile_pastRace,
          GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability_profile_pastRace? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  _i3.GRaceDistance? _distance;
  _i3.GRaceDistance? get distance => _$this._distance;
  set distance(_i3.GRaceDistance? distance) => _$this._distance = distance;

  int? _timeSeconds;
  int? get timeSeconds => _$this._timeSeconds;
  set timeSeconds(int? timeSeconds) => _$this._timeSeconds = timeSeconds;

  String? _date;
  String? get date => _$this._date;
  set date(String? date) => _$this._date = date;

  GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder() {
    GSaveAvailabilityData_saveAvailability_profile_pastRace._initializeBuilder(
      this,
    );
  }

  GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _distance = $v.distance;
      _timeSeconds = $v.timeSeconds;
      _date = $v.date;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GSaveAvailabilityData_saveAvailability_profile_pastRace other) {
    _$v = other as _$GSaveAvailabilityData_saveAvailability_profile_pastRace;
  }

  @override
  void update(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_pastRaceBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_pastRace build() => _build();

  _$GSaveAvailabilityData_saveAvailability_profile_pastRace _build() {
    final _$result =
        _$v ??
        _$GSaveAvailabilityData_saveAvailability_profile_pastRace._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GSaveAvailabilityData_saveAvailability_profile_pastRace',
            'G__typename',
          ),
          distance: BuiltValueNullFieldError.checkNotNull(
            distance,
            r'GSaveAvailabilityData_saveAvailability_profile_pastRace',
            'distance',
          ),
          timeSeconds: BuiltValueNullFieldError.checkNotNull(
            timeSeconds,
            r'GSaveAvailabilityData_saveAvailability_profile_pastRace',
            'timeSeconds',
          ),
          date: BuiltValueNullFieldError.checkNotNull(
            date,
            r'GSaveAvailabilityData_saveAvailability_profile_pastRace',
            'date',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

class _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
    extends
        GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate {
  @override
  final String G__typename;
  @override
  final int bpm;
  @override
  final String measuredOn;

  factory _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder,
    )?
    updates,
  ]) =>
      (GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder()
            ..update(updates))
          ._build();

  _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate._({
    required this.G__typename,
    required this.bpm,
    required this.measuredOn,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
  rebuild(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
  toBuilder() =>
      GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate &&
        G__typename == other.G__typename &&
        bpm == other.bpm &&
        measuredOn == other.measuredOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, bpm.hashCode);
    _$hash = $jc(_$hash, measuredOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate',
          )
          ..add('G__typename', G__typename)
          ..add('bpm', bpm)
          ..add('measuredOn', measuredOn))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate,
          GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate?
  _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _bpm;
  int? get bpm => _$this._bpm;
  set bpm(int? bpm) => _$this._bpm = bpm;

  String? _measuredOn;
  String? get measuredOn => _$this._measuredOn;
  set measuredOn(String? measuredOn) => _$this._measuredOn = measuredOn;

  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder() {
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate._initializeBuilder(
      this,
    );
  }

  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _bpm = $v.bpm;
      _measuredOn = $v.measuredOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
    other,
  ) {
    _$v =
        other
            as _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate;
  }

  @override
  void update(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRateBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
  build() => _build();

  _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
  _build() {
    final _$result =
        _$v ??
        _$GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate
            ._(
              G__typename: BuiltValueNullFieldError.checkNotNull(
                G__typename,
                r'GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate',
                'G__typename',
              ),
              bpm: BuiltValueNullFieldError.checkNotNull(
                bpm,
                r'GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate',
                'bpm',
              ),
              measuredOn: BuiltValueNullFieldError.checkNotNull(
                measuredOn,
                r'GSaveAvailabilityData_saveAvailability_profile_lactateThresholdHeartRate',
                'measuredOn',
              ),
            );
    replace(_$result);
    return _$result;
  }
}

class _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
    extends
        GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate {
  @override
  final String G__typename;
  @override
  final int bpm;
  @override
  final String measuredOn;

  factory _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate([
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder,
    )?
    updates,
  ]) =>
      (GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder()
            ..update(updates))
          ._build();

  _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate._({
    required this.G__typename,
    required this.bpm,
    required this.measuredOn,
  }) : super._();
  @override
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate rebuild(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
  toBuilder() =>
      GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate &&
        G__typename == other.G__typename &&
        bpm == other.bpm &&
        measuredOn == other.measuredOn;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, G__typename.hashCode);
    _$hash = $jc(_$hash, bpm.hashCode);
    _$hash = $jc(_$hash, measuredOn.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate',
          )
          ..add('G__typename', G__typename)
          ..add('bpm', bpm)
          ..add('measuredOn', measuredOn))
        .toString();
  }
}

class GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
    implements
        Builder<
          GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate,
          GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
        > {
  _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate? _$v;

  String? _G__typename;
  String? get G__typename => _$this._G__typename;
  set G__typename(String? G__typename) => _$this._G__typename = G__typename;

  int? _bpm;
  int? get bpm => _$this._bpm;
  set bpm(int? bpm) => _$this._bpm = bpm;

  String? _measuredOn;
  String? get measuredOn => _$this._measuredOn;
  set measuredOn(String? measuredOn) => _$this._measuredOn = measuredOn;

  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder() {
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate._initializeBuilder(
      this,
    );
  }

  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _G__typename = $v.G__typename;
      _bpm = $v.bpm;
      _measuredOn = $v.measuredOn;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate other,
  ) {
    _$v =
        other
            as _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate;
  }

  @override
  void update(
    void Function(
      GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRateBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate build() =>
      _build();

  _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate
  _build() {
    final _$result =
        _$v ??
        _$GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate._(
          G__typename: BuiltValueNullFieldError.checkNotNull(
            G__typename,
            r'GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate',
            'G__typename',
          ),
          bpm: BuiltValueNullFieldError.checkNotNull(
            bpm,
            r'GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate',
            'bpm',
          ),
          measuredOn: BuiltValueNullFieldError.checkNotNull(
            measuredOn,
            r'GSaveAvailabilityData_saveAvailability_profile_measuredMaxHeartRate',
            'measuredOn',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
