import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:circle_mart_app/data/home/slider/data_source/slider_remote_data_source.dart';
import 'package:circle_mart_app/data/home/slider/model/slider_model.dart';

class SliderRemoteDataSourceImpl implements SliderRemoteDataSource {
  final DioClient dioClient;
  SliderRemoteDataSourceImpl(this.dioClient);
  @override
  Future<List<SliderModel>> getSlider() async {
    final response = await dioClient.get(AppUrls.slider);
    final sliders = (response.data['data']['slider'] as List)
        .map((e) => SliderModel.fromJson(e))
        .toList();
    return sliders;
  }
}
