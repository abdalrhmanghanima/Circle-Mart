import 'package:circle_mart_app/data/categories/model/category_model.dart';

abstract class GetCategoriesRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
}
