import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:circle_mart_app/presentation/home/tabs/categories/provider/get_category_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getCategoriesProvider = AsyncNotifierProvider<GetCategoryNotifier,List<CategoryEntity>>(
  GetCategoryNotifier.new
);