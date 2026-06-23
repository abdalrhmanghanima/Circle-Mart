import 'package:circle_mart_app/domain/auth/entity/login_entity.dart';
import 'package:circle_mart_app/domain/auth/use_case/login_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginNotifier extends AsyncNotifier<LoginEntity?> {
  @override
  Future<LoginEntity?> build() async {
    return null;
  }

  Future<void> login({required String phone}) async {
    try {
      state = const AsyncLoading();
      final result = await ref
          .read(loginUseCaseProvider)
          .call(phoneCode: '+20', phone: phone);
      state = AsyncData(result);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.read(authRepoProvider));
});
