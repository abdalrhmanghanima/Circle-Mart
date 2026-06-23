import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/login/provider/login_provider.dart';
import 'package:circle_mart_app/presentation/auth/login/widgets/custom_text_form_field.dart';
import 'package:circle_mart_app/presentation/auth/login/widgets/otp_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/screens/sign_up_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_button/custom_button.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/custom_app_bar/custom_app_bar.dart';

class LogInScreen extends ConsumerStatefulWidget {
  const LogInScreen({super.key});

  @override
  ConsumerState<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends ConsumerState<LogInScreen> {
  final TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String countryName = (AppTranslate.country).tr();
  String countryFlag = '🇪🇬';

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CustomSvgIcon(
                    assetName: AppIcons.closedLogo,
                    height: 37.h,
                    width: 62.w,
                  ),
                ),
                SizedBox(height: 22.h),
                Center(
                  child: CustomSvgIcon(
                    assetName: AppIcons.circleTextLogo,
                    height: 60.h,
                    width: 135.w,
                  ),
                ),
                SizedBox(height: 64.h),
                Text(
                  (AppTranslate.welcome).tr(),
                  style: AppTextStyles()
                      .normalText(fontSize: 28)
                      .textColorBold(AppColors.gray),
                ),
                Text(
                  (AppTranslate.loginSubtitle).tr(),
                  style: AppTextStyles().normalText().textColorNormal(
                    AppColors.gray,
                  ),
                ),
                SizedBox(height: 25.h),
                Container(
                  height: 65,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightGray),
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.lightGray,
                  ),
                  child: Row(
                    children: [
                      const Text('🇪🇬', style: TextStyle(fontSize: 30)),
                      SizedBox(width: 8.w),
                      Text(
                        AppTranslate.country.tr(),
                        style: AppTextStyles().normalText(),
                      ),
                      const Spacer(),
                      SvgPicture.asset(AppIcons.arrowDown),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: phoneController,
                  readOnly: false,
                  hintText: (AppTranslate.phoneNumber).tr(),
                  textAlign: TextAlign.start,
                  prefixIcon: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 15,
                      top: 10,
                      bottom: 10,
                      end: 8,
                    ),
                    child: SvgPicture.asset(AppIcons.phone),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return (AppTranslate.phoneRequired).tr();
                    }

                    if (!RegExp(r'^\d+$').hasMatch(value)) {
                      return (AppTranslate.phoneNumbersOnly).tr();
                    }

                    if (value.length < 10) {
                      return (AppTranslate.invalidPhone).tr();
                    }

                    return null;
                  },
                ),
                SizedBox(height: 24.h),
                CustomButton(
                  onTap: () async {
                    if (!formKey.currentState!.validate()) return;

                    await ref
                        .read(loginProvider.notifier)
                        .login(phone: phoneController.text);

                    final loginState = ref.read(loginProvider);

                    loginState.whenOrNull(
                      data: (data) {
                        if (data?.code == 422) {
                          NavigatorHandler.push(
                            SignUpScreen(
                              phoneController.text,
                              '+20',
                            ),
                          );
                        } else {
                          showOtpBottomSheet(context, phone: phoneController.text,);
                        }
                      },
                    );
                  },
                  bg: AppColors.red,
                  title: (AppTranslate.login).tr(),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 95.h,
        child: Align(
          alignment: AlignmentDirectional.bottomEnd,
          child: CustomSvgIcon(
            assetName: isArabic ? AppIcons.cutLogoGray : AppIcons.cutLogoGrayEn,
            height: 95.h,
            width: 124.w,
          ),
        ),
      ),
    );
  }
}
