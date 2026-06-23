import 'package:circle_mart_app/data/home/products/data_source/product_remote_data_source.dart';
import 'package:circle_mart_app/domain/home/products/repository/product_repo.dart';

import '../../../../domain/home/products/entity/product_entity.dart';

class ProductRepoImpl implements ProductRepo{
  final ProductRemoteDataSource productRemoteDataSource;
  ProductRepoImpl(this.productRemoteDataSource);
  @override
  Future<List<ProductEntity>> getProducts() {
    return productRemoteDataSource.getProducts();
  }
  @override
  Future<List<ProductEntity>> getLatestProducts() {
    return productRemoteDataSource.getLatestProducts();
  }
}