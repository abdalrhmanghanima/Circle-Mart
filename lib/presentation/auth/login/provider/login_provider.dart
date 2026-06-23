import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/presentation/auth/login/provider/login_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loginProvider = AsyncNotifierProvider<LoginNotifier,LoginEntity?>(
  LoginNotifier.new
);