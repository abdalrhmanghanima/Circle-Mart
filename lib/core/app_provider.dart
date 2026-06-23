import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<DioClient>((ref) {
  return DioClient();
});