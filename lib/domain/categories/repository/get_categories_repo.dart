import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
abstract class GetCategoriesRepo{
  Future<List<CategoryEntity>>getCategories();

}