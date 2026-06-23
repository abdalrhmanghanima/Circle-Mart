import 'package:circle_mart_app/domain/home/slider/entity/slider_entity.dart';
import 'package:circle_mart_app/presentation/home/tabs/home/providers/slider/slider_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final sliderProvider = AsyncNotifierProvider<SliderNotifier,List<SliderEntity>>(
  SliderNotifier.new
);