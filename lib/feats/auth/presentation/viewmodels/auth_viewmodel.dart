// presentation/viewmodels/auth_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:movil_transaccional/feats/auth/domain/entities/auth_entity.dart';
import 'package:movil_transaccional/feats/auth/domain/usecases/login_usecase.dart';
import 'package:movil_transaccional/feats/auth/domain/usecases/me_usecase.dart';
import 'package:movil_transaccional/feats/auth/domain/usecases/register_usecase.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthViewModel extends ChangeNotifier {
  final RegisterUsecase _registerUsecase;
  final LoginUsecase _loginUsecase;
  final MeUsecase _meUsecase;

  AuthViewModel({
    required this._registerUsecase,
    required this._loginUsecase,
    required this._meUsecase,
  });

  // ─── Estado ──────────────────────────────────────────
  AuthStatus status = AuthStatus.initial;
  AuthEntity? user;
  String? errorMessage;

  // ─── Register ────────────────────────────────────────
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading();

    try {
      user = await _registerUsecase.call(
        name: name,
        email: email,
        password: password,
      );
      status = AuthStatus.authenticated;
    } catch (e) {
      _setError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  // ─── Login ───────────────────────────────────────────
  Future<void> login({
    required String email,
    required String password,
  }) async {
    _setLoading();

    try {
      user = await _loginUsecase.call(
        email: email,
        password: password,
      );
      status = AuthStatus.authenticated;
    } catch (e) {
      _setError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  // ─── Me ──────────────────────────────────────────────
  Future<void> me() async {
    if (user?.token == null) {
      _setError('No hay token disponible');
      return;
    }

    _setLoading();

    try {
      user = await _meUsecase.call(token: user!.token!);
      status = AuthStatus.authenticated;
    } catch (e) {
      _setError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  // ─── Logout ──────────────────────────────────────────
  void logout() {
    user = null;
    status = AuthStatus.unauthenticated;
    errorMessage = null;
    notifyListeners();
  }

  // ─── Helpers privados ────────────────────────────────
  void _setLoading() {
    status = AuthStatus.loading;
    errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    status = AuthStatus.error;
    errorMessage = message;
  }
}
