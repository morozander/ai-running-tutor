// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i6;
import 'package:running_tutor/features/onboarding/data/__generated__/save_health.ast.gql.dart'
    as _i5;
import 'package:running_tutor/features/onboarding/data/__generated__/save_health.data.gql.dart'
    as _i2;
import 'package:running_tutor/features/onboarding/data/__generated__/save_health.var.gql.dart'
    as _i3;

part 'save_health.req.gql.g.dart';

abstract class GSaveHealthReq
    implements
        Built<GSaveHealthReq, GSaveHealthReqBuilder>,
        _i1.OperationRequest<_i2.GSaveHealthData, _i3.GSaveHealthVars> {
  GSaveHealthReq._();

  factory GSaveHealthReq([void Function(GSaveHealthReqBuilder b) updates]) =
      _$GSaveHealthReq;

  static void _initializeBuilder(GSaveHealthReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SaveHealth',
    )
    ..executeOnListen = true;

  @override
  _i3.GSaveHealthVars get vars;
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
  _i2.GSaveHealthData? Function(_i2.GSaveHealthData?, _i2.GSaveHealthData?)?
  get updateResult;
  @override
  _i2.GSaveHealthData? get optimisticResponse;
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
  _i2.GSaveHealthData? parseData(Map<String, dynamic> json) =>
      _i2.GSaveHealthData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSaveHealthData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GSaveHealthData, _i3.GSaveHealthVars>
  transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSaveHealthReq> get serializer =>
      _$gSaveHealthReqSerializer;

  Map<String, dynamic> toJson() =>
      (_i6.serializers.serializeWith(GSaveHealthReq.serializer, this)
          as Map<String, dynamic>);

  static GSaveHealthReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(GSaveHealthReq.serializer, json);
}
