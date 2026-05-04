import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:auth/auth.dart';
import 'package:form_filling/src/domain/repositories/form_repository.dart';
import 'package:form_filling/src/data/repositories/form_repository_impl.dart';
import 'package:form_filling/src/presentation/controllers/form_controller.dart';

final formRepositoryProvider = Provider<FormRepository>((ref) {
  // We reuse the authDioProvider because it has the correct baseUrl and config
  final dio = ref.watch(authDioProvider);
  return FormRepositoryImpl(dio);
});

final formControllerProvider = StateNotifierProvider<FormController, AsyncValue<void>>((ref) {
  final repository = ref.watch(formRepositoryProvider);
  final authState = ref.watch(authControllerProvider);
  
  // Extract formUrl from auth state
  final formUrl = authState.maybeWhen(
    data: (tokenData) => tokenData?.formUrl ?? '',
    orElse: () => '',
  );
  
  return FormController(repository, formUrl);
});
