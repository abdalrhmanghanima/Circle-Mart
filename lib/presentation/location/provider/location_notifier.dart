import 'package:circle_mart_app/data/location/data_source/location_data_source.dart';
import 'package:circle_mart_app/data/location/data_source/location_data_source_impl.dart';
import 'package:circle_mart_app/data/location/repository/location_repo_impl.dart';
import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/domain/location/repository/location_repository.dart';
import 'package:circle_mart_app/domain/location/use_case/get_address_use_case.dart';
import 'package:circle_mart_app/domain/location/use_case/get_current_location_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocationNotifier extends AsyncNotifier<LocationEntity?> {
  @override
  Future<LocationEntity?> build() async {
    return null;
  }

  Future<void> getCurrentLocation() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return ref.read(getCurrentLocationUseCaseProvider).call();
    });
  }

  Future<void> updateAddress({required double lat, required double lng}) async {
    state = await AsyncValue.guard(() {
      return ref.read(getAddressUseCaseProvider).call(lat: lat, lng: lng);
    });
  }
}

final locationDataSourceProvider = Provider<LocationDataSource>((ref) {
  return LocationDataSourceImpl();
});
final locationRepositoryProvider = Provider<LocationRepository>((ref) {
  return LocationRepositoryImpl(ref.read(locationDataSourceProvider));
});
final getAddressUseCaseProvider = Provider<GetAddressUseCase>((ref) {
  return GetAddressUseCase(ref.read(locationRepositoryProvider));
});
final getCurrentLocationUseCaseProvider = Provider<GetCurrentLocationUseCase>((
  ref,
) {
  return GetCurrentLocationUseCase(ref.read(locationRepositoryProvider));
});
