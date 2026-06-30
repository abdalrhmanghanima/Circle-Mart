import 'package:circle_mart_app/presentation/auth/login/provider/otp_timer_provider/otp_timer_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final otpTimerProvider =
StateNotifierProvider.autoDispose<OtpTimerNotifier, int>(
      (ref) => OtpTimerNotifier(),
);