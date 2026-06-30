import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/domain/cart/entity/cart_entity.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class DeliveryItemWidget extends ConsumerWidget {
  final CartEntity item;
  const DeliveryItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product = item.product;
    final totalPrice = product.price * item.quantity;
    return Padding(
      padding:  EdgeInsetsDirectional.only(start: 12.w,end: 12.w,top: 16.h,bottom: 12.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomNetworkImage(url: product.image,width: 72.w,height: 48.h,),
          SizedBox(width: 12.w,),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      style: AppTextStyles().normalText().textColorBold(
                        AppColors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('X',style: AppTextStyles().normalText(fontSize: 12.sp).textColorNormal(AppColors.red),),
                    SizedBox(width: 4.w,),
                    Text('${item.quantity}',style: AppTextStyles().normalText().textColorBold(AppColors.red),),
                    Spacer(),
                    Text(
                      AppTranslate.total.tr(),
                      style: AppTextStyles().normalText(fontSize: 12.sp),
                    ),
                    SizedBox(width: 4.w,),
                    Text(
                      '$totalPrice',
                      style: AppTextStyles()
                          .normalText(fontSize: 18.sp)
                          .textColorBold(AppColors.red),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      AppTranslate.egp.tr(),
                      style: AppTextStyles()
                          .normalText(fontSize: 12.sp)
                          .textColorNormal(AppColors.red),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
