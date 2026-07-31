import '../datasource/home_remote_datasource.dart';
import '../models/dashboard_model.dart';
import 'home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remoteDatasource);

  final HomeRemoteDatasource _remoteDatasource;

  @override
  Future<DashboardModel> getDashboard() {
    return _remoteDatasource.getDashboard();
  }
}
