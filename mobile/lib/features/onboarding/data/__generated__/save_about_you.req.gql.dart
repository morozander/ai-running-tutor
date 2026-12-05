// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i6;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.ast.gql.dart'
    as _i5;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.data.gql.dart'
    as _i2;
import 'package:running_tutor/features/onboarding/data/__generated__/save_about_you.var.gql.dart'
    as _i3;

part 'save_about_you.req.gql.g.dart';

abstract class GSaveAboutYouReq
    implements
        Built<GSaveAboutYouReq, GSaveAboutYouReqBuilder>,
        _i1.OperationRequest<_i2.GSaveAboutYouData, _i3.GSaveAboutYouVars> {
  GSaveAboutYouReq._();

  factory GSaveAboutYouReq([void Function(GSaveAboutYouReqBuilder b) updates]) =
      _$GSaveAboutYouReq;

  static void _initializeBuilder(GSaveAboutYouReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'SaveAboutYou',
    )
    ..executeOnListen = true;

  @override
  _i3.GSaveAboutYouVars get vars;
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
  _i2.GSaveAboutYouData? Function(
    _i2.GSaveAboutYouData?,
    _i2.GSaveAboutYouData?,
  )?
  get updateResult;
  @override
  _i2.GSaveAboutYouData? get optimisticResponse;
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
  _i2.GSaveAboutYouData? parseData(Map<String, dynamic> json) =>
      _i2.GSaveAboutYouData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GSaveAboutYouData data) => data.toJson();

  @override
  _i1.OperationRequest<_i2.GSaveAboutYouData, _i3.GSaveAboutYouVars>
  transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GSaveAboutYouReq> get serializer =>
      _$gSaveAboutYouReqSerializer;

  Map<String, dynamic> toJson() =>
      (_i6.serializers.serializeWith(GSaveAboutYouReq.serializer, this)
          as Map<String, dynamic>);

  static GSaveAboutYouReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(GSaveAboutYouReq.serializer, json);
}
