import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class VerifyOtpUseCase{
  final AuthRepo authRepo;
  VerifyOtpUseCase(this.authRepo);
  Future<void> call({
    required String verificationId,
    required String code,
  }){
    return authRepo.verifyOtp(verificationId: verificationId, code: code);
  }
}