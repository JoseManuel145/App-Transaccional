import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';
import 'package:movil_transaccional/feats/auth/domain/entities/rol.dart';

class AuthModel extends AuthEntity {
  const AuthModel({
    required super.usuarioId,
    required super.nombre,
    required super.email,
    super.rol,
    super.password,
    super.token,
  });

  // ─── Requests (toJson) ───────────────────────────────
  Map<String, dynamic> toRegisterJson() => {
        'nombre': nombre,
        'email': email,
        'password': password,
      };

  Map<String, dynamic> toLoginJson() => {
        'email': email,
        'password': password,
      };

  // ─── Responses (fromJson) ────────────────────────────
  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
        usuarioId: json['usuario_id'],
        nombre: json['nombre'] ?? '',   // opcional, /me no lo trae
        email: json['email'],
        rol: UserRole.fromString(json['rol'] ?? 'cliente'),
        token: json['token'],           // opcional, /me no lo trae
      );
}
