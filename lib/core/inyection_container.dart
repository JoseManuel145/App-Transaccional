// core/injection_container.dart
import 'package:http/http.dart' as http;
import 'package:movil_transaccional/feats/auth/data/datasource/remote/auth_remote_datasource_impl.dart';
import 'package:movil_transaccional/feats/auth/data/repositories/auth_repository_impl.dart';
import 'package:movil_transaccional/feats/auth/domain/usecases/login_usecase.dart';
import 'package:movil_transaccional/feats/auth/domain/usecases/me_usecase.dart';
import 'package:movil_transaccional/feats/auth/domain/usecases/register_usecase.dart';
import 'package:movil_transaccional/feats/auth/presentation/viewmodels/auth_viewmodel.dart';

// ─── HTTP ────────────────────────────────────────────────
final httpClient = http.Client();

// ─── Auth ────────────────────────────────────────────────
final authRemoteDatasource = AuthRemoteDatasourceImpl(httpClient);
final authRepository = AuthRepositoryImpl(authRemoteDatasource);

final registerUsecase = RegisterUsecase(authRepository);
final loginUsecase = LoginUsecase(authRepository);
final meUsecase = MeUsecase(authRepository);

final authViewModel = AuthViewModel(
  registerUsecase: registerUsecase,
  loginUsecase: loginUsecase,
  meUsecase: meUsecase,
);

// ─── X FEATURE ────────────────────────────────────────────────
