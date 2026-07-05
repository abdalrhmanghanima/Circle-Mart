import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:circle_mart_app/presentation/home/screens/home_screen.dart';
import 'package:circle_mart_app/presentation/orders/provider/get_order/get_order_provider.dart';
import 'package:circle_mart_app/presentation/orders/provider/order_state_index/order_state_index_provider.dart';
import 'package:circle_mart_app/presentation/orders/widgets/custom_order_container.dart';
import 'package:circle_mart_app/presentation/orders/widgets/orders_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  OrdersScreenState createState() => OrdersScreenState();
}

class OrdersScreenState extends ConsumerState<OrdersScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(orderStateIndexProvider.notifier).state = 0;
      ref.read(getOrdersProvider.notifier).getOrders(type: "new");
    });
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final selectedIndex = ref.watch(orderStateIndexProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        title: AppTranslate.myOrders.tr(),
        onPressed: () {
          NavigatorHandler.pushReplacement(HomeScreen());
        },
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 24.h),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomOrderContainer(
                    title: AppTranslate.current.tr(),
                    backgroundColor: selectedIndex == 0
                        ? AppColors.red
                        : AppColors.grayLight,
                    textColor: selectedIndex == 0
                        ? AppColors.white
                        : AppColors.gray,
                    onTap: () {
                      ref.read(orderStateIndexProvider.notifier).state = 0;
                      ref
                          .read(getOrdersProvider.notifier)
                          .getOrders(type: "new");
                    },
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: CustomOrderContainer(
                    title: AppTranslate.previous.tr(),
                    backgroundColor: selectedIndex == 1
                        ? AppColors.red
                        : AppColors.grayLight,
                    textColor: selectedIndex == 1
                        ? AppColors.white
                        : AppColors.gray,
                    onTap: () {
                      ref.read(orderStateIndexProvider.notifier).state = 1;
                      ref
                          .read(getOrdersProvider.notifier)
                          .getOrders(type: "old");
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Expanded(child: OrdersWidget(isCurrent: selectedIndex == 0)),
          ],
        ),
      ),
    );
  }
}
