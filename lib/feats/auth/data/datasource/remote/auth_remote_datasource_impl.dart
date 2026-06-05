// data/datasources/remote/auth_remote_datasource_impl.dart
import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;
import 'package:movil_transaccional/feats/auth/data/datasource/remote/auth_remote_datasource.dart';
import 'package:movil_transaccional/feats/auth/data/datasource/remote/constants/auth_remote_constants.dart';
import 'package:movil_transaccional/feats/auth/data/models/auth_model.dart';

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final http.Client _client;
  static const _timeout = Duration(seconds: 20);
  static const _tag = 'AuthRemoteDatasource';

  AuthRemoteDatasourceImpl(this._client);

  @override
  Future<AuthModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse(AuthRemoteConstants.register);
    final payload = AuthModel(
      usuarioId: '',
      nombre: name,
      email: email,
      password: password,
    ).toRegisterJson();

    try {
      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(payload),
          )
          .timeout(_timeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthModel.fromJson(jsonDecode(response.body));
      }

      _logHttpFailure(
        action: 'register',
        uri: uri,
        statusCode: response.statusCode,
        responseBody: response.body,
        requestBody: payload,
      );

      throw Exception(
        'Error en registro: ${response.statusCode} - ${response.body}',
      );
    } on TimeoutException catch (error, stackTrace) {
      _logException(
        action: 'register',
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        requestBody: payload,
      );

      throw Exception('Error en registro: timeout al conectar con el backend');
    } catch (error, stackTrace) {
      _logException(
        action: 'register',
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        requestBody: payload,
      );

      throw Exception('Error en registro: $error');
    }
  }

  @override
  Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse(AuthRemoteConstants.login);
    final payload = AuthModel(
      usuarioId: '',
      nombre: '',
      email: email,
      password: password,
    ).toLoginJson();

    try {
      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(payload),
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        return AuthModel.fromJson(jsonDecode(response.body));
      }

      _logHttpFailure(
        action: 'login',
        uri: uri,
        statusCode: response.statusCode,
        responseBody: response.body,
        requestBody: payload,
      );

      throw Exception(
        'Error en login: ${response.statusCode} - ${response.body}',
      );
    } on TimeoutException catch (error, stackTrace) {
      _logException(
        action: 'login',
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        requestBody: payload,
      );

      throw Exception('Error en login: timeout al conectar con el backend');
    } catch (error, stackTrace) {
      _logException(
        action: 'login',
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        requestBody: payload,
      );

      throw Exception('Error en login: $error');
    }
  }

  @override
  Future<AuthModel> me(String token) async {
    final uri = Uri.parse(AuthRemoteConstants.me);

    try {
      final response = await _client
          .get(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          )
          .timeout(_timeout);

      if (response.statusCode == 200) {
        return AuthModel.fromJson(jsonDecode(response.body));
      }

      _logHttpFailure(
        action: 'me',
        uri: uri,
        statusCode: response.statusCode,
        responseBody: response.body,
        requestBody: {'token': token},
      );

      throw Exception(
        'Error al obtener usuario: ${response.statusCode} - ${response.body}',
      );
    } on TimeoutException catch (error, stackTrace) {
      _logException(
        action: 'me',
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        requestBody: {'token': token},
      );

      throw Exception(
        'Error al obtener usuario: timeout al conectar con el backend',
      );
    } catch (error, stackTrace) {
      _logException(
        action: 'me',
        uri: uri,
        error: error,
        stackTrace: stackTrace,
        requestBody: {'token': token},
      );

      throw Exception('Error al obtener usuario: $error');
    }
  }

  void _logHttpFailure({
    required String action,
    required Uri uri,
    required int statusCode,
    required String responseBody,
    required Map<String, dynamic> requestBody,
  }) {
    developer.log(
      'HTTP $action failed with status $statusCode on $uri',
      name: _tag,
      error: responseBody,
      stackTrace: StackTrace.current,
    );
    developer.log(
      'HTTP $action request payload: ${jsonEncode(requestBody)}',
      name: _tag,
    );
  }

  void _logException({
    required String action,
    required Uri uri,
    required Object error,
    required StackTrace stackTrace,
    required Map<String, dynamic> requestBody,
  }) {
    developer.log(
      'HTTP $action threw on $uri',
      name: _tag,
      error: error,
      stackTrace: stackTrace,
    );
    developer.log(
      'HTTP $action request payload: ${jsonEncode(requestBody)}',
      name: _tag,
    );
  }
}
