import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/custom_loading.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_total_provider.dart';
import 'package:circle_mart_app/presentation/location/screens/payment_delivery_screen.dart';
import 'package:circle_mart_app/presentation/cart/widgets/cart_item_widget.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_bottom_navigation_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = context.locale.languageCode == "ar";
    final castState = ref.watch(cartProvider);
    final totalPrice = ref.watch(cartTotalProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: (AppTranslate.cart).tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: castState.when(
        data: (data) {
          if (data.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 50.h),
                child: CustomSvgIcon(
                  assetName: AppIcons.cartRed,
                  width: Dimens.width,
                  height: 435,
                ),
              ),
            );
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];
                      return CartItemWidget(item: item);
                    },
                  ),
                ],
              ),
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
      bottomNavigationBar: castState.when(
        data: (data) {
          return CustomBottomNavigationContainer(
            onTap: () {
              if(data.isEmpty){
                return;
              }
              NavigatorHandler.push(PaymentDeliveryScreen());
            },
            text: AppTranslate.orderNow.tr(),
            totalPrice: '$totalPrice',
          );
      },
        error: (error, stack) {
          return Center(child: Text(error.toString()));
        },
        loading: () {
          return CustomLoading();
        },
      ),
    );
  }
}
