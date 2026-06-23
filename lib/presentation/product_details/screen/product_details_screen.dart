import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/domain/home/products/entity/product_entity.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:circle_mart_app/presentation/cart/screen/cart_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:circle_mart_app/presentation/home/shared/widgets/custom_bottom_navigation_container.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  final ProductEntity product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  ProductDetailsScreenState createState() => ProductDetailsScreenState();
}

class ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final quantity = ref.read(cartProvider.notifier).getQuantity(widget.product.id);
      ref.read(productQuantityProvider(widget.product.id).notifier).state =
          quantity;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";

    final quantity = ref.watch(productQuantityProvider(widget.product.id));
    final totalPrice = widget.product.price * quantity;
    // final items = product.description!
    //     .split('\r\n')
    //     .where((e) => e.trim().isNotEmpty)
    //     .toList();
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: (AppTranslate.productDetails).tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 12.h, left: 16.w, right: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomNetworkImage(
                url: widget.product.image,
                width: 343.w,
                height: 234.h,
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Text(
                    widget.product.title,
                    style: AppTextStyles()
                        .normalText(fontSize: 18)
                        .textColorBold(AppColors.red),
                  ),
                  Spacer(),
                  Container(
                    width: 43.w,
                    height: 43.w,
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
                        width: 24.w,
                        height: 21.h,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: List.generate(
              //     items.length,
              //         (index) => Padding(
              //       padding: EdgeInsets.only(bottom: 12.h),
              //       child: Row(
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           Text(
              //             '${index + 1}. ',
              //             style: AppTextStyles().normalText(),
              //           ),
              //           Expanded(
              //             child: Text(
              //               items[index],
              //               style: AppTextStyles().normalText(),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
              Text(
                widget.product.details,
                textAlign: TextAlign.start,
                style: AppTextStyles()
                    .normalText(fontSize: 12)
                    .textColorNormal(AppColors.gray),
              ),
              SizedBox(height: 12.h),
              Container(
                width: Dimens.width,
                decoration: BoxDecoration(
                  color: AppColors.grayLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 12.h,
                      ),
                      child: Container(
                        height: 52.h,
                        width: Dimens.width,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            children: [
                              CustomSvgIcon(
                                assetName: AppIcons.tag,
                                width: 20.w,
                                height: 20.w,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                AppTranslate.price.tr(),
                                style: AppTextStyles().normalText(),
                              ),
                              Spacer(),
                              Text(
                                '${widget.product.price.toInt()}',
                                style: AppTextStyles().normalText(),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                AppTranslate.egp,
                                style: AppTextStyles()
                                    .normalText(fontSize: 12)
                                    .textColorNormal(AppColors.red),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.only(start: 16.w),
                            child: IconButton(
                              onPressed: () {
                                final notifier = ref.read(
                                  productQuantityProvider(
                                    widget.product.id,
                                  ).notifier,
                                );

                                if (notifier.state > 1) {
                                  notifier.state--;
                                }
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
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                child: Text(
                                  quantity.toString(),
                                  style: AppTextStyles()
                                      .normalText(fontSize: 16.sp)
                                      .textColorBold(AppColors.black),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Padding(
                            padding: EdgeInsetsDirectional.only(end: 16.w),
                            child: IconButton(
                              onPressed: () {
                                ref
                                    .read(
                                      productQuantityProvider(
                                        widget.product.id,
                                      ).notifier,
                                    )
                                    .state++;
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
                    SizedBox(height: 12.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavigationContainer(
        onTap: () async {
          final quantity = ref.read(productQuantityProvider(widget.product.id));

          await ref
              .read(cartProvider.notifier)
              .addToCart(widget.product, quantity: quantity);
          await NavigatorHandler.push(CartScreen());
        },
        text: AppTranslate.addToCart.tr(),
        assetName: AppIcons.addToCart,
        totalPrice: '${totalPrice.toInt()}',
      ),
    );
  }
}
