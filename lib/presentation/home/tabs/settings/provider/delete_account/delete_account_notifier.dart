import 'dart:async';

import 'package:circle_mart_app/domain/auth/use_case/delete_account_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeleteAccountNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> deleteAccount() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref.read(deleteAccountUseCaseProvider).call();
    });
  }
}
final deleteAccountUseCaseProvider =
Provider((ref) {
  return DeleteAccountUseCase(
    ref.read(authRepoProvider),
  );
});