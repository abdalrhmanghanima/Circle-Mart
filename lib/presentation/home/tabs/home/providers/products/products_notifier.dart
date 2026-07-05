import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/data/home/products/data_source/product_remote_data_source.dart';
import 'package:circle_mart_app/data/home/products/data_source/product_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/home/products/repository/product_repo_impl.dart';
import 'package:circle_mart_app/domain/home/products/repository/product_repo.dart';
import 'package:circle_mart_app/domain/home/products/use_case/get_products_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../domain/home/products/entity/product_entity.dart';

class ProductsNotifier extends AsyncNotifier<List<ProductEntity>> {
  List<ProductEntity> _allProducts = [];
  @override
  Future<List<ProductEntity>> build() async {
    final products = await ref.read(getProductsUseCaseProvider).call();
    _allProducts = products;
    return products;
  }

  void search(String query) {
    if (query.isEmpty) {
      state = AsyncData(_allProducts);
      return;
    }
    final filteredProducts = _allProducts.where((product) {
      return product.title.toLowerCase().contains(query.toLowerCase());
    }).toList();
    state = AsyncData(filteredProducts);
  }
}

final productsRemoteDataProvider = Provider<ProductRemoteDataSource>((ref) {
  return ProductRemoteDataSourceImpl(ref.read(dioProvider));
});
final productRepositoryProvider = Provider<ProductRepo>((ref) {
  return ProductRepoImpl(ref.read(productsRemoteDataProvider));
});
final getProductsUseCaseProvider = Provider<GetProductsUseCase>((ref) {
  return GetProductsUseCase(ref.read(productRepositoryProvider));
});
