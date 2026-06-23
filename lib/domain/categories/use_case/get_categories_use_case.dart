import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:circle_mart_app/domain/categories/repository/get_categories_repo.dart';

class GetCategoriesUseCase {
  final GetCategoriesRepo repository;

  GetCategoriesUseCase(this.repository);

  Future<List<CategoryEntity>> call() {
    return repository.getCategories();
  }
}