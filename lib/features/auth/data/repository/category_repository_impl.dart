import '../datasource/category_remote_datasource.dart';
import '../models/category_model.dart';
import 'category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl(this._remoteDataSource);

  final CategoryRemoteDataSource _remoteDataSource;

  @override
  Future<List<CategoryModel>> getCategories() {
    return _remoteDataSource.getCategories();
  }
}
