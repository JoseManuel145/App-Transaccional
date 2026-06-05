import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';
import 'package:movil_transaccional/feats/auth/domain/repositories/auth_repository.dart';

class MeUsecase {
  final AuthRepository repository;

  MeUsecase(this.repository);

  Future<AuthEntity> call({
    required String token,
  }) async {
    return await repository.me(token);
  }
}
