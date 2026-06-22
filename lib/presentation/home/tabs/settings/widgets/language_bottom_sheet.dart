import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/language/language_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../components/custom_button/custom_button.dart';

class LanguageBottomSheet extends ConsumerStatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  LanguageBottomSheetState createState() => LanguageBottomSheetState();
}

class LanguageBottomSheetState extends ConsumerState<LanguageBottomSheet> {
  final languages = [AppTranslate.arabic.tr(), AppTranslate.english.tr()];
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(languageProvider.notifier).state =
          context.locale.languageCode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedLanguage = ref.watch(languageProvider);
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppTranslate.language.tr(),
                      style: AppTextStyles()
                          .normalText(fontSize: 18)
                          .textColorBold(AppColors.black),
                    ),
                    InkWell(
                      onTap: () => NavigatorHandler.pop(),
                      child: CustomSvgIcon(
                        assetName: AppIcons.cancel,
                        width: 24.w,
                        height: 24.w,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                InkWell(
                  onTap: () =>
                  ref.read(languageProvider.notifier).state = 'ar',
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 16.w,
                        height: 16.w,
                        decoration: BoxDecoration(
                          color: selectedLanguage == 'ar'
                              ? AppColors.red
                              : AppColors.white,
                          border: Border.all(color: AppColors.red),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        AppTranslate.arabic.tr(),
                        style: AppTextStyles().normalText(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30.h),
                InkWell(
                  onTap: () =>
                  ref.read(languageProvider.notifier).state = 'en',
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 16.w,
                        height: 16.w,
                        decoration: BoxDecoration(
                          color: selectedLanguage == 'en'
                              ? AppColors.red
                              : AppColors.white,
                          border: Border.all(color: AppColors.red),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        AppTranslate.english.tr(),
                        style: AppTextStyles().normalText(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25.h),
                CustomButton(
                  bg: AppColors.red,
                  title: AppTranslate.confirm.tr(),
                  onTap: () async {
                    final selectedLanguage = ref.read(languageProvider);

                    await context.setLocale(Locale(selectedLanguage!));

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
