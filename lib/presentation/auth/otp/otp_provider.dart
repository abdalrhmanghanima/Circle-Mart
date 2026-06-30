import 'package:circle_mart_app/presentation/auth/otp/otp_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final otpNotifierProvider =
    AsyncNotifierProvider<OtpNotifier, void>(
  OtpNotifier.new,
);