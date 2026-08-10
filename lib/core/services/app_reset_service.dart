import '../../features/appointment/presentation/providers/appointment_provider.dart';
import '../../features/chat/presentation/providers/chat_provider.dart';
import '../../features/home/presentation/providers/home_provider.dart';
import '../state/app_provider_container.dart';

class AppResetService {
  const AppResetService();

  Future<void> resetSession() async {
    appProviderContainer.invalidate(homeProvider);

    appProviderContainer.invalidate(appointmentProvider);

    appProviderContainer.invalidate(chatProvider);

    // Future:
    // appProviderContainer.invalidate(profileProvider);
    // appProviderContainer.invalidate(notificationProvider);
  }

  Future<void> resetAll() async {
    await resetSession();
  }
}
