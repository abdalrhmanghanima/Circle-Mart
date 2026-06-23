import '../entity/product_entity.dart';
abstract class ProductRepo {
  Future<List<ProductEntity>> getProducts();
  Future<List<ProductEntity>> getLatestProducts();
}