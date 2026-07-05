import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/cart/provider/cart_provider.dart';
import 'package:circle_mart_app/presentation/cart/screen/cart_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/home/notifications/screens/notifications_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeAppBarWidget extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    final cartState = ref.watch(cartProvider);
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.primary,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          Expanded(
            child: SvgPicture.asset(
              AppIcons.redLogo,
              width: 32.w,
              height: 22.h,
            ),
          ),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppTranslate.welcomeMessage.tr(),
                style: AppTextStyles()
                    .normalText(fontSize: 12.sp)
                    .textColorNormal(AppColors.gray),
              ),
              SizedBox(height: 2.h,),
              Text(
                user!=null?
                "${user.firstName} ${user.lastName}" :"",
                style: AppTextStyles()
                    .normalText(fontSize: 16.sp)
                    .textColorBold(AppColors.black),
              ),
            ],
          ),
        ],
      ),
      actions: [
        Padding(
          padding: EdgeInsetsDirectional.only(end: 16),
          child: Row(
            children: [
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: AppColors.grayLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: IconButton(
                        onPressed: () {
                          NavigatorHandler.push(NotificationsScreen());
                        },
                        icon: CustomSvgIcon(
                          assetName: AppIcons.notification,
                          width: 24.w,
                          height: 23.h,
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      end: 8,
                      top: 10,
                      child: Container(
                        width: 16.w,
                        height: 16.w,
                        decoration: BoxDecoration(
                          border: BoxBorder.all(
                            color: AppColors.grayLight,
                            width: 1.w,
                          ),
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: AppColors.grayLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: IconButton(
                        onPressed: () {
                          NavigatorHandler.push(CartScreen());
                        },
                        icon: CustomSvgIcon(
                          assetName: AppIcons.cart,
                          width: 24.w,
                          height: 23.h,
                        ),
                      ),
                    ),
                    cartState.when(
                      data: (data) {
                        if (data.isNotEmpty) {
                          return PositionedDirectional(
                            end: 8,
                            top: 10,
                            child: Container(
                              width: 16.w,
                              height: 16.w,
                              decoration: BoxDecoration(
                                border: BoxBorder.all(
                                  color: AppColors.grayLight,
                                  width: 1.w,
                                ),
                                color: AppColors.red,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Center(
                                child: Text(
                                  data.length.toString(),
                                  style: AppTextStyles()
                                      .normalText(fontSize: 10.sp)
                                      .textColorNormal(AppColors.white),
                                ),
                              ),
                            ),
                          );
                        }
                        return SizedBox.shrink();
                      },
                      error: (error, stack) {
                        return Center(child: Text(error.toString()));
                      },
                      loading: () {
                        return const Center(child: CircularProgressIndicator());
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(Dimens.width, 60.h);
}
