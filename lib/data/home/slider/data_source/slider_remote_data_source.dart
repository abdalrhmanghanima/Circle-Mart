import 'package:circle_mart_app/data/home/slider/model/slider_model.dart';

abstract class SliderRemoteDataSource{
  Future<List<SliderModel>> getSlider();
}