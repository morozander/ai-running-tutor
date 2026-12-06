// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i6;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.ast.gql.dart'
    as _i5;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.data.gql.dart'
    as _i2;
import 'package:running_tutor/features/onboarding/data/__generated__/save_availability.var.gql.dart'
    as _i3;

part 'save_availability.req.gql.g.dart';

abstract class GSaveAvailabilityReq
    implements
        Built<GSaveAvailabilityReq, GSaveAvailabilityReqBuilder>,
        _i1.OperationRequest<
          _i2.GSaveAvailabilityData,
          _i3.GSaveAvailabilityVars
        > {
  GSaveAvailabilityReq._();

  factory GSaveAvailabilityReq([
    void Function(GSaveAvailabilityReqBuilder b) updates,
  ]) = _$GSaveAvailabilityReq;

  static void _initializeBuilder(GSaveAvailabilityReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SaveAvailability',
    )
    ..executeOnListen = true;

  @override
  _i3.GSaveAvailabilityVars get vars;
  @override
  _i4.Operation get operation;
  @override
  _i4.Request get execRequest => _i4.Request(
    operation: operation,
    variables: vars.toJson(),
    context: context ?? const _i4.Context(),
  );

  @override
  String? get requestId;
  @override
  @BuiltValueField(serialize: false)
  _i2.GSaveAvailabilityData? Function(
    _i2.GSaveAvailabilityData?,
    _i2.GSaveAvailabilityData?,
  )?
  get updateResult;
  @override
  _i2.GSaveAvailabilityData? get optimisticResponse;
  @override
  String? get updateCacheHandlerKey;
  @override
  Map<String, dynamic>? get updateCacheHandlerContext;
  @override
  _i1.FetchPolicy? get fetchPolicy;
  @override
  bool get executeOnListen;
  @override
  @BuiltValueField(serialize: false)
  _i4.Context? get context;
  @override
  _i2.GSaveAvailabilityData? parseData(Map<String, dynamic> json) =>
      _i2.GSaveAvailabilityData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSaveAvailabilityData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GSaveAvailabilityData, _i3.GSaveAvailabilityVars>
  transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSaveAvailabilityReq> get serializer =>
      _$gSaveAvailabilityReqSerializer;

  Map<String, dynamic> toJson() =>
      (_i6.serializers.serializeWith(GSaveAvailabilityReq.serializer, this)
          as Map<String, dynamic>);

  static GSaveAvailabilityReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(GSaveAvailabilityReq.serializer, json);
}
