import 'package:movil_transaccional/feats/auth/data/datasource/remote/auth_remote_datasource.dart';
import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';
import 'package:movil_transaccional/feats/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _remote;

  AuthRepositoryImpl(this._remote);

  @override
  Future<AuthEntity> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return await _remote.register(
      name: name,
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthEntity> login({
    required String email,
    required String password,
  }) async {
    return await _remote.login(
      email: email,
      password: password,
    );
  }

  @override
  Future<AuthEntity> me(String token) async {
    return await _remote.me(token);
  }
}
