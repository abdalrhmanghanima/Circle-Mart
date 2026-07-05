import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/orders/provider/get_order/get_order_provider.dart';
import 'package:circle_mart_app/presentation/orders/screen/order_details_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrdersWidget extends ConsumerWidget {
  final bool isCurrent;
  const OrdersWidget({super.key, required this.isCurrent});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderState = ref.watch(getOrdersProvider);
    return orderState.when(
      data: (data) {
        final orders = data?.orders ?? [];
        return ListView.separated(
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];
            return InkWell(
              onTap: () async{
                await NavigatorHandler.push(OrderDetailsScreen(order: order));
                ref.invalidate(getOrdersProvider);
              },
              child: Container(
                width: Dimens.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.grayLight,
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    end: 16.w,
                    start: 12.w,
                    top: 16.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${order.id}",
                            style: AppTextStyles()
                                .normalText(fontSize: 18.sp)
                                .textColorBold(AppColors.red),
                          ),
                          Text(
                            AppTranslate.details.tr(),
                            style: AppTextStyles()
                                .normalText(fontSize: 14.sp)
                                .textColorNormal(AppColors.red),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                CustomSvgIcon(
                                  assetName: AppIcons.date,
                                  width: 20.w,
                                  height: 20.w,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  order.date,
                                  style: AppTextStyles().normalText(),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 24.w),
                          Expanded(
                            child: Row(
                              children: [
                                CustomSvgIcon(
                                  assetName: AppIcons.clock,
                                  width: 20.w,
                                  height: 20.w,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  order.time,
                                  style: AppTextStyles().normalText(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.only(start: 4.w),
                            child: CustomSvgIcon(
                              assetName: AppIcons.blackPin,
                              width: 20.w,
                              height: 20.w,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              order.address,
                              style: AppTextStyles().normalText(),
                            ),
                          ),
                        ],
                      ),
                      if (!isCurrent) ...[
                        SizedBox(height: 16.h),
                        Container(
                          width: 110.w,
                          height: 41.h,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.borderGrayLight),
                          ),
                          child: Center(
                            child: Text(
                              AppTranslate.completedOrder.tr(),
                              style: AppTextStyles().normalText().textColorNormal(
                                AppColors.red,
                              ),
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 14.h),
        );
      },
      error: (error, stack) {
        return Center(child: Text(error.toString()));
      },
      loading: () {
        return CustomLoading();
      },
    );
  }
}
