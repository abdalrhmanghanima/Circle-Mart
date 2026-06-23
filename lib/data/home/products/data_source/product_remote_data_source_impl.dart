import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:circle_mart_app/data/home/products/data_source/product_remote_data_source.dart';
import 'package:circle_mart_app/data/home/products/model/product_model.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource{
  final DioClient dioClient;
  ProductRemoteDataSourceImpl(this.dioClient);
  @override
  Future<List<ProductModel>> getProducts() async{
    final response = await dioClient.get(AppUrls.products);
    final product = (response.data['data'] as List).map((e)=>
        ProductModel.fromJson(e)).toList();
    return product;
  }
  @override
  Future<List<ProductModel>> getLatestProducts()async {
   final response = await dioClient.get(AppUrls.latestProducts);
   final latestProducts = (response.data['data'] as List).map((e)=>
       ProductModel.fromJson(e)).toList();
   return latestProducts;
  }
}