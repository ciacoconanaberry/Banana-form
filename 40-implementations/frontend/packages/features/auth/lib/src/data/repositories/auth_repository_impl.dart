import 'package:dio/dio.dart';
import 'package:contracts/contracts.dart';
import 'package:auth/src/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final Dio _dio;

  AuthRepositoryImpl(this._dio);

  @override
  Future<TokenResponse> login(String username, String password, String formCode) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
          'form_code': formCode,
        },
      );
      return TokenResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final message = e.response?.data?['detail'] ?? 'Invalid credentials';
        throw Exception(message);
      }
      throw Exception('Network error: ${e.message}');
    }
  }
}
