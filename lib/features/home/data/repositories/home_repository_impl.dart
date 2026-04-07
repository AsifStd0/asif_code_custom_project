import 'package:asif_codes_custom/features/home/data/datasources/home_local_datasource.dart';
import 'package:asif_codes_custom/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._localDataSource);

  final HomeLocalDataSource _localDataSource;

  @override
  Future<String> getWelcomeMessage() {
    return _localDataSource.fetchWelcomeMessage();
  }
}
