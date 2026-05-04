import 'package:contracts/contracts.dart';

abstract class AuthRepository {
  Future<TokenResponse> login(String username, String password, String formCode);
}
