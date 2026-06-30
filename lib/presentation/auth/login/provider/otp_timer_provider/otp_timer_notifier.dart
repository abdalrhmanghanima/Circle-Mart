import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
class OtpTimerNotifier extends StateNotifier<int> {
  OtpTimerNotifier() : super(30) {
    startTimer();
  }

  Timer? _timer;

  void startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        if (state > 0) {
          state--;
        } else {
          _timer?.cancel();
        }
      },
    );
  }

  void restart() {
    state = 30;
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}