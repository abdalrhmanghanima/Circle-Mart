import 'package:circle_mart_app/domain/auth/entity/city_response_entity.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/get_city/get_cities_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getCitiesProvider = AsyncNotifierProvider<GetCitiesNotifier,CitiesResponseEntity>(
  GetCitiesNotifier.new
);