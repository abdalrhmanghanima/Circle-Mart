import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/CustomSvgIcon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../core/dimens/dimens.dart';
import '../../auth/login/widgets/custom_button.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  bool isArabicSelected = false;
  bool isEnglishSelected = false;
  String selectedLanguage = '';
  void selectArabic() {
    setState(() {
      isArabicSelected = true;
      isEnglishSelected = false;
      selectedLanguage = 'ar';
    });
  }

  void selectEnglish() {
    setState(() {
      isArabicSelected = false;
      isEnglishSelected = true;
      selectedLanguage = 'en';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: Dimens.width,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 24,
              end: 24,
              top: 24,
              bottom: 10,
            ),
            child: Column(
              children: [
                Row(
                  textDirection: Directionality.of(context),
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppTranslate.language.tr(),
                      style: AppTextStyles().normalText(fontSize: 18).textColorBold(AppColors.black),
                    ),
                    InkWell(
                        onTap: () => NavigatorHandler.pop(),
                        child: CustomSvgIcon(assetName: AppIcons.cancel))
                  ],
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: selectArabic,
                      child: Container(
                        width: 25.w,
                        height: 25.w,
                        decoration: BoxDecoration(
                          color: isArabicSelected ? AppColors.red : Colors.white,
                          border: Border.all(color: AppColors.red),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                     SizedBox(width: 10.w),
                     Text(
                      AppTranslate.arabic.tr(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: selectEnglish,
                      child: Container(
                        width: 25.w,
                        height: 25.w,
                        decoration: BoxDecoration(
                          color: isEnglishSelected ? AppColors.red : Colors.white,
                          border: Border.all(color: AppColors.red),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                     SizedBox(width: 10.w),
                     Text(
                      AppTranslate.english.tr(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25.h),
                CustomButton(
                  text:   AppTranslate.confirm.tr(),
                  onPressed: () {
                    Navigator.pop(context, selectedLanguage);
                  },
                ),
                SizedBox(height: 16,)
              ],
            ),
          ),
        ),
      ],
    );
  }
}
