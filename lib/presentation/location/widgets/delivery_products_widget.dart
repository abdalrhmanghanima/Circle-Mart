import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeliveryProductsWidget extends ConsumerWidget {
  final CartEntity item;
  const DeliveryProductsWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = item.product;
    final totalPrice = product.price * item.quantity;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Text(product.title, style: AppTextStyles().normalText()),
        ),
        Text(
          "X",
          style: AppTextStyles()
              .normalText(fontSize: 12.sp)
              .textColorNormal(AppColors.gray),
        ),
        SizedBox(width: 4.w),
        Text(
          "${item.quantity}",
          style: AppTextStyles()
              .normalText(fontSize: 14.sp)
              .textColorBold(AppColors.gray),
        ),
        SizedBox(width: 18.w),
        Text(
          '$totalPrice',
          style: AppTextStyles()
              .normalText(fontSize: 16.sp)
              .textColorBold(AppColors.black),
        ),
        SizedBox(width: 4.w),
        Text(
          AppTranslate.egp.tr(),
          style: AppTextStyles()
              .normalText(fontSize: 12.sp)
              .textColorNormal(AppColors.gray),
        ),
      ],
    );
  }
}
