import 'package:circle_mart_app/domain/auth/use_case/send_otp_use_case.dart';
import 'package:circle_mart_app/domain/auth/use_case/verify_otp_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpNotifier extends AsyncNotifier<void> {
  String? verificationId;

  @override
  Future<void> build() async {}

  Future<void> sendOtp({
    required String phone,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await ref.read(sendOtpUseCaseProvider).call(
        phone: phone,
        onCodeSent: (id) {
          verificationId = id;
        },
      );
    });
  }

  Future<void> verifyOtp({
    required String code,
  }) async {
    if (verificationId == null) {
      throw Exception('Verification ID is null');
    }

    try {
      state = const AsyncLoading();

      await ref.read(verifyOtpUseCaseProvider).call(
        verificationId: verificationId!,
        code: code,
      );

      state = const AsyncData(null);
    } catch (e, stack) {
      state = AsyncError(e, stack);
      rethrow;
    }
  }
}
final sendOtpUseCaseProvider = Provider<SendOtpUseCase>((ref) {
  return SendOtpUseCase(
    ref.read(authRepoProvider),
  );
});

final verifyOtpUseCaseProvider = Provider<VerifyOtpUseCase>((ref) {
  return VerifyOtpUseCase(
    ref.read(authRepoProvider),
  );
});

final otpNotifierProvider =
AsyncNotifierProvider<OtpNotifier, void>(
  OtpNotifier.new,
);