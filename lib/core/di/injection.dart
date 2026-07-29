import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasource/auth_remote_datasource.dart';
import '../../features/auth/data/repository/auth_repository.dart';
import '../../features/auth/data/repository/auth_repository_impl.dart';
import '../../features/intro/services/intro_service.dart';
import '../../features/splash/services/splash_services.dart';
import '../network/client/api_client.dart';
import '../network/services/network_service.dart';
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

  getIt.registerLazySingleton<NetworkService>(() => NetworkService());
}

/// ==============================
/// Data Sources
/// ==============================
void _registerDataSources() {
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<ApiClient>()),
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
}
