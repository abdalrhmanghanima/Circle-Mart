import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/auth/login/provider/login_provider.dart';
import 'package:circle_mart_app/presentation/auth/login/provider/otp_timer_provider/otp_timer_provider.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/screens/sign_up_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:easy_localization/easy_localization.dart' as ez;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import '../../../components/custom_button/custom_button.dart';
import '../../../home/screens/home_screen.dart';
import '../../otp/otp_provider.dart';

Future<void> showOtpBottomSheet(BuildContext context, {required String phone}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => OtpBottomSheet(phone: phone),
  );
}

String formatTime(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final secs = (seconds % 60).toString().padLeft(2, '0');

  return '$minutes:$secs';
}

class OtpBottomSheet extends ConsumerStatefulWidget {
  final String phone;

  const OtpBottomSheet({super.key, required this.phone});

  @override
  ConsumerState<OtpBottomSheet> createState() => _OtpBottomSheetState();
}

class _OtpBottomSheetState extends ConsumerState<OtpBottomSheet> {
  final TextEditingController otpController = TextEditingController();
  String? otpError;
  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final seconds = ref.watch(otpTimerProvider);
    final otpState = ref.watch(otpNotifierProvider);
    final loginState = ref.watch(loginProvider);
    final isLoading = otpState.isLoading || loginState.isLoading;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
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
                padding: EdgeInsetsDirectional.only(
                  start: 24.w,
                  end: 24.w,
                  top: 40.h,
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
                      AppTranslate.verificationMessage.tr(args: [widget.phone]),
                      style: AppTextStyles()
                          .normalText(fontSize: 18)
                          .textColorNormal(AppColors.black),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 16.h),

                    Center(
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Pinput(
                          length: 6,
                          controller: otpController,
                          keyboardType: TextInputType.number,
                          autofocus: true,
                          onChanged: (_) {
                            if (otpError != null) {
                              setState(() {
                                otpError = null;
                              });
                            }
                          },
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
                          separatorBuilder: (_) => const SizedBox(width: 10),
                        ),
                      ),
                    ),
                    if (otpError != null) ...[
                      SizedBox(height: 8.h),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          otpError!,
                          style: TextStyle(color: Colors.red, fontSize: 14.sp),
                        ),
                      ),
                    ],
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                        top: 20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: seconds == 0
                                ? () async {
                                    try {
                                      await ref
                                          .read(otpNotifierProvider.notifier)
                                          .sendOtp(phone: widget.phone);
                                      ref
                                          .read(otpTimerProvider.notifier)
                                          .restart();
                                    } catch (e) {
                                      if (!mounted) return;
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(content: Text(e.toString())),
                                      );
                                    }
                                  }
                                : null,
                            child: Text(
                              AppTranslate.resendCode.tr(),
                              style: seconds == 0
                                  ? AppTextStyles()
                                        .normalText()
                                        .textColorNormal(AppColors.red)
                                  : AppTextStyles()
                                        .normalText()
                                        .textColorNormal(AppColors.gray),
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
                      title: AppTranslate.confirm.tr(),
                      bg: AppColors.red,
                      isLoading: isLoading,
                      onTap:() async {
                              if (otpController.text.length != 6) return;

                              try {
                                final code = otpController.text.trim();

                                await ref
                                    .read(otpNotifierProvider.notifier)
                                    .verifyOtp(code: code);

                                if (!mounted) return;

                                final success = await ref
                                    .read(loginProvider.notifier)
                                    .login(phone: widget.phone);

                                if (!mounted) return;

                                NavigatorHandler.pop();

                                if (success) {
                                  NavigatorHandler.pushAndRemoveUntil(
                                    const HomeScreen(),
                                  );
                                } else {
                                  NavigatorHandler.push(
                                    SignUpScreen(widget.phone, '+20'),
                                  );
                                }
                              } catch (e) {
                                if (!mounted) return;

                                setState(() {
                                  otpError =
                                      "The verification code is incorrect.";
                                });
                              }
                            },
                    ),

                    SizedBox(height: 36.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
