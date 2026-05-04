// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginRequestImpl _$$LoginRequestImplFromJson(Map<String, dynamic> json) =>
    _$LoginRequestImpl(
      username: json['username'] as String,
      password: json['password'] as String,
      formCode: json['form_code'] as String,
    );

Map<String, dynamic> _$$LoginRequestImplToJson(_$LoginRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'form_code': instance.formCode,
    };

_$TokenResponseImpl _$$TokenResponseImplFromJson(Map<String, dynamic> json) =>
    _$TokenResponseImpl(
      status: json['status'] as String,
      data: TokenData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TokenResponseImplToJson(_$TokenResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

_$TokenDataImpl _$$TokenDataImplFromJson(Map<String, dynamic> json) =>
    _$TokenDataImpl(
      token: json['token'] as String,
      username: json['username'] as String,
      formUrl: json['form_url'] as String,
      expiresIn: (json['expires_in'] as num?)?.toInt() ?? 86400,
    );

Map<String, dynamic> _$$TokenDataImplToJson(_$TokenDataImpl instance) =>
    <String, dynamic>{
      'token': instance.token,
      'username': instance.username,
      'form_url': instance.formUrl,
      'expires_in': instance.expiresIn,
    };

_$FormSubmissionImpl _$$FormSubmissionImplFromJson(Map<String, dynamic> json) =>
    _$FormSubmissionImpl(
      formCode: json['form_code'] as String,
      formData: Map<String, String>.from(json['form_data'] as Map),
    );

Map<String, dynamic> _$$FormSubmissionImplToJson(
        _$FormSubmissionImpl instance) =>
    <String, dynamic>{
      'form_code': instance.formCode,
      'form_data': instance.formData,
    };

_$SubmitResponseImpl _$$SubmitResponseImplFromJson(Map<String, dynamic> json) =>
    _$SubmitResponseImpl(
      status: json['status'] as String,
      data: SubmitData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SubmitResponseImplToJson(
        _$SubmitResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

_$SubmitDataImpl _$$SubmitDataImplFromJson(Map<String, dynamic> json) =>
    _$SubmitDataImpl(
      message: json['message'] as String,
      timestamp: json['timestamp'] as String,
      submissionId: json['submission_id'] as String,
    );

Map<String, dynamic> _$$SubmitDataImplToJson(_$SubmitDataImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'timestamp': instance.timestamp,
      'submission_id': instance.submissionId,
    };

_$OfflineSubmissionImpl _$$OfflineSubmissionImplFromJson(
        Map<String, dynamic> json) =>
    _$OfflineSubmissionImpl(
      id: json['id'] as String,
      formCode: json['form_code'] as String,
      formData: Map<String, String>.from(json['form_data'] as Map),
      timestamp: json['timestamp'] as String,
      status: json['status'] as String,
      retryCount: (json['retry_count'] as num?)?.toInt() ?? 0,
      user: json['user'] as String?,
    );

Map<String, dynamic> _$$OfflineSubmissionImplToJson(
        _$OfflineSubmissionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'form_code': instance.formCode,
      'form_data': instance.formData,
      'timestamp': instance.timestamp,
      'status': instance.status,
      'retry_count': instance.retryCount,
      'user': instance.user,
    };
