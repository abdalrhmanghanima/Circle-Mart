import 'package:circle_mart_app/data/home/slider/data_source/slider_remote_data_source.dart';
import 'package:circle_mart_app/domain/home/slider/entity/slider_entity.dart';
import 'package:circle_mart_app/domain/home/slider/repository/slider_repo.dart';

class SliderRepoImpl implements SliderRepo{
  final SliderRemoteDataSource remoteDataSource;
  SliderRepoImpl(this.remoteDataSource);
  @override
  Future<List<SliderEntity>> getSlider() {
    return remoteDataSource.getSlider();
  }
}