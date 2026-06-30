import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/presentation/location/provider/location_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final locationProvider = AsyncNotifierProvider<LocationNotifier,LocationEntity?>(
  LocationNotifier.new
);

final selectedLocationProvider = StateProvider<LocationEntity?>((ref)=>null);