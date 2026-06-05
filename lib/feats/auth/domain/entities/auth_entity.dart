import 'package:movil_transaccional/feats/auth/domain/entities/rol.dart';

class AuthEntity {
  final String usuarioId;
  final String nombre;
  final String email;
  final UserRole rol;
  final String? password;
  final String? token;

  const AuthEntity({
    required this.usuarioId,
    required this.nombre,
    required this.email,
    required this.password,
    this.rol = UserRole.CLIENTE,
    this.token,
  });
}
