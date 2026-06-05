import 'package:movil_transaccional/core/config.dart';

class AuthRemoteConstants {
  static String get register => '${Config.apiBaseUrl}/auth/register';
  static String get login => '${Config.apiBaseUrl}/auth/login';
  static String get me => '${Config.apiBaseUrl}/auth/me';
}