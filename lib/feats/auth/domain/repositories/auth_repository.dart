// domain/repositories/auth_repository.dart
import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';

abstract class AuthRepository {
  Future<AuthEntity> register({
    required String name,
    required String email,
    required String password,
  });

  Future<AuthEntity> login({
    required String email,
    required String password,
  });
  Future<AuthEntity> me(String token);
}
