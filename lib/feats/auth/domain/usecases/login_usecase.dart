import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';
import 'package:movil_transaccional/feats/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase(this.repository);

  Future<AuthEntity> call({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty) throw Exception('El email es requerido');
    if (password.isEmpty) throw Exception('La contraseña es requerida');

    return await repository.login(
      email: email,
      password: password,
    );
  }
}
