import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auth/src/domain/repositories/auth_repository.dart';
import 'package:contracts/contracts.dart';

class AuthController extends StateNotifier<AsyncValue<TokenData?>> {
  final AuthRepository _repository;

  AuthController(this._repository) : super(const AsyncValue.data(null));

  Future<void> login(String username, String password, String formCode) async {
    state = const AsyncValue.loading();
    try {
      final response = await _repository.login(username, password, formCode);
      state = AsyncValue.data(response.data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
