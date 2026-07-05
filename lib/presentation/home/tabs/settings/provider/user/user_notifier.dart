import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserNotifier extends StateNotifier<UserModel?> {
  UserNotifier() : super(PrefHelper.getUser());

  void refresh() {
    state = PrefHelper.getUser();
  }
}