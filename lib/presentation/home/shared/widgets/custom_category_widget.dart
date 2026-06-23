import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/domain/categories/entity/categories_entity.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:flutter/material.dart';

class CustomCategoryWidget extends StatelessWidget {
  final double? imageHeight;
  final double? imageWidth;
  final Color? containerColor;
  final Color? imageColor;
  final Color? textColor;
  final Border? border;
  final EdgeInsetsGeometry? margin;
  final void Function() onTap;
  final CategoryEntity category;

  const CustomCategoryWidget({
    super.key,
    this.containerColor,
    this.imageColor,
    this.textColor,
    this.border,
    this.margin,
    this.imageHeight,
    this.imageWidth, required this.onTap, required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin:
            margin ??
            EdgeInsetsDirectional.only(
              end: 8.w,
              start: 16.w,
              bottom: 4.h,
              top: 8.h,
            ),
        height: 110.h,
        width: Dimens.width,
        decoration: BoxDecoration(
          color: containerColor ?? AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: border,
        ),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: imageColor ?? AppColors.backgroundGray,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
                ),
                child: Center(
                  child: CustomNetworkImage(
                    url: category.image,
                    boxFit: BoxFit.contain,
                    width: imageWidth ?? 48.w,
                    height: imageHeight ?? 48.w,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                width: Dimens.width,
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  color: textColor ?? AppColors.white,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(8.r),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  category.title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles()
                      .normalText(fontSize: 12.sp)
                      .textColorNormal(AppColors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
