import 'package:circle_mart_app/data/categories/data_source/get_categories_remote_data_source.dart';
import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:circle_mart_app/domain/categories/repository/get_categories_repo.dart';

class GetCategoriesRepoImpl implements GetCategoriesRepo {
  final GetCategoriesRemoteDataSource remoteDataSource;
  GetCategoriesRepoImpl(this.remoteDataSource);
  @override
  Future<List<CategoryEntity>> getCategories() {
    return remoteDataSource.getCategories();
  }
}
