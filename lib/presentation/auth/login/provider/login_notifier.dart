import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/domain/auth/use_case/login_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginNotifier extends AsyncNotifier<LoginEntity?> {
  @override
  Future<LoginEntity?> build() async {
    return null;
  }

  Future<bool> login({required String phone}) async {
    try {
      state = const AsyncLoading();

      final result = await ref.read(loginUseCaseProvider)(
        phoneCode: '+20',
        phone: phone,
      );

      state = AsyncData(result);

      if (result.code == 200 || result.code == 201) {
        await PrefHelper.setString(
          PrefHelper.tokenKey,
          result.token!,
        );

        await PrefHelper.saveUser(
          result.user as UserModel,
        );
        ref.read(userProvider.notifier).refresh();

        return true;
      }

      return false;
    } catch (e, stack) {
      state = AsyncError(e, stack);
      rethrow;
    }
  }
}

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.read(authRepoProvider));
});
