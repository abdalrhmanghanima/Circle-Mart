import 'dart:async';
import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/screens/sign_up_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../../components/custom_button/custom_button.dart';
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
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: Dimens.width,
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
                  CustomAssetImage(
                    assetName: AppImages.otpImg,
                    boxFit: BoxFit.contain,
                    width: 225.w,
                    height: 150.h,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    AppTranslate.verificationMessage.tr(
                      args: [widget.phone],
                    ),                    style: AppTextStyles()
                        .normalText(fontSize: 18)
                        .textColorNormal(AppColors.black),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  Center(
                    child: Pinput(
                      length: 5,
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      autofocus: true,
                      defaultPinTheme: PinTheme(
                        width: 55.w,
                        height: 70.h,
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
                        width: 55.w,
                        height: 70.h,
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
                          (AppTranslate.resendCode).tr(),
                          style: AppTextStyles().normalText().textColorNormal(
                            AppColors.red,
                          ),
                        ),
                        Text(
                          formatTime(seconds),
                          style: AppTextStyles().normalText(),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  CustomButton(
                    title: (AppTranslate.confirm).tr(),
                     onTap: () {
                      NavigatorHandler.push(SignUpScreen());
                    },
                    bg: AppColors.red,
                  ),
                  SizedBox(height: 36.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
