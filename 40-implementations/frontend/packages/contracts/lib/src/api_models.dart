import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_models.freezed.dart';
part 'api_models.g.dart';

@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required String username,
    required String password,
    @JsonKey(name: 'form_code') required String formCode,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
}

@freezed
class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    required String status,
    required TokenData data,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) => _$TokenResponseFromJson(json);
}

@freezed
class TokenData with _$TokenData {
  const factory TokenData({
    required String token,
    required String username,
    @JsonKey(name: 'form_url') required String formUrl,
    @JsonKey(name: 'expires_in') @Default(86400) int expiresIn,
  }) = _TokenData;

  factory TokenData.fromJson(Map<String, dynamic> json) => _$TokenDataFromJson(json);
}

@freezed
class FormSubmission with _$FormSubmission {
  const factory FormSubmission({
    @JsonKey(name: 'form_code') required String formCode,
    @JsonKey(name: 'form_data') required Map<String, String> formData,
  }) = _FormSubmission;

  factory FormSubmission.fromJson(Map<String, dynamic> json) => _$FormSubmissionFromJson(json);
}

@freezed
class SubmitResponse with _$SubmitResponse {
  const factory SubmitResponse({
    required String status,
    required SubmitData data,
  }) = _SubmitResponse;

  factory SubmitResponse.fromJson(Map<String, dynamic> json) => _$SubmitResponseFromJson(json);
}

@freezed
class SubmitData with _$SubmitData {
  const factory SubmitData({
    required String message,
    required String timestamp,
    @JsonKey(name: 'submission_id') required String submissionId,
  }) = _SubmitData;

  factory SubmitData.fromJson(Map<String, dynamic> json) => _$SubmitDataFromJson(json);
}

@freezed
class OfflineSubmission with _$OfflineSubmission {
  const factory OfflineSubmission({
    required String id,
    @JsonKey(name: 'form_code') required String formCode,
    @JsonKey(name: 'form_data') required Map<String, String> formData,
    required String timestamp,
    required String status,
    @JsonKey(name: 'retry_count') @Default(0) int retryCount,
    String? user,
  }) = _OfflineSubmission;

  factory OfflineSubmission.fromJson(Map<String, dynamic> json) => _$OfflineSubmissionFromJson(json);
}
