import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';

import '../../data/models/dashboard_model.dart';
import '../../data/repository/home_repository.dart';

/// Repository
final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return getIt<HomeRepository>();
});

/// Dashboard Provider
final homeProvider = AsyncNotifierProvider<HomeNotifier, DashboardModel>(
  HomeNotifier.new,
);

class HomeNotifier extends AsyncNotifier<DashboardModel> {
  late final HomeRepository _repository;

  @override
  Future<DashboardModel> build() async {
    _repository = ref.read(homeRepositoryProvider);

    return _repository.getDashboard();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() => _repository.getDashboard());
  }
}
