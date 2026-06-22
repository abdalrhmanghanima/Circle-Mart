import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedSubCategoryProvider =
StateProvider<CategoryEntity?>(
      (ref) => null,
);