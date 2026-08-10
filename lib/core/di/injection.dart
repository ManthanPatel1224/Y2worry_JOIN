import 'package:get_it/get_it.dart';

import '../../features/appointment/data/datasource/appointment_remote_datasource.dart';
import '../../features/appointment/data/repository/appointment_repository.dart';
import '../../features/appointment/data/repository/appointment_repository_impl.dart';
import '../../features/auth/data/datasource/auth_remote_datasource.dart';
import '../../features/auth/data/datasource/category_remote_datasource.dart';
import '../../features/auth/data/repository/auth_repository.dart';
import '../../features/auth/data/repository/auth_repository_impl.dart';
import '../../features/auth/data/repository/category_repository.dart';
import '../../features/auth/data/repository/category_repository_impl.dart';
import '../../features/chat/data/datasource/chat_remote_datasource.dart';
import '../../features/chat/data/repository/chat_repository.dart';
import '../../features/chat/data/repository/chat_repository_impl.dart';
import '../../features/home/data/datasource/home_remote_datasource.dart';
import '../../features/home/data/repository/home_repository.dart';
import '../../features/home/data/repository/home_repository_impl.dart';
import '../../features/intro/services/intro_service.dart';
import '../../features/slots/data/datasource/availability_remote_datasource.dart';
import '../../features/slots/data/repositories/availability_repository.dart';
import '../../features/slots/data/repositories/availability_repository_impl.dart';
import '../../features/splash/services/splash_services.dart';
import '../network/client/api_client.dart';
import '../network/connectivity/connectivity_service.dart';
import '../services/app_reset_service.dart';
import '../services/attachment_picker_service.dart';
import '../services/attachment_service.dart';
import '../services/local_storage_service.dart';
import '../services/session_manager.dart';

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

  getIt.registerLazySingleton<AppResetService>(() => AppResetService());
}

/// ==============================
/// Services
/// ==============================

void _registerServices() {
  getIt.registerLazySingleton<IntroService>(() => IntroService());

  getIt.registerLazySingleton<SessionManager>(
    () =>
        SessionManager(getIt<LocalStorageService>(), getIt<AppResetService>()),
  );

  getIt.registerLazySingleton<SplashService>(
    () => SplashService(getIt<SessionManager>()),
  );

  getIt.registerLazySingleton<ConnectivityService>(() => ConnectivityService());

  getIt.registerLazySingleton<AttachmentService>(() => AttachmentService());

  getIt.registerLazySingleton<AttachmentPickerService>(
    () => AttachmentPickerService(),
  );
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

  getIt.registerLazySingleton<AppointmentRemoteDataSource>(
    () => AppointmentRemoteDataSource(getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSource(getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSource(getIt<ApiClient>()),
  );

  getIt.registerLazySingleton<AvailabilityRemoteDataSource>(
        () => AvailabilityRemoteDataSource(
      getIt<ApiClient>(),
    ),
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

  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(getIt<ChatRemoteDataSource>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt<HomeRemoteDatasource>()),
  );

  getIt.registerLazySingleton<AppointmentRepository>(
    () => AppointmentRepositoryImpl(getIt<AppointmentRemoteDataSource>()),
  );

  getIt.registerLazySingleton<CategoryRepository>(
        () => CategoryRepositoryImpl(
      getIt<CategoryRemoteDataSource>(),
    ),
  );

  getIt.registerLazySingleton<AvailabilityRepository>(
        () => AvailabilityRepositoryImpl(
      getIt<AvailabilityRemoteDataSource>(),
    ),
  );
}
