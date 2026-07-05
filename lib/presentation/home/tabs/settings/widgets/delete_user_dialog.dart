import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/presentation/components/custom_button/custom_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DeleteUserDialog extends StatelessWidget {
  const DeleteUserDialog({super.key});
  static Future<bool?> show(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (_) => DeleteUserDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        width: 351.w,
        height: 185.h,
        padding: EdgeInsetsDirectional.only(
          top: 24.r,
          bottom: 24.h,
          start: 24.w,
          end: 24.w,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(36.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppTranslate.deleteAccountConfirmation.tr(),
              style: AppTextStyles()
                  .normalText(fontSize: 15.sp)
                  .textColorNormal(AppColors.red),
              textAlign: TextAlign.center,
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    fontSize: 10.sp,
                    bg: AppColors.red,
                    title: AppTranslate.deleteAccount.tr(),
                    onTap: () {
                      Navigator.pop(context, true);
                    },
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    bg: AppColors.backgroundGray,
                    fontColor: AppColors.black,
                    title: AppTranslate.cancel.tr(),
                    onTap: () {
                      Navigator.pop(context, false);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
