import 'package:circle_mart_app/domain/home/slider/entity/slider_entity.dart';
import 'package:circle_mart_app/domain/home/slider/repository/slider_repo.dart';

class GetSliderUseCase{
  final SliderRepo sliderRepo;
  GetSliderUseCase(this.sliderRepo);
  Future<List<SliderEntity>>call(){
    return sliderRepo.getSlider();
  }
}