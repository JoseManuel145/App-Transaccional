import 'package:movil_transaccional/feats/auth/data/models/auth_model.dart';

abstract class AuthRemoteDatasource {
  Future<AuthModel> register({
    required String name,
    required String email,
    required String password,
  });

  Future<AuthModel> login({
    required String email,
    required String password,
  });
  Future<AuthModel> me(String token);
}
