import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/data/home/slider/data_source/slider_remote_data_source.dart';
import 'package:circle_mart_app/data/home/slider/data_source/slider_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/home/slider/repository/slider_repo_impl.dart';
import 'package:circle_mart_app/domain/home/slider/entity/slider_entity.dart';
import 'package:circle_mart_app/domain/home/slider/repository/slider_repo.dart';
import 'package:circle_mart_app/domain/home/slider/use_case/get_slider_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SliderNotifier extends AsyncNotifier<List<SliderEntity>>{
  @override
  Future<List<SliderEntity>> build() async{
    return ref.watch(sliderUseCaseProvider).call();
  }
  Future<void> getSlider()async{
    state = await AsyncValue.guard((){
      return ref.read(sliderUseCaseProvider).call();
    });
  }
}
final sliderRemoteDataProvider = Provider<SliderRemoteDataSource>((ref){
  return SliderRemoteDataSourceImpl(ref.read(dioProvider));
});
final sliderRepoProvider = Provider<SliderRepo>((ref){
  return SliderRepoImpl(ref.read(sliderRemoteDataProvider));
});
final sliderUseCaseProvider = Provider<GetSliderUseCase>((ref){
  return GetSliderUseCase(ref.read(sliderRepoProvider));
});
