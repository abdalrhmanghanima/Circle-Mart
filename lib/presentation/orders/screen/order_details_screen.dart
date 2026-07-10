import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/orders/entities/order_entity.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/location/widgets/custom_dotted_border.dart';
import 'package:circle_mart_app/presentation/orders/provider/cancel_order/cancel_order_provider.dart';
import 'package:circle_mart_app/presentation/orders/widgets/custom_receipt_row.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrderDetailsScreen extends ConsumerWidget {
  final OrderEntity order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = context.locale.languageCode == "ar";
    final double deliveryFee = 20;
    final cancelState = ref.watch(cancelOrderProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        title: AppTranslate.orderDetails.tr(),
        onPressed: () {
          NavigatorHandler.pop();
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 24.h),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 8.w, right: 8.w),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {},
                        child: Container(
                          height: 48.h,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: AppColors.red,
                              width: 1.w,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomSvgIcon(
                                assetName: AppIcons.editOrder,
                                width: 18.w,
                                height: 18.w,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                AppTranslate.edit.tr(),
                                style: AppTextStyles()
                                    .normalText(fontSize: 12.sp)
                                    .textColorNormal(AppColors.red),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          await ref
                              .read(cancelOrderProvider.notifier)
                              .cancelOrder(orderId: order.id);
                          await NavigatorHandler.pop();
                        },
                        child: Container(
                          height: 48.h,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: AppColors.black,
                              width: 1.w,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (cancelState.isLoading) ...[
                                CustomLoading(),
                              ] else ...[
                                CustomSvgIcon(
                                  assetName: AppIcons.cancelBlack,
                                  width: 20.w,
                                  height: 20.w,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  AppTranslate.cancel.tr(),
                                  style: AppTextStyles().normalText(
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              Container(
                width: Dimens.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppColors.darkRed.withValues(alpha: .1),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomSvgIcon(
                            assetName: AppIcons.code,
                            width: 20.w,
                            height: 20.w,
                          ),
                          SizedBox(width: 12.w),
                          Text(
                            "${order.id}#",
                            style: AppTextStyles()
                                .normalText(fontSize: 18.sp)
                                .textColorBold(AppColors.red),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          CustomSvgIcon(
                            assetName: AppIcons.date,
                            width: 20.w,
                            height: 20.w,
                          ),
                          SizedBox(width: 8.w),
                          Text(order.date, style: AppTextStyles().normalText()),
                          SizedBox(width: 8.w),
                          Text("-", style: AppTextStyles().normalText()),
                          SizedBox(width: 8.w),
                          Text(
                            "${order.time} م",
                            style: AppTextStyles().normalText(),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      CustomReceiptRow(
                        helperText: AppTranslate.branch.tr(),
                        text: "شارع الحرية",
                        iconPath: AppIcons.mapRounded,
                        iconHeight: 24.h,
                        iconWidth: 21.w,
                      ),
                      SizedBox(height: 20.h),
                      CustomReceiptRow(
                        helperText: AppTranslate.deliveryAddress.tr(),
                        text: order.address,
                        iconPath: AppIcons.pinRed,
                        iconPadding: 5.w,
                      ),
                      SizedBox(height: 20.h),
                      CustomReceiptRow(
                        helperText: AppTranslate.paymentMethod.tr(),
                        text: order.payType.tr(),
                        iconPath: AppIcons.wallet,
                      ),
                      order.notes == null
                          ? SizedBox.shrink()
                          : SizedBox(height: 20.h),
                      order.notes == null
                          ? SizedBox.shrink()
                          : CustomReceiptRow(
                              helperText: AppTranslate.notes.tr(),
                              text: order.notes!,
                              iconPath: AppIcons.message,
                            ),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                width: Dimens.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: AppColors.lightGray,
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
                  child: Column(
                    children: [
                      SizedBox(
                        width: Dimens.width,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  AppTranslate.products.tr(),
                                  style: AppTextStyles()
                                      .normalText(fontSize: 12.sp)
                                      .textColorBold(AppColors.gray),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: order.details.length,
                              itemBuilder: (context, index) {
                                final item = order.details[index];
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.product.title,
                                        style: AppTextStyles().normalText(),
                                      ),
                                    ),
                                    Text(
                                      "X",
                                      style: AppTextStyles()
                                          .normalText(fontSize: 12.sp)
                                          .textColorNormal(AppColors.gray),
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      "${item.qty}",
                                      style: AppTextStyles()
                                          .normalText(fontSize: 14.sp)
                                          .textColorBold(AppColors.gray),
                                    ),
                                    SizedBox(width: 18.w),
                                    Text(
                                      '${item.netCost.toInt()}',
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
                              },
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 12.h);
                              },
                            ),
                            SizedBox(height: 12.h),
                            CustomDottedDivider(),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                Text(
                                  AppTranslate.delivery.tr(),
                                  style: AppTextStyles().normalText(
                                    fontSize: 12.sp,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  "${deliveryFee.toInt()}",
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
                            ),
                            CustomDottedDivider(),
                            SizedBox(height: 12.h),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    AppTranslate.total.tr(),
                                    style: AppTextStyles().normalText(),
                                  ),
                                ),
                                Text(
                                  "${order.grandTotal.toInt()}",
                                  style: AppTextStyles()
                                      .normalText(fontSize: 18.sp)
                                      .textColorBold(AppColors.red),
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  AppTranslate.egp.tr(),
                                  style: AppTextStyles()
                                      .normalText(fontSize: 18.sp)
                                      .textColorBold(AppColors.red),
                                ),
                              ],
                            ),
                            SizedBox(height: 16.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
