// domain/entities/rol.dart
enum UserRole {
  CLIENTE,
  ADMIN;

  static UserRole fromString(String value) {
    switch (value.toLowerCase()) {
      case 'admin':
        return UserRole.ADMIN;
      default:
        return UserRole.CLIENTE;
    }
  }
}