import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:circle_mart_app/data/favourites/data_source/favourites_remote_data_source.dart';
import 'package:circle_mart_app/data/favourites/model/favourites_response_model.dart';
import 'package:dio/dio.dart';

class FavouritesRemoteDataSourceImpl implements FavouriteRemoteDataSource {
  final DioClient dioClient;
  FavouritesRemoteDataSourceImpl(this.dioClient);
  @override
  Future<FavouriteResponseModel> getFavourites() async {
    final response = await dioClient.get(AppUrls.getFavourites);
    return FavouriteResponseModel.fromJson(response.data);
  }
  @override
  Future<void> toggleFavourites({required int productId}) async{
    final formData = FormData.fromMap({
      "product_id": productId
    });
    await dioClient.post(AppUrls.toggleFavourites,data: formData);
  }
}
