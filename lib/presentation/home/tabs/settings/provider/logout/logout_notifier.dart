import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/domain/auth/use_case/logout_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LogoutNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<bool> logout() async {
    print("Logout Notifier");

    try {
      state = const AsyncLoading();

      final firebaseToken =
      PrefHelper.getString(PrefHelper.firebaseTokenKey);

      if (firebaseToken == null) {
        throw Exception("Firebase token not found");
      }

      print("Calling logout usecase");

      await ref.read(logoutUseCaseProvider).call(
        firebaseToken: firebaseToken,
      );

      print("Finished request");

      await FirebaseAuth.instance.signOut();

      await PrefHelper.remove(PrefHelper.tokenKey);
      await PrefHelper.remove(PrefHelper.userKey);
      await PrefHelper.remove(PrefHelper.firebaseTokenKey);
      ref.read(userProvider.notifier).refresh();

      state = const AsyncData(null);

      return true;
    } catch (e, stack) {
      state = AsyncError(e, stack);
      return false;
    }
  }
}
final logoutUseCaseProvider =
Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(
    ref.read(authRepoProvider),
  );
});