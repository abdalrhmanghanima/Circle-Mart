import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../components/custom_button/custom_button.dart';

class CityBottomSheet extends StatefulWidget {
  const CityBottomSheet({super.key});

  @override
  State<CityBottomSheet> createState() => _CityBottomSheetState();
}

class _CityBottomSheetState extends State<CityBottomSheet> {
  bool isCairoSelected = false;
  bool isGizaSelected = false;
  String selectedCity='';
  void selectCairo() {
    setState(() {
      isCairoSelected = true;
      isGizaSelected = false;
      selectedCity = 'القاهرة';
    });
  }

  void selectGiza() {
    setState(() {
      isCairoSelected = false;
      isGizaSelected = true;
      selectedCity = 'الجيزة';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: 24,
          end: 24,
          top: 24,
          bottom: 10,
        ),
        child: Column(
          children: [
            Row(
              textDirection: Directionality.of(context),
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  (AppTranslate.governorate).tr(),
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                InkWell(
                    onTap: () => NavigatorHandler.pop(),
                    child: SvgPicture.asset(AppIcons.cancel)),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: selectCairo,
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: isCairoSelected
                          ? AppColors.red
                          : Colors.white,
                      border: Border.all(
                        color: AppColors.red,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'القاهرة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: selectGiza,
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: isGizaSelected
                          ? AppColors.red
                          : Colors.white,
                      border: Border.all(
                        color: AppColors.red,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'الجيزة',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            CustomButton(
              title: AppTranslate.confirm.tr(),
              bg: AppColors.red,
              onTap: () {
                Navigator.pop(
                  context,
                  selectedCity,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
