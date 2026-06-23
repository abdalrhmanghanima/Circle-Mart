import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/data/categories/data_source/get_categories_remote_data_source.dart';
import 'package:circle_mart_app/data/categories/data_source/get_categories_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/categories/repository/get_categories_repo_impl.dart';
import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:circle_mart_app/domain/categories/repository/get_categories_repo.dart';
import 'package:circle_mart_app/domain/categories/use_case/get_categories_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetCategoryNotifier extends AsyncNotifier<List<CategoryEntity>>{
  @override
  Future<List<CategoryEntity>> build() async{
   return ref.read(getCategoriesUseCaseProvider).call();
  }
  Future<void> getCategories()async{
      state= await AsyncValue.guard((){
        return ref.read(getCategoriesUseCaseProvider).call();
      });
  }
}
final categoriesRemoteDataProvider = Provider<GetCategoriesRemoteDataSource>((ref){
  return GetCategoriesRemoteDataSourceImpl(ref.read(dioProvider));
});
final categoriesRepoProvider = Provider<GetCategoriesRepo>((ref){
  return GetCategoriesRepoImpl(ref.read(categoriesRemoteDataProvider));
});
final getCategoriesUseCaseProvider = Provider<GetCategoriesUseCase>((ref){
  return GetCategoriesUseCase(ref.read(categoriesRepoProvider));
});