import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/domain/auth/use_case/login_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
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
      return result.code==200|| result.code==201;
    } catch (e, stack) {
      state = AsyncError(e, stack);
      rethrow;
    }
  }
}

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.read(authRepoProvider));
});
