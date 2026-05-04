import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:auth/src/domain/repositories/auth_repository.dart';
import 'package:auth/src/data/repositories/auth_repository_impl.dart';
import 'package:auth/src/presentation/controllers/auth_controller.dart';
import 'package:contracts/contracts.dart';

// This should ideally come from a core network package
final authDioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(
    baseUrl: 'http://localhost:8000/api/v1', // Standardized backend port and prefix
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 3),
  ));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(authDioProvider);
  return AuthRepositoryImpl(dio);
});

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<TokenData?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthController(repository);
});
