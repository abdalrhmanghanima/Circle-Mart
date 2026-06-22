import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomHomeRow extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  const CustomHomeRow({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.locale.languageCode == "en";
    return Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Text(
              text,
              style: AppTextStyles()
                  .normalText(fontSize: 18)
                  .textColorBold(AppColors.black),
            ),
            Spacer(),
            Text(
              AppTranslate.viewAll.tr(),
              style: AppTextStyles()
                  .normalText(fontSize: 12)
                  .textColorNormal(AppColors.red),
            ),
            SizedBox(width: 4.w),
            Transform.flip(
              flipX: isEnglish ? true : false,
              child: CustomSvgIcon(
                assetName: AppIcons.arrowLeftRed,
                width: 4.w,
                height: 7.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
