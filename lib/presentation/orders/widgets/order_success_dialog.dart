import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_gifs.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrderSuccessDialog extends StatelessWidget {
  const OrderSuccessDialog({super.key});
  static Future<void> show(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const OrderSuccessDialog(),
    );
    await Future.delayed(const Duration(seconds: 2));
    if (!context.mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        width: 351.w,
        padding: EdgeInsets.all(24.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(36.r),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 24.w,right: 24.w,top: 36.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomAssetImage(assetName: AppGifs.successTick,
              width: 303.w,
                height: 203.h,
              ),
              SizedBox(height: 24.h),
              Text(AppTranslate.orderSentSuccessfully.tr(),
                style: AppTextStyles().normalText(fontSize: 16.sp).textColorNormal(AppColors.gray),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
