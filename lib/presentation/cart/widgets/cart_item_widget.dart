import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
class CartItemWidget extends ConsumerWidget {
  final CartEntity item;

  const CartItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = item.product;
    final totalPrice = product.price * item.quantity;
    return DottedBorder(
      dashPattern: const [2, 2],
      color: AppColors.grayLight,
      strokeWidth: 2,
      customPath: (size) {
        return Path()
          ..moveTo(0, size.height)
          ..lineTo(size.width, size.height);
      },
      child: Container(
        height: 148.h,
        width: Dimens.width,
        decoration: BoxDecoration(color: AppColors.primary),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                CustomNetworkImage(
                  url: product.image,
                  width: 100.w,
                  height: 67.h,
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: AppTextStyles().normalText().textColorBold(
                        AppColors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        CustomSvgIcon(
                          assetName: AppIcons.tag,
                          width: 16.w,
                          height: 16.w,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${product.price}',
                          style: AppTextStyles()
                              .normalText(fontSize: 16)
                              .textColorBold(AppColors.black),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          AppTranslate.egp,
                          style: AppTextStyles().normalText(
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    ref.read(cartProvider.notifier).remove(product.id);
                  },
                  icon: CustomSvgIcon(
                    assetName: AppIcons.delete,
                    width: 20.w,
                    height: 20.w,
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: 8.h,
                        start: 16.w,
                        end: 16.w,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              color: AppColors.grayLight,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: IconButton(
                              onPressed: () {
                                ref.read(cartProvider.notifier).decreaseQuantity(item.product);
                              },
                              icon: CustomSvgIcon(
                                assetName: AppIcons.minus,
                                width: 16.w,
                                height: 16.w,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Container(
                              height: 48.h,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppColors.grayLight,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  item.quantity.toString(),
                                  style: AppTextStyles()
                                      .normalText(fontSize: 16.sp)
                                      .textColorBold(AppColors.black),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              color: AppColors.grayLight,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: IconButton(
                              onPressed: () {
                                ref.read(cartProvider.notifier).increaseQuantity(item.product);
                              },
                              icon: CustomSvgIcon(
                                assetName: AppIcons.plus,
                                width: 16.w,
                                height: 16.w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppTranslate.total.tr(),
                        style: AppTextStyles().normalText(),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$totalPrice',
                            style: AppTextStyles()
                                .normalText(fontSize: 18.sp)
                                .textColorBold(AppColors.red),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            AppTranslate.egp,
                            style: AppTextStyles()
                                .normalText(fontSize: 12.sp)
                                .textColorNormal(AppColors.red),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
