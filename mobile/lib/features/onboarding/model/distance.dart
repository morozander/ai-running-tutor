import '../../../core/graphql/__generated__/schema.schema.gql.dart';

double _metresPer(GDistanceUnit unit) =>
    unit == GDistanceUnit.MILES ? 1609.344 : 1000;

/// As many as bring a distance stored in whole metres back as it was typed.
int _decimals(GDistanceUnit unit) => unit == GDistanceUnit.MILES ? 2 : 3;

int toMetres(double distance, GDistanceUnit unit) =>
    (distance * _metresPer(unit)).round();

/// [metres] in [unit], without trailing zeros.
String fromMetres(int metres, GDistanceUnit unit) => (metres / _metresPer(unit))
    .toStringAsFixed(_decimals(unit))
    .replaceFirst(RegExp(r'\.?0+$'), '');
