import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';

class SendOtpUseCase{
  final AuthRepo authRepo;
  SendOtpUseCase(this.authRepo);
  Future<void> call({
    required String phone,
    required void Function(String verificationId) onCodeSent,
  }){
    return authRepo.sendOtp(phone: phone, onCodeSent: onCodeSent);
  }
}