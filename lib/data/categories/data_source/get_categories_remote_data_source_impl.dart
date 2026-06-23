import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/categories/data_source/get_categories_remote_data_source.dart';
import 'package:circle_mart_app/data/categories/model/category_model.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';

 class GetCategoriesRemoteDataSourceImpl implements GetCategoriesRemoteDataSource {
   final DioClient dioClient;
   GetCategoriesRemoteDataSourceImpl(this.dioClient);
@override
  Future<List<CategoryModel>> getCategories() async{
   final response =  await dioClient.get(AppUrls.categories);
   final categories = (response.data['data'] as List)
       .map((e) => CategoryModel.fromJson(e))
       .toList();
   return categories;
}
 }
