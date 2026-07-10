import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomBottomNavigationContainer extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final String? assetName;
  final String totalPrice;
  final bool isLoading;
  const CustomBottomNavigationContainer({super.key, required this.onTap, required this.text, this.assetName, required this.totalPrice, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 69.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadiusDirectional.only(
          topStart: Radius.circular(24.r),
          topEnd: Radius.circular(24.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Text(
                    AppTranslate.total.tr(),
                    style: AppTextStyles().normalText(),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    totalPrice,
                    style: AppTextStyles()
                        .normalText(fontSize: 18)
                        .textColorBold(AppColors.black),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    AppTranslate.egp.tr(),
                    style: AppTextStyles().normalText(),
                  ),
                ],
              ),
            ),

            SizedBox(width: 16.w),

            SizedBox(
              height: 45.h,
              child: InkWell(
                borderRadius: BorderRadius.circular(12.r),
                onTap: onTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 8.w,right: 8.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (assetName != null) ...[
                          CustomSvgIcon(
                            assetName: assetName!,
                            width: 20.w,
                            height: 20.w,
                          ),
                          SizedBox(width: 8.w),
                        ],
                        isLoading? CustomLoading():
                        Text(
                          text,
                          style: AppTextStyles()
                              .normalText(fontSize: 14.sp)
                              .textColorNormal(AppColors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
