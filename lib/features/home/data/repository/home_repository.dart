import '../datasource/home_remote_datasource.dart';
import '../models/dashboard_model.dart';

class HomeRepository {
  HomeRepository(this._remoteDatasource);

  final HomeRemoteDatasource _remoteDatasource;

  Future<DashboardModel> getDashboard() async {
    return await _remoteDatasource.getDashboard();
  }
}
