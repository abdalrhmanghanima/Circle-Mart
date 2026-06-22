import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../../domain/home/entity/product/product_entity.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/product_details/screen/product_details_screen.dart';
import 'package:flutter/material.dart';

class CustomProductCard extends StatelessWidget {
  final ProductEntity product;

  const CustomProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return InkWell(
          onTap: () {
            NavigatorHandler.push(ProductDetailsScreen(product: product));
          },
          child: Container(
            width: 168.w,
            decoration: BoxDecoration(
              color: AppColors.backgroundGray,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 16.h),
                      child: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CustomAssetImage(
                            assetName: product.image,
                            height: 90.h,
                            width: 136.w,
                          ),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      start: 8.w,
                      top: 8.h,
                      child: Container(
                        width: 32.w,
                        height: 32.w,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: IconButton(
                          onPressed: () {
                            //add to favourite
                          },
                          icon: CustomSvgIcon(
                            assetName: AppIcons.favouriteGray,
                            width: 18.w,
                            height: 16.h,
                          ),
                        ),
                      ),
                    ),
                    product.discount == null
                        ? SizedBox.shrink()
                        : PositionedDirectional(
                            end: 8.w,
                            top: 15.h,
                            child: Container(
                              width: 33.w,
                              height: 19.h,
                              decoration: BoxDecoration(
                                color: AppColors.red,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  "${product.discount?.toInt()} %",
                                  style: AppTextStyles()
                                      .normalText(fontSize: 10.sp)
                                      .textColorBold(AppColors.white),
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
                SizedBox(height: 8.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles().normalText(),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Row(
                    children: [
                      Text(
                        "${product.price.toInt()}",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles()
                            .normalText(fontSize: 16)
                            .textColorBold(AppColors.black),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        AppTranslate.egp.tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles()
                            .normalText(fontSize: 10)
                            .textColorNormal(AppColors.black),
                      ),
                      SizedBox(width: 8.w),
                      product.priceBeforeDisc == null
                          ? SizedBox.shrink()
                          : Text(
                              "${product.priceBeforeDisc?.toInt()}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles()
                                  .normalText(
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: 12,
                                  )
                                  .textColorNormal(AppColors.gray),
                            ),
                      SizedBox(width: 4.w),
                      product.priceBeforeDisc == null
                          ? SizedBox.shrink()
                          : Text(
                        AppTranslate.egp.tr(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles()
                                  .normalText(
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: 10,
                                  )
                                  .textColorNormal(AppColors.gray),
                            ),
                      Spacer(),
                      Container(
                        width: 32.w,
                        height: 32.w,
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: IconButton(
                          onPressed: () {
                            NavigatorHandler.push(ProductDetailsScreen(product: product));
                          },
                          icon: CustomSvgIcon(
                            assetName: AppIcons.addToCart,
                            width: 12.w,
                            height: 12.w,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
