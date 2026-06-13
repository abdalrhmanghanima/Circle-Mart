import 'dart:async';
import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:circle_mart_app/presentation/root.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpBottomSheet extends StatefulWidget {
  final String phone;

  const OtpBottomSheet({super.key, required this.phone});

  @override
  State<OtpBottomSheet> createState() => _OtpBottomSheetState();
}

class _OtpBottomSheetState extends State<OtpBottomSheet> {
  final TextEditingController otpController = TextEditingController();

  int seconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        timer?.cancel();
      }
    });
  }

  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');

    return '$minutes:$secs';
  }

  @override
  void dispose() {
    timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: 24,
          end: 24,
          top: 40,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AppImages.otpImg,
              height: 180,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 16),
            Text(
              "من فضلك ادخل رمز التحقق المرسل الي رقم الجوال \n${widget.phone}",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Center(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Pinput(
                  length: 5,
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  autofocus: true,
                  defaultPinTheme: PinTheme(
                    width: 55,
                    height: 70,
                    textStyle: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: AppColors.red,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.lightGray,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    width: 55,
                    height: 70,
                    textStyle: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: AppColors.red,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.red,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  submittedPinTheme: PinTheme(
                    width: 55,
                    height: 70,
                    textStyle: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: AppColors.red,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.lightGray,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  separatorBuilder: (_) => const SizedBox(width: 10),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 16,
                end: 16,
                top: 20,
              ),
              child: Row(
                textDirection: Directionality.of(context),
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "اعادة ارسال الرمز",
                    style: TextStyle(
                      color: AppColors.red,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(formatTime(seconds)),
                ],
              ),
            ),
            SizedBox(height: 30),
            CustomButton(
              text: "تأكيد",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Root(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
