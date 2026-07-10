import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:circle_mart_app/presentation/favourites/provider/favourites_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/product_details/screen/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomProductCard extends ConsumerWidget {
  final ProductEntity product;

  const CustomProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavourite = ref.watch(
      favouritesProvider.select(
        (state) => state.value?.any((e) => e.id == product.id) ?? false,
      ),
    );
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
                      child: CustomNetworkImage(
                        url: product.image,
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
                        ref.read(favouritesProvider.notifier).toggle(product);
                      },
                      icon: CustomSvgIcon(
                        assetName: isFavourite
                            ? AppIcons.favouriteRed
                            : AppIcons.favouriteGray,
                        width: 18.w,
                        height: 16.h,
                      ),
                    ),
                  ),
                ),
                product.isOffer == false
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
                              "${product.offerValue.toInt()} %",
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
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles().normalText(),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 6.h),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              "${product.price.toInt()} ${AppTranslate.egp.tr()}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles()
                                  .normalText(fontSize: 16)
                                  .textColorBold(AppColors.black),
                            ),
                          ),

                          if (product.isOffer) ...[
                            SizedBox(width: 6.w),
                            Flexible(
                              child: Text(
                                "${product.oldPrice.toInt()} ${AppTranslate.egp.tr()}",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles()
                                    .normalText(
                                      fontSize: 12,
                                      decoration: TextDecoration.lineThrough,
                                    )
                                    .textColorNormal(AppColors.gray),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    SizedBox(width: 8.w),

                    SizedBox(
                      width: 32.w,
                      height: 32.w,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            NavigatorHandler.push(
                              ProductDetailsScreen(product: product),
                            );
                          },
                          icon: CustomSvgIcon(
                            assetName: AppIcons.addToCart,
                            width: 12.w,
                            height: 12.w,
                          ),
                        ),
                      ),
                    ),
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
