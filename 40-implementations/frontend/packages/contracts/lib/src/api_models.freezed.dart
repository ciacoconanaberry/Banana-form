// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) {
  return _LoginRequest.fromJson(json);
}

/// @nodoc
mixin _$LoginRequest {
  String get username => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  @JsonKey(name: 'form_code')
  String get formCode => throw _privateConstructorUsedError;

  /// Serializes this LoginRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginRequestCopyWith<LoginRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginRequestCopyWith<$Res> {
  factory $LoginRequestCopyWith(
          LoginRequest value, $Res Function(LoginRequest) then) =
      _$LoginRequestCopyWithImpl<$Res, LoginRequest>;
  @useResult
  $Res call(
      {String username,
      String password,
      @JsonKey(name: 'form_code') String formCode});
}

/// @nodoc
class _$LoginRequestCopyWithImpl<$Res, $Val extends LoginRequest>
    implements $LoginRequestCopyWith<$Res> {
  _$LoginRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? password = null,
    Object? formCode = null,
  }) {
    return _then(_value.copyWith(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      formCode: null == formCode
          ? _value.formCode
          : formCode // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginRequestImplCopyWith<$Res>
    implements $LoginRequestCopyWith<$Res> {
  factory _$$LoginRequestImplCopyWith(
          _$LoginRequestImpl value, $Res Function(_$LoginRequestImpl) then) =
      __$$LoginRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String username,
      String password,
      @JsonKey(name: 'form_code') String formCode});
}

/// @nodoc
class __$$LoginRequestImplCopyWithImpl<$Res>
    extends _$LoginRequestCopyWithImpl<$Res, _$LoginRequestImpl>
    implements _$$LoginRequestImplCopyWith<$Res> {
  __$$LoginRequestImplCopyWithImpl(
      _$LoginRequestImpl _value, $Res Function(_$LoginRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? password = null,
    Object? formCode = null,
  }) {
    return _then(_$LoginRequestImpl(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      formCode: null == formCode
          ? _value.formCode
          : formCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginRequestImpl implements _LoginRequest {
  const _$LoginRequestImpl(
      {required this.username,
      required this.password,
      @JsonKey(name: 'form_code') required this.formCode});

  factory _$LoginRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginRequestImplFromJson(json);

  @override
  final String username;
  @override
  final String password;
  @override
  @JsonKey(name: 'form_code')
  final String formCode;

  @override
  String toString() {
    return 'LoginRequest(username: $username, password: $password, formCode: $formCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequestImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.formCode, formCode) ||
                other.formCode == formCode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, username, password, formCode);

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      __$$LoginRequestImplCopyWithImpl<_$LoginRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginRequestImplToJson(
      this,
    );
  }
}

abstract class _LoginRequest implements LoginRequest {
  const factory _LoginRequest(
          {required final String username,
          required final String password,
          @JsonKey(name: 'form_code') required final String formCode}) =
      _$LoginRequestImpl;

  factory _LoginRequest.fromJson(Map<String, dynamic> json) =
      _$LoginRequestImpl.fromJson;

  @override
  String get username;
  @override
  String get password;
  @override
  @JsonKey(name: 'form_code')
  String get formCode;

  /// Create a copy of LoginRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginRequestImplCopyWith<_$LoginRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) {
  return _TokenResponse.fromJson(json);
}

/// @nodoc
mixin _$TokenResponse {
  String get status => throw _privateConstructorUsedError;
  TokenData get data => throw _privateConstructorUsedError;

  /// Serializes this TokenResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TokenResponseCopyWith<TokenResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenResponseCopyWith<$Res> {
  factory $TokenResponseCopyWith(
          TokenResponse value, $Res Function(TokenResponse) then) =
      _$TokenResponseCopyWithImpl<$Res, TokenResponse>;
  @useResult
  $Res call({String status, TokenData data});

  $TokenDataCopyWith<$Res> get data;
}

/// @nodoc
class _$TokenResponseCopyWithImpl<$Res, $Val extends TokenResponse>
    implements $TokenResponseCopyWith<$Res> {
  _$TokenResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as TokenData,
    ) as $Val);
  }

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TokenDataCopyWith<$Res> get data {
    return $TokenDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TokenResponseImplCopyWith<$Res>
    implements $TokenResponseCopyWith<$Res> {
  factory _$$TokenResponseImplCopyWith(
          _$TokenResponseImpl value, $Res Function(_$TokenResponseImpl) then) =
      __$$TokenResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, TokenData data});

  @override
  $TokenDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$TokenResponseImplCopyWithImpl<$Res>
    extends _$TokenResponseCopyWithImpl<$Res, _$TokenResponseImpl>
    implements _$$TokenResponseImplCopyWith<$Res> {
  __$$TokenResponseImplCopyWithImpl(
      _$TokenResponseImpl _value, $Res Function(_$TokenResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
  }) {
    return _then(_$TokenResponseImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as TokenData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenResponseImpl implements _TokenResponse {
  const _$TokenResponseImpl({required this.status, required this.data});

  factory _$TokenResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenResponseImplFromJson(json);

  @override
  final String status;
  @override
  final TokenData data;

  @override
  String toString() {
    return 'TokenResponse(status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, data);

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      __$$TokenResponseImplCopyWithImpl<_$TokenResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenResponseImplToJson(
      this,
    );
  }
}

abstract class _TokenResponse implements TokenResponse {
  const factory _TokenResponse(
      {required final String status,
      required final TokenData data}) = _$TokenResponseImpl;

  factory _TokenResponse.fromJson(Map<String, dynamic> json) =
      _$TokenResponseImpl.fromJson;

  @override
  String get status;
  @override
  TokenData get data;

  /// Create a copy of TokenResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TokenResponseImplCopyWith<_$TokenResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenData _$TokenDataFromJson(Map<String, dynamic> json) {
  return _TokenData.fromJson(json);
}

/// @nodoc
mixin _$TokenData {
  String get token => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  @JsonKey(name: 'form_url')
  String get formUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_in')
  int get expiresIn => throw _privateConstructorUsedError;

  /// Serializes this TokenData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TokenData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TokenDataCopyWith<TokenData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenDataCopyWith<$Res> {
  factory $TokenDataCopyWith(TokenData value, $Res Function(TokenData) then) =
      _$TokenDataCopyWithImpl<$Res, TokenData>;
  @useResult
  $Res call(
      {String token,
      String username,
      @JsonKey(name: 'form_url') String formUrl,
      @JsonKey(name: 'expires_in') int expiresIn});
}

/// @nodoc
class _$TokenDataCopyWithImpl<$Res, $Val extends TokenData>
    implements $TokenDataCopyWith<$Res> {
  _$TokenDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TokenData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? username = null,
    Object? formUrl = null,
    Object? expiresIn = null,
  }) {
    return _then(_value.copyWith(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      formUrl: null == formUrl
          ? _value.formUrl
          : formUrl // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TokenDataImplCopyWith<$Res>
    implements $TokenDataCopyWith<$Res> {
  factory _$$TokenDataImplCopyWith(
          _$TokenDataImpl value, $Res Function(_$TokenDataImpl) then) =
      __$$TokenDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String token,
      String username,
      @JsonKey(name: 'form_url') String formUrl,
      @JsonKey(name: 'expires_in') int expiresIn});
}

/// @nodoc
class __$$TokenDataImplCopyWithImpl<$Res>
    extends _$TokenDataCopyWithImpl<$Res, _$TokenDataImpl>
    implements _$$TokenDataImplCopyWith<$Res> {
  __$$TokenDataImplCopyWithImpl(
      _$TokenDataImpl _value, $Res Function(_$TokenDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of TokenData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? username = null,
    Object? formUrl = null,
    Object? expiresIn = null,
  }) {
    return _then(_$TokenDataImpl(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      formUrl: null == formUrl
          ? _value.formUrl
          : formUrl // ignore: cast_nullable_to_non_nullable
              as String,
      expiresIn: null == expiresIn
          ? _value.expiresIn
          : expiresIn // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenDataImpl implements _TokenData {
  const _$TokenDataImpl(
      {required this.token,
      required this.username,
      @JsonKey(name: 'form_url') required this.formUrl,
      @JsonKey(name: 'expires_in') this.expiresIn = 86400});

  factory _$TokenDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenDataImplFromJson(json);

  @override
  final String token;
  @override
  final String username;
  @override
  @JsonKey(name: 'form_url')
  final String formUrl;
  @override
  @JsonKey(name: 'expires_in')
  final int expiresIn;

  @override
  String toString() {
    return 'TokenData(token: $token, username: $username, formUrl: $formUrl, expiresIn: $expiresIn)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenDataImpl &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.formUrl, formUrl) || other.formUrl == formUrl) &&
            (identical(other.expiresIn, expiresIn) ||
                other.expiresIn == expiresIn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, token, username, formUrl, expiresIn);

  /// Create a copy of TokenData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenDataImplCopyWith<_$TokenDataImpl> get copyWith =>
      __$$TokenDataImplCopyWithImpl<_$TokenDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenDataImplToJson(
      this,
    );
  }
}

abstract class _TokenData implements TokenData {
  const factory _TokenData(
      {required final String token,
      required final String username,
      @JsonKey(name: 'form_url') required final String formUrl,
      @JsonKey(name: 'expires_in') final int expiresIn}) = _$TokenDataImpl;

  factory _TokenData.fromJson(Map<String, dynamic> json) =
      _$TokenDataImpl.fromJson;

  @override
  String get token;
  @override
  String get username;
  @override
  @JsonKey(name: 'form_url')
  String get formUrl;
  @override
  @JsonKey(name: 'expires_in')
  int get expiresIn;

  /// Create a copy of TokenData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TokenDataImplCopyWith<_$TokenDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FormSubmission _$FormSubmissionFromJson(Map<String, dynamic> json) {
  return _FormSubmission.fromJson(json);
}

/// @nodoc
mixin _$FormSubmission {
  @JsonKey(name: 'form_code')
  String get formCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'form_data')
  Map<String, String> get formData => throw _privateConstructorUsedError;

  /// Serializes this FormSubmission to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FormSubmission
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FormSubmissionCopyWith<FormSubmission> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FormSubmissionCopyWith<$Res> {
  factory $FormSubmissionCopyWith(
          FormSubmission value, $Res Function(FormSubmission) then) =
      _$FormSubmissionCopyWithImpl<$Res, FormSubmission>;
  @useResult
  $Res call(
      {@JsonKey(name: 'form_code') String formCode,
      @JsonKey(name: 'form_data') Map<String, String> formData});
}

/// @nodoc
class _$FormSubmissionCopyWithImpl<$Res, $Val extends FormSubmission>
    implements $FormSubmissionCopyWith<$Res> {
  _$FormSubmissionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FormSubmission
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? formCode = null,
    Object? formData = null,
  }) {
    return _then(_value.copyWith(
      formCode: null == formCode
          ? _value.formCode
          : formCode // ignore: cast_nullable_to_non_nullable
              as String,
      formData: null == formData
          ? _value.formData
          : formData // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FormSubmissionImplCopyWith<$Res>
    implements $FormSubmissionCopyWith<$Res> {
  factory _$$FormSubmissionImplCopyWith(_$FormSubmissionImpl value,
          $Res Function(_$FormSubmissionImpl) then) =
      __$$FormSubmissionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'form_code') String formCode,
      @JsonKey(name: 'form_data') Map<String, String> formData});
}

/// @nodoc
class __$$FormSubmissionImplCopyWithImpl<$Res>
    extends _$FormSubmissionCopyWithImpl<$Res, _$FormSubmissionImpl>
    implements _$$FormSubmissionImplCopyWith<$Res> {
  __$$FormSubmissionImplCopyWithImpl(
      _$FormSubmissionImpl _value, $Res Function(_$FormSubmissionImpl) _then)
      : super(_value, _then);

  /// Create a copy of FormSubmission
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? formCode = null,
    Object? formData = null,
  }) {
    return _then(_$FormSubmissionImpl(
      formCode: null == formCode
          ? _value.formCode
          : formCode // ignore: cast_nullable_to_non_nullable
              as String,
      formData: null == formData
          ? _value._formData
          : formData // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FormSubmissionImpl implements _FormSubmission {
  const _$FormSubmissionImpl(
      {@JsonKey(name: 'form_code') required this.formCode,
      @JsonKey(name: 'form_data') required final Map<String, String> formData})
      : _formData = formData;

  factory _$FormSubmissionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FormSubmissionImplFromJson(json);

  @override
  @JsonKey(name: 'form_code')
  final String formCode;
  final Map<String, String> _formData;
  @override
  @JsonKey(name: 'form_data')
  Map<String, String> get formData {
    if (_formData is EqualUnmodifiableMapView) return _formData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_formData);
  }

  @override
  String toString() {
    return 'FormSubmission(formCode: $formCode, formData: $formData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FormSubmissionImpl &&
            (identical(other.formCode, formCode) ||
                other.formCode == formCode) &&
            const DeepCollectionEquality().equals(other._formData, _formData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, formCode, const DeepCollectionEquality().hash(_formData));

  /// Create a copy of FormSubmission
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FormSubmissionImplCopyWith<_$FormSubmissionImpl> get copyWith =>
      __$$FormSubmissionImplCopyWithImpl<_$FormSubmissionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FormSubmissionImplToJson(
      this,
    );
  }
}

abstract class _FormSubmission implements FormSubmission {
  const factory _FormSubmission(
      {@JsonKey(name: 'form_code') required final String formCode,
      @JsonKey(name: 'form_data')
      required final Map<String, String> formData}) = _$FormSubmissionImpl;

  factory _FormSubmission.fromJson(Map<String, dynamic> json) =
      _$FormSubmissionImpl.fromJson;

  @override
  @JsonKey(name: 'form_code')
  String get formCode;
  @override
  @JsonKey(name: 'form_data')
  Map<String, String> get formData;

  /// Create a copy of FormSubmission
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FormSubmissionImplCopyWith<_$FormSubmissionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubmitResponse _$SubmitResponseFromJson(Map<String, dynamic> json) {
  return _SubmitResponse.fromJson(json);
}

/// @nodoc
mixin _$SubmitResponse {
  String get status => throw _privateConstructorUsedError;
  SubmitData get data => throw _privateConstructorUsedError;

  /// Serializes this SubmitResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubmitResponseCopyWith<SubmitResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitResponseCopyWith<$Res> {
  factory $SubmitResponseCopyWith(
          SubmitResponse value, $Res Function(SubmitResponse) then) =
      _$SubmitResponseCopyWithImpl<$Res, SubmitResponse>;
  @useResult
  $Res call({String status, SubmitData data});

  $SubmitDataCopyWith<$Res> get data;
}

/// @nodoc
class _$SubmitResponseCopyWithImpl<$Res, $Val extends SubmitResponse>
    implements $SubmitResponseCopyWith<$Res> {
  _$SubmitResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as SubmitData,
    ) as $Val);
  }

  /// Create a copy of SubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubmitDataCopyWith<$Res> get data {
    return $SubmitDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SubmitResponseImplCopyWith<$Res>
    implements $SubmitResponseCopyWith<$Res> {
  factory _$$SubmitResponseImplCopyWith(_$SubmitResponseImpl value,
          $Res Function(_$SubmitResponseImpl) then) =
      __$$SubmitResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status, SubmitData data});

  @override
  $SubmitDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$SubmitResponseImplCopyWithImpl<$Res>
    extends _$SubmitResponseCopyWithImpl<$Res, _$SubmitResponseImpl>
    implements _$$SubmitResponseImplCopyWith<$Res> {
  __$$SubmitResponseImplCopyWithImpl(
      _$SubmitResponseImpl _value, $Res Function(_$SubmitResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? data = null,
  }) {
    return _then(_$SubmitResponseImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as SubmitData,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmitResponseImpl implements _SubmitResponse {
  const _$SubmitResponseImpl({required this.status, required this.data});

  factory _$SubmitResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmitResponseImplFromJson(json);

  @override
  final String status;
  @override
  final SubmitData data;

  @override
  String toString() {
    return 'SubmitResponse(status: $status, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitResponseImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, data);

  /// Create a copy of SubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitResponseImplCopyWith<_$SubmitResponseImpl> get copyWith =>
      __$$SubmitResponseImplCopyWithImpl<_$SubmitResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmitResponseImplToJson(
      this,
    );
  }
}

abstract class _SubmitResponse implements SubmitResponse {
  const factory _SubmitResponse(
      {required final String status,
      required final SubmitData data}) = _$SubmitResponseImpl;

  factory _SubmitResponse.fromJson(Map<String, dynamic> json) =
      _$SubmitResponseImpl.fromJson;

  @override
  String get status;
  @override
  SubmitData get data;

  /// Create a copy of SubmitResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmitResponseImplCopyWith<_$SubmitResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubmitData _$SubmitDataFromJson(Map<String, dynamic> json) {
  return _SubmitData.fromJson(json);
}

/// @nodoc
mixin _$SubmitData {
  String get message => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'submission_id')
  String get submissionId => throw _privateConstructorUsedError;

  /// Serializes this SubmitData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubmitData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubmitDataCopyWith<SubmitData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitDataCopyWith<$Res> {
  factory $SubmitDataCopyWith(
          SubmitData value, $Res Function(SubmitData) then) =
      _$SubmitDataCopyWithImpl<$Res, SubmitData>;
  @useResult
  $Res call(
      {String message,
      String timestamp,
      @JsonKey(name: 'submission_id') String submissionId});
}

/// @nodoc
class _$SubmitDataCopyWithImpl<$Res, $Val extends SubmitData>
    implements $SubmitDataCopyWith<$Res> {
  _$SubmitDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubmitData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? timestamp = null,
    Object? submissionId = null,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
      submissionId: null == submissionId
          ? _value.submissionId
          : submissionId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubmitDataImplCopyWith<$Res>
    implements $SubmitDataCopyWith<$Res> {
  factory _$$SubmitDataImplCopyWith(
          _$SubmitDataImpl value, $Res Function(_$SubmitDataImpl) then) =
      __$$SubmitDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String message,
      String timestamp,
      @JsonKey(name: 'submission_id') String submissionId});
}

/// @nodoc
class __$$SubmitDataImplCopyWithImpl<$Res>
    extends _$SubmitDataCopyWithImpl<$Res, _$SubmitDataImpl>
    implements _$$SubmitDataImplCopyWith<$Res> {
  __$$SubmitDataImplCopyWithImpl(
      _$SubmitDataImpl _value, $Res Function(_$SubmitDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubmitData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? timestamp = null,
    Object? submissionId = null,
  }) {
    return _then(_$SubmitDataImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
      submissionId: null == submissionId
          ? _value.submissionId
          : submissionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmitDataImpl implements _SubmitData {
  const _$SubmitDataImpl(
      {required this.message,
      required this.timestamp,
      @JsonKey(name: 'submission_id') required this.submissionId});

  factory _$SubmitDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmitDataImplFromJson(json);

  @override
  final String message;
  @override
  final String timestamp;
  @override
  @JsonKey(name: 'submission_id')
  final String submissionId;

  @override
  String toString() {
    return 'SubmitData(message: $message, timestamp: $timestamp, submissionId: $submissionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitDataImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.submissionId, submissionId) ||
                other.submissionId == submissionId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, message, timestamp, submissionId);

  /// Create a copy of SubmitData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitDataImplCopyWith<_$SubmitDataImpl> get copyWith =>
      __$$SubmitDataImplCopyWithImpl<_$SubmitDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmitDataImplToJson(
      this,
    );
  }
}

abstract class _SubmitData implements SubmitData {
  const factory _SubmitData(
          {required final String message,
          required final String timestamp,
          @JsonKey(name: 'submission_id') required final String submissionId}) =
      _$SubmitDataImpl;

  factory _SubmitData.fromJson(Map<String, dynamic> json) =
      _$SubmitDataImpl.fromJson;

  @override
  String get message;
  @override
  String get timestamp;
  @override
  @JsonKey(name: 'submission_id')
  String get submissionId;

  /// Create a copy of SubmitData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmitDataImplCopyWith<_$SubmitDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OfflineSubmission _$OfflineSubmissionFromJson(Map<String, dynamic> json) {
  return _OfflineSubmission.fromJson(json);
}

/// @nodoc
mixin _$OfflineSubmission {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'form_code')
  String get formCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'form_data')
  Map<String, String> get formData => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'retry_count')
  int get retryCount => throw _privateConstructorUsedError;
  String? get user => throw _privateConstructorUsedError;

  /// Serializes this OfflineSubmission to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OfflineSubmission
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OfflineSubmissionCopyWith<OfflineSubmission> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfflineSubmissionCopyWith<$Res> {
  factory $OfflineSubmissionCopyWith(
          OfflineSubmission value, $Res Function(OfflineSubmission) then) =
      _$OfflineSubmissionCopyWithImpl<$Res, OfflineSubmission>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'form_code') String formCode,
      @JsonKey(name: 'form_data') Map<String, String> formData,
      String timestamp,
      String status,
      @JsonKey(name: 'retry_count') int retryCount,
      String? user});
}

/// @nodoc
class _$OfflineSubmissionCopyWithImpl<$Res, $Val extends OfflineSubmission>
    implements $OfflineSubmissionCopyWith<$Res> {
  _$OfflineSubmissionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OfflineSubmission
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? formCode = null,
    Object? formData = null,
    Object? timestamp = null,
    Object? status = null,
    Object? retryCount = null,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      formCode: null == formCode
          ? _value.formCode
          : formCode // ignore: cast_nullable_to_non_nullable
              as String,
      formData: null == formData
          ? _value.formData
          : formData // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      retryCount: null == retryCount
          ? _value.retryCount
          : retryCount // ignore: cast_nullable_to_non_nullable
              as int,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfflineSubmissionImplCopyWith<$Res>
    implements $OfflineSubmissionCopyWith<$Res> {
  factory _$$OfflineSubmissionImplCopyWith(_$OfflineSubmissionImpl value,
          $Res Function(_$OfflineSubmissionImpl) then) =
      __$$OfflineSubmissionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'form_code') String formCode,
      @JsonKey(name: 'form_data') Map<String, String> formData,
      String timestamp,
      String status,
      @JsonKey(name: 'retry_count') int retryCount,
      String? user});
}

/// @nodoc
class __$$OfflineSubmissionImplCopyWithImpl<$Res>
    extends _$OfflineSubmissionCopyWithImpl<$Res, _$OfflineSubmissionImpl>
    implements _$$OfflineSubmissionImplCopyWith<$Res> {
  __$$OfflineSubmissionImplCopyWithImpl(_$OfflineSubmissionImpl _value,
      $Res Function(_$OfflineSubmissionImpl) _then)
      : super(_value, _then);

  /// Create a copy of OfflineSubmission
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? formCode = null,
    Object? formData = null,
    Object? timestamp = null,
    Object? status = null,
    Object? retryCount = null,
    Object? user = freezed,
  }) {
    return _then(_$OfflineSubmissionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      formCode: null == formCode
          ? _value.formCode
          : formCode // ignore: cast_nullable_to_non_nullable
              as String,
      formData: null == formData
          ? _value._formData
          : formData // ignore: cast_nullable_to_non_nullable
              as Map<String, String>,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      retryCount: null == retryCount
          ? _value.retryCount
          : retryCount // ignore: cast_nullable_to_non_nullable
              as int,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfflineSubmissionImpl implements _OfflineSubmission {
  const _$OfflineSubmissionImpl(
      {required this.id,
      @JsonKey(name: 'form_code') required this.formCode,
      @JsonKey(name: 'form_data') required final Map<String, String> formData,
      required this.timestamp,
      required this.status,
      @JsonKey(name: 'retry_count') this.retryCount = 0,
      this.user})
      : _formData = formData;

  factory _$OfflineSubmissionImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfflineSubmissionImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'form_code')
  final String formCode;
  final Map<String, String> _formData;
  @override
  @JsonKey(name: 'form_data')
  Map<String, String> get formData {
    if (_formData is EqualUnmodifiableMapView) return _formData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_formData);
  }

  @override
  final String timestamp;
  @override
  final String status;
  @override
  @JsonKey(name: 'retry_count')
  final int retryCount;
  @override
  final String? user;

  @override
  String toString() {
    return 'OfflineSubmission(id: $id, formCode: $formCode, formData: $formData, timestamp: $timestamp, status: $status, retryCount: $retryCount, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfflineSubmissionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.formCode, formCode) ||
                other.formCode == formCode) &&
            const DeepCollectionEquality().equals(other._formData, _formData) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.retryCount, retryCount) ||
                other.retryCount == retryCount) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      formCode,
      const DeepCollectionEquality().hash(_formData),
      timestamp,
      status,
      retryCount,
      user);

  /// Create a copy of OfflineSubmission
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OfflineSubmissionImplCopyWith<_$OfflineSubmissionImpl> get copyWith =>
      __$$OfflineSubmissionImplCopyWithImpl<_$OfflineSubmissionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfflineSubmissionImplToJson(
      this,
    );
  }
}

abstract class _OfflineSubmission implements OfflineSubmission {
  const factory _OfflineSubmission(
      {required final String id,
      @JsonKey(name: 'form_code') required final String formCode,
      @JsonKey(name: 'form_data') required final Map<String, String> formData,
      required final String timestamp,
      required final String status,
      @JsonKey(name: 'retry_count') final int retryCount,
      final String? user}) = _$OfflineSubmissionImpl;

  factory _OfflineSubmission.fromJson(Map<String, dynamic> json) =
      _$OfflineSubmissionImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'form_code')
  String get formCode;
  @override
  @JsonKey(name: 'form_data')
  Map<String, String> get formData;
  @override
  String get timestamp;
  @override
  String get status;
  @override
  @JsonKey(name: 'retry_count')
  int get retryCount;
  @override
  String? get user;

  /// Create a copy of OfflineSubmission
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OfflineSubmissionImplCopyWith<_$OfflineSubmissionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
