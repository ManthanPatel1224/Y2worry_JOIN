import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../data/models/category_model.dart';
import '../../data/repository/category_repository.dart';

/// ==================================================
/// Repository Provider
/// ==================================================

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return getIt<CategoryRepository>();
});

/// ==================================================
/// Category Provider
/// ==================================================

final categoryProvider =
    AsyncNotifierProvider<CategoryNotifier, List<CategoryModel>>(
      CategoryNotifier.new,
    );

/// ==================================================
/// Category Notifier
/// ==================================================

class CategoryNotifier extends AsyncNotifier<List<CategoryModel>> {
  CategoryRepository get _repository => ref.read(categoryRepositoryProvider);

  @override
  Future<List<CategoryModel>> build() async {
    return _repository.getCategories();
  }

  /// --------------------------------------------------
  /// Refresh Categories
  /// --------------------------------------------------

  Future<void> refresh() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() => _repository.getCategories());
  }
}
