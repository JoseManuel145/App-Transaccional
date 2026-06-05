import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';
import 'package:movil_transaccional/feats/auth/domain/repositories/auth_repository.dart';
import 'package:movil_transaccional/shared/app_utils.dart';

class RegisterUsecase {
  final AuthRepository _repository;

  RegisterUsecase(this._repository);

  Future<AuthEntity> call({
    required String name,
    required String email,
    required String password,
  }) async {

    if (name.trim().isEmpty) throw Exception('El nombre es requerido');
    if (!AppUtils.isValidEmail(email)) throw Exception('Email inválido');
    if (password.length < 6) throw Exception('La contraseña debe tener al menos 6 caracteres');

    return await _repository.register(
      name: name,
      email: email,
      password: password,
    );
  }
}
