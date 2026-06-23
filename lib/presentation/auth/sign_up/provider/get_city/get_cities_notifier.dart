import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';
import 'package:circle_mart_app/domain/auth/use_case/get_cities_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetCitiesNotifier extends AsyncNotifier<CitiesResponseEntity>{

  @override
  Future<CitiesResponseEntity> build()async {
    return await ref.read(getCitiesUseCaseProvider).call();
  }
  Future<void> getCities()async{
    try {
      state = const AsyncLoading();
      final result =await ref.read(getCitiesUseCaseProvider).call();
      state = AsyncData(result);
    }catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}

final getCitiesUseCaseProvider = Provider<GetCitiesUseCase>((ref){
  return GetCitiesUseCase(ref.read(authRepoProvider));
});