import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasource/auth_remote_datasource.dart';
import '../../features/auth/data/repository/auth_repository.dart';
import '../../features/auth/data/repository/auth_repository_impl.dart';

import '../../features/home/data/datasource/home_remote_datasource.dart';
import '../../features/home/data/repository/home_repository.dart';
import '../../features/home/data/repository/home_repository_impl.dart';

import '../../features/intro/services/intro_service.dart';
import '../../features/splash/services/splash_services.dart';

import '../network/client/api_client.dart';
import '../network/connectivity/connectivity_service.dart';

import '../services/local_storage_service.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  if (getIt.isRegistered<ApiClient>()) return;

  _registerCore();
  _registerServices();
  _registerDataSources();
  _registerRepositories();
}

/// ==============================
/// Core
/// ==============================

void _registerCore() {
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());

  getIt.registerLazySingleton<LocalStorageService>(() => LocalStorageService());
}

/// ==============================
/// Services
/// ==============================

void _registerServices() {
  getIt.registerLazySingleton<IntroService>(() => IntroService());

  getIt.registerLazySingleton<SplashService>(
    () => SplashService(getIt<LocalStorageService>()),
  );

  getIt.registerLazySingleton<ConnectivityService>(() => ConnectivityService());
}

/// ==============================
/// Data Sources
/// ==============================

void _registerDataSources() {
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<HomeRemoteDatasource>(
    () => HomeRemoteDatasource(getIt<ApiClient>()),
  );
}

/// ==============================
/// Repositories
/// ==============================

void _registerRepositories() {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
      getIt<LocalStorageService>(),
    ),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt<HomeRemoteDatasource>()),
  );
}
