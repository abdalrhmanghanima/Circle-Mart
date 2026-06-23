import 'package:circle_mart_app/domain/home/slider/entity/slider_entity.dart';

abstract class SliderRepo{
  Future<List<SliderEntity>> getSlider();
}