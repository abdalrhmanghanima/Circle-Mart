
import 'package:circle_mart_app/domain/home/products/repository/product_repo.dart';

import '../entity/product_entity.dart';

class GetLatestProductsUseCase {
  final ProductRepo repository;

  GetLatestProductsUseCase(this.repository);

  Future<List<ProductEntity>> call() {
    return repository.getLatestProducts();
  }
}