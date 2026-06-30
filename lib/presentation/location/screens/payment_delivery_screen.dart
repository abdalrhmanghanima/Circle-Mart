import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/location/entity/location_entity.dart';
import 'package:circle_mart_app/presentation/auth/login/widgets/custom_text_form_field.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_total_provider.dart';
import 'package:circle_mart_app/presentation/cart/provider/payment/select_payment_provider.dart';
import 'package:circle_mart_app/presentation/location/screens/map_screen.dart';
import 'package:circle_mart_app/presentation/cart/widgets/delivery_item_widget.dart';
import 'package:circle_mart_app/presentation/location/widgets/payment_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_bottom_navigation_container.dart';
import 'package:circle_mart_app/presentation/location/provider/location_provider.dart';
import 'package:circle_mart_app/presentation/orders/screen/receipt_screen.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PaymentDeliveryScreen extends ConsumerStatefulWidget {
  const PaymentDeliveryScreen({super.key});

  @override
  PaymentDeliveryScreenState createState() => PaymentDeliveryScreenState();
}

class PaymentDeliveryScreenState extends ConsumerState<PaymentDeliveryScreen> {
  final TextEditingController paymentController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final castState = ref.watch(cartProvider);
    final totalPrice = ref.watch(cartTotalProvider);
    final paymentMethod = ref.watch(selectPaymentProvider);
    final selectedLocation = ref.watch(selectedLocationProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        title: AppTranslate.paymentAndDelivery.tr(),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 16.h),
          child: Column(
            children: [
              castState.when(
                data: (data) {
                  return Container(
                    width: Dimens.width,
                    decoration: BoxDecoration(
                      color: AppColors.darkRed.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final item = data[index];
                        return DeliveryItemWidget(item: item);
                      },
                      separatorBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(left: 12.w, right: 12.w),
                          child: DottedBorder(
                            dashPattern: const [2, 2],
                            color: AppColors.darkRed.withValues(alpha: .1),
                            strokeWidth: 2,
                            customPath: (size) => Path()
                              ..moveTo(0, size.height)
                              ..lineTo(size.width, size.height),
                            child: const SizedBox(height: 1),
                          ),
                        );
                      },
                    ),
                  );
                },
                error: (error, stack) {
                  return Center(child: Text(error.toString()));
                },
                loading: () {
                  return CustomLoading();
                },
              ),
              SizedBox(height: 12.h),
              InkWell(
                onTap: () async {
                  final location = await Navigator.push<LocationEntity?>(
                    context,
                    MaterialPageRoute(builder: (context) => MapScreen()),
                  );
                  if (location != null) {
                    ref.read(selectedLocationProvider.notifier).state =
                        location;
                  }
                },
                child: Container(
                  height: 75.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.lightGray),
                  ),
                  child: Row(
                    children: [
                      CustomSvgIcon(
                        assetName: AppIcons.pinRed,
                        width: 20.w,
                        height: 20.h,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              AppTranslate.deliveryAddress.tr(),
                              style: AppTextStyles()
                                  .normalText(fontSize: 12.sp)
                                  .textColorNormal(AppColors.gray),
                              textAlign: TextAlign.start,
                            ),
                            SizedBox(height: 3.h),
                            selectedLocation == null
                                ? SizedBox.shrink()
                                : Text(
                                    selectedLocation.address,
                                    style: AppTextStyles().normalText(),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    textAlign: TextAlign.start,
                                  ),
                          ],
                        ),
                      ),
                      CustomSvgIcon(
                        assetName: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                        width: 18.w,
                        height: 18.w,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              InkWell(
                onTap: () async {
                  final selected = await showPaymentBottomSheet(context);

                  if (selected != null) {
                    ref.read(selectPaymentProvider.notifier).state = selected;
                  }
                },
                child: Container(
                  height: 75.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: AppColors.lightGray),
                  ),
                  child: Row(
                    children: [
                      CustomSvgIcon(
                        assetName: AppIcons.wallet,
                        width: 20.w,
                        height: 20.h,
                      ),
                      SizedBox(width: 12.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            AppTranslate.paymentMethod.tr(),
                            style: AppTextStyles()
                                .normalText(fontSize: 12.sp)
                                .textColorNormal(AppColors.gray),
                          ),
                          SizedBox(height: 3.h),
                          paymentMethod == null
                              ? SizedBox.shrink()
                              : Text(
                                  paymentMethod.title.tr(),
                                  style: AppTextStyles().normalText(),
                                ),
                        ],
                      ),
                      Spacer(),
                      CustomSvgIcon(
                        assetName: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                        width: 18.w,
                        height: 18.w,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              CustomTextFormField(
                controller: messageController,
                textAlign: TextAlign.start,
                readOnly: false,
                hintText: AppTranslate.notes.tr(),
                hintColor: AppColors.gray,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: CustomSvgIcon(
                    assetName: AppIcons.message,
                    width: 20.w,
                    height: 20.w,
                  ),
                ),
                suffixIcon: Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: 16.h,
                    bottom: 16.h,
                    start: 12.w,
                  ),
                  child: CustomSvgIcon(
                    assetName: isArabic
                        ? AppIcons.arrowChevronLeft
                        : AppIcons.arrowChevronRight,
                    width: 18.w,
                    height: 18.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationContainer(
        onTap: () {
          if (selectedLocation == null) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text(AppTranslate.selectDeliveryAddress.tr())),
            );
            return;
          }

          if (paymentMethod == null) {
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text(AppTranslate.selectPayMethod.tr())),
            );
            return;
          }

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ReceiptScreen(
                note: messageController.text.isEmpty
                    ? null
                    : messageController.text,
                address: selectedLocation.address,
                payMethod: paymentMethod.apiValue,
              ),
            ),
          );
        },
        text: AppTranslate.confirm.tr(),
        totalPrice: '$totalPrice',
      ),
    );
  }
}
