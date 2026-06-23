import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final registerProvider = AsyncNotifierProvider<RegisterNotifier,RegisterEntity?>(
  RegisterNotifier.new,
);