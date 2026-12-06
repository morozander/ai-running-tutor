// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:ferry_exec/ferry_exec.dart' as _i1;
import 'package:gql_exec/gql_exec.dart' as _i4;
import 'package:running_tutor/core/graphql/__generated__/serializers.gql.dart'
    as _i6;
import 'package:running_tutor/features/onboarding/data/__generated__/finish_onboarding.ast.gql.dart'
    as _i5;
import 'package:running_tutor/features/onboarding/data/__generated__/finish_onboarding.data.gql.dart'
    as _i2;
import 'package:running_tutor/features/onboarding/data/__generated__/finish_onboarding.var.gql.dart'
    as _i3;

part 'finish_onboarding.req.gql.g.dart';

abstract class GFinishOnboardingReq
    implements
        Built<GFinishOnboardingReq, GFinishOnboardingReqBuilder>,
        _i1.OperationRequest<
          _i2.GFinishOnboardingData,
          _i3.GFinishOnboardingVars
        > {
  GFinishOnboardingReq._();

  factory GFinishOnboardingReq([
    void Function(GFinishOnboardingReqBuilder b) updates,
  ]) = _$GFinishOnboardingReq;

  static void _initializeBuilder(GFinishOnboardingReqBuilder b) => b
    ..operation = _i4.Operation(
      document: _i5.document,
      operationName: 'FinishOnboarding',
    )
    ..executeOnListen = true;

  @override
  _i3.GFinishOnboardingVars get vars;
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
  _i2.GFinishOnboardingData? Function(
    _i2.GFinishOnboardingData?,
    _i2.GFinishOnboardingData?,
  )?
  get updateResult;
  @override
  _i2.GFinishOnboardingData? get optimisticResponse;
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
  _i2.GFinishOnboardingData? parseData(Map<String, dynamic> json) =>
      _i2.GFinishOnboardingData.fromJson(json);

  @override
  Map<String, dynamic> varsToJson() => vars.toJson();

  @override
  Map<String, dynamic> dataToJson(_i2.GFinishOnboardingData data) =>
      data.toJson();

  @override
  _i1.OperationRequest<_i2.GFinishOnboardingData, _i3.GFinishOnboardingVars>
  transformOperation(_i4.Operation Function(_i4.Operation) transform) =>
      this.rebuild((b) => b..operation = transform(operation));

  static Serializer<GFinishOnboardingReq> get serializer =>
      _$gFinishOnboardingReqSerializer;

  Map<String, dynamic> toJson() =>
      (_i6.serializers.serializeWith(GFinishOnboardingReq.serializer, this)
          as Map<String, dynamic>);

  static GFinishOnboardingReq? fromJson(Map<String, dynamic> json) =>
      _i6.serializers.deserializeWith(GFinishOnboardingReq.serializer, json);
}
