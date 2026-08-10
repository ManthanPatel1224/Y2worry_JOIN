import '../../../../core/constants/api_paths.dart';
import '../../../../core/network/client/api_client.dart';
import '../models/category_model.dart';

class CategoryService {
  CategoryService({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiClient.dio.get(ApiConstants.categories);

    final data = response.data;

    if (data is! Map<String, dynamic>) {
      throw Exception('Invalid categories response.');
    }

    if (data['success'] != true) {
      throw Exception(
        data['message']?.toString() ?? 'Failed to fetch categories.',
      );
    }

    final categoriesData = data['data'];

    if (categoriesData is! List) {
      throw Exception('Invalid categories data.');
    }

    return categoriesData
        .whereType<Map<String, dynamic>>()
        .map(CategoryModel.fromJson)
        .where((category) => category.active)
        .toList();
  }
}
