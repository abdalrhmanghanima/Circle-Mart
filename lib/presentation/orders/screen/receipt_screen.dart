import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/orders/entities/create_order_details_entity.dart';
import 'package:circle_mart_app/domain/orders/entities/create_order_entity.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_total_provider.dart';
import 'package:circle_mart_app/presentation/cart/provider/payment/select_payment_provider.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_button/custom_button.dart';
import 'package:circle_mart_app/presentation/location/provider/location_provider.dart';
import 'package:circle_mart_app/presentation/location/widgets/custom_dotted_border.dart';
import 'package:circle_mart_app/presentation/orders/provider/store_order/store_order_provider.dart';
import 'package:circle_mart_app/presentation/orders/screen/orders_screen.dart';
import 'package:circle_mart_app/presentation/orders/widgets/custom_receipt_row.dart';
import 'package:circle_mart_app/presentation/location/widgets/delivery_products_widget.dart';
import 'package:circle_mart_app/presentation/orders/widgets/order_success_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReceiptScreen extends ConsumerStatefulWidget {
  final String? note;
  final String address;
  final String? payMethod;
  const ReceiptScreen({
    super.key,
    this.note,
    required this.address,
    required this.payMethod,
  });

  @override
  ReceiptScreenState createState() => ReceiptScreenState();
}

class ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(storeOrderProvider, (previous, next) {
      next.whenOrNull(
        data: (data) async{
          debugPrint("SUCCESS ${data?.id}");
          if(data != null){
            await OrderSuccessDialog.show(context);
            if (!context.mounted) return;
            await ref.read(cartProvider.notifier).clearCart();
            if (!context.mounted) return;
            NavigatorHandler.pushReplacement(const OrdersScreen());
          }
        },
        error: (error, stack) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(error.toString())),
          );
        },
      );
    },);
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final cartState = ref.watch(cartProvider);
    final totalProductsPrice = ref.watch(cartTotalProvider);
    final double deliveryFee = 20;
    final totalOrder = totalProductsPrice + deliveryFee;
    final selectedLocation = ref.watch(selectedLocationProvider);
    final paymentMethod = ref.watch(selectPaymentProvider);
    final orderState = ref.watch(storeOrderProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        title: AppTranslate.receipt.tr(),
        onPressed: () {
          NavigatorHandler.pop(context);
        },
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: Dimens.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: AppColors.darkRed.withValues(alpha: .1),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
                child: Column(
                  children: [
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
                      text: widget.address,
                      iconPath: AppIcons.pinRed,
                      iconPadding: 5.w,
                    ),
                    SizedBox(height: 20.h),
                    CustomReceiptRow(
                      helperText: AppTranslate.paymentMethod.tr(),
                      text: paymentMethod!.title.tr(),
                      iconPath: AppIcons.wallet,
                    ),
                    widget.note == null ? SizedBox.shrink() : SizedBox(height: 20.h),
                    widget.note == null
                        ? SizedBox.shrink()
                        : CustomReceiptRow(
                      helperText: AppTranslate.notes.tr(),
                      text: widget.note!,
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
                          cartState.when(
                            data: (data) {
                              return ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: data.length,
                                itemBuilder: (context, index) {
                                  final item = data[index];
                                  return DeliveryProductsWidget(item: item);
                                },
                                separatorBuilder: (context, index) {
                                  return SizedBox(height: 12.h);
                                },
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
                                "$deliveryFee",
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
                                  )
                              ),
                              Text("${totalOrder.toInt()}",
                                style: AppTextStyles().normalText(
                                    fontSize: 18.sp).textColorBold(
                                    AppColors.red),),
                              SizedBox(width: 4.w,),
                              Text(AppTranslate.egp.tr(),
                                style: AppTextStyles().normalText(
                                    fontSize: 18.sp).textColorBold(
                                    AppColors.red),),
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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: CustomButton(
            isLoading: orderState.isLoading,
            title: AppTranslate.sendOrder.tr(),
            onTap: () async{
              if (selectedLocation == null) return;
              final cartState = ref.read(cartProvider);
              if (!cartState.hasValue) return;
              final cart = cartState.value!;
              final order = CreateOrderEntity(
                  address: widget.address,
                  delivery: 1,
                  latitude: selectedLocation.latitude,
                  longitude: selectedLocation.longitude,
                  payType:widget.payMethod == "cash" ? "cash" : "online",
                  netTotal: totalProductsPrice,
                  driverCost: 20,
                  isPoints: false,
                  taxValue: deliveryFee,
                  grandTotal: totalOrder,
                  details:  cart
                      .map(
                        (e) => CreateOrderDetailsEntity(
                      productId: e.product.id,
                      qty: e.quantity.toDouble(),
                          netCost: e.product.price * e.quantity,
                    ),
                  )
                      .toList(),
                  notes: widget.note
              );
              await ref.read(storeOrderProvider.notifier).storeOrder(order);
            },
            bg: AppColors.red,
          ),
        ),
      ),
    );
  }
}
