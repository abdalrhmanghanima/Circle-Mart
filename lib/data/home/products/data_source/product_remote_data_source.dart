import 'package:circle_mart_app/data/home/products/model/product_model.dart';
abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<List<ProductModel>> getLatestProducts();
}