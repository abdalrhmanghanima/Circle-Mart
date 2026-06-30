import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/data/cart/model/payment_model.dart';
import 'package:circle_mart_app/presentation/cart/provider/payment/select_payment_provider.dart';
import 'package:circle_mart_app/presentation/components/custom_button/custom_button.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<PaymentMethodModel?> showPaymentBottomSheet(BuildContext context) {
  return showModalBottomSheet<PaymentMethodModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const PaymentBottomSheet(),
  );
}

const paymentMethods = [
  PaymentMethodModel(
    id: "cash",
    apiValue: "cash",
    title: AppTranslate.cash,
    icon: AppIcons.cash,
  ),
  PaymentMethodModel(
    id: "visa",
    apiValue: "online",
    title: AppTranslate.visa,
    icon: AppIcons.visa,
  ),
  PaymentMethodModel(
    id: "master",
    apiValue: "online",
    title: AppTranslate.mastercard,
    icon: AppIcons.master,
  ),
  PaymentMethodModel(
    id: "apple",
    apiValue: "online",
    title: AppTranslate.applePay,
    icon: AppIcons.apple,
  ),
];
class PaymentBottomSheet extends ConsumerWidget {
  const PaymentBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPayment = ref.watch(selectPaymentProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: Dimens.width,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: 24.w,
              end: 24.w,
              top: 24.h,
              bottom: 10.h,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppTranslate.paymentMethod.tr(),
                      style: AppTextStyles()
                          .normalText(fontSize: 18)
                          .textColorBold(AppColors.black),
                    ),
                    InkWell(
                      onTap: () => NavigatorHandler.pop(),
                      child: CustomSvgIcon(
                        assetName: AppIcons.cancel,
                        width: 24.w,
                        height: 24.w,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32.h),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: paymentMethods.length,
                  itemBuilder: (context, index) {
                    final item = paymentMethods[index];
                    final isSelected = selectedPayment?.id == item.id;
                    return InkWell(
                      onTap: () {
                        ref.read(selectPaymentProvider.notifier).state =
                            item;
                      },
                      child: Container(
                        width: Dimens.width,
                        decoration: BoxDecoration(
                          borderRadius: isSelected
                              ? BorderRadius.circular(8.r)
                              : null,
                          border: isSelected
                              ? Border.all(color: AppColors.red)
                              : null,
                          color: isSelected
                              ? AppColors.darkRed.withValues(alpha: .1)
                              : null,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Row(
                            children: [
                              Text(
                                item.title.tr(),
                                style: AppTextStyles().normalText(),
                              ),
                              Spacer(),
                              CustomSvgIcon(
                                assetName: item.icon,
                                width: 27.w,
                                height: 16.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 8.h);
                  },
                ),
                SizedBox(height: 32.h),
                CustomButton(
                  bg: AppColors.red,
                  title: AppTranslate.confirm.tr(),
                  onTap: () async {
                    if (context.mounted) {
                      Navigator.pop(context,ref.read(selectPaymentProvider),);
                    }
                  },
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
