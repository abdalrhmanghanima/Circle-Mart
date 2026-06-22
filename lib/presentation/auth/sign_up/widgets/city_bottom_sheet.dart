import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/custom_button/custom_button.dart';
import '../provider/select_city/city_provider.dart';


class CityBottomSheet extends ConsumerStatefulWidget {
  const CityBottomSheet({super.key});

  @override
  CityBottomSheetState createState() => CityBottomSheetState();
}

class CityBottomSheetState extends ConsumerState<CityBottomSheet> {
  final cities = ['القاهرة', 'الجيزة'];

  @override
  Widget build(BuildContext context) {
    final selectedCity = ref.watch(selectedCityProvider);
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
            padding: const EdgeInsetsDirectional.only(
              start: 24,
              end: 24,
              top: 24,
              bottom: 10,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      (AppTranslate.governorate).tr(),
                      style: AppTextStyles()
                          .normalText(fontSize: 18)
                          .textColorBold(AppColors.black),
                    ),
                    InkWell(
                      onTap: () => NavigatorHandler.pop(),
                      child: SvgPicture.asset(
                        AppIcons.cancel,
                        width: 24.w,
                        height: 24.w,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cities.length,
                  separatorBuilder: (_, __) => SizedBox(height: 20.h),
                  itemBuilder: (context, index) {
                    final city = cities[index];
                    return InkWell(
                      onTap: () {
                        ref.read(selectedCityProvider.notifier).state =
                            city;
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 16.w,
                            height: 16.w,
                            decoration: BoxDecoration(
                              color: selectedCity == city
                                  ? AppColors.red
                                  : AppColors.white,
                              border: Border.all(color: AppColors.red),
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Text(city, style: AppTextStyles().normalText()),
                        ],
                      ),
                    );
                  },
                ),
                CustomButton(
                  title: AppTranslate.confirm.tr(),
                  bg: AppColors.red,
                  onTap: () {
                    Navigator.pop(context, selectedCity);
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
