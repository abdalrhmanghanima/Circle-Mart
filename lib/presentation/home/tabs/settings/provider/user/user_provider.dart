import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userProvider =
StateNotifierProvider<UserNotifier, UserModel?>(
      (ref) => UserNotifier(),
);