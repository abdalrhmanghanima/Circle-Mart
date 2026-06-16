import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../components/custom_app_bar/custom_app_bar.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(title: AppTranslate.categories.tr(), spacing: 15, showToolBar: true,showBackArrow: false,),
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.backgroundGray,
                borderRadius: BorderRadiusDirectional.only(
                  topEnd: Radius.circular(16),
                  bottomEnd: Radius.circular(16),
                ),
              ),
              child: Expanded(
                child: ListView.builder(
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedIndex = selectedIndex == index ? -1 : index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsetsDirectional.only(
                          end: 8,
                          start: 16,
                          bottom: 4,
                          top: 8,
                        ),
                        height: 110.h,
                        width: Dimens.width,
                        decoration: BoxDecoration(
                          color: selectedIndex == index
                              ? AppColors.lightRed
                              : AppColors.backgroundGray,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: selectedIndex == index
                                ? AppColors.red
                                : Colors.transparent,
                            width: 1.5.w,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 2,
                              child: CustomAssetImage(
                                assetName: AppImages.fruit,
                                boxFit: BoxFit.contain,
                                width: 48.w,
                                height: 48.w,
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: SizedBox(
                                width: 62.w,
                                height: 36.h,
                                child: Text(
                                  'مواد غذائية معبأة',
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.visible,
                                  style: AppTextStyles()
                                      .normalText(fontSize: 12)
                                      .textColorNormal(AppColors.black),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(color: AppColors.primary),
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return Container(
                      width: Dimens.width,
                      height: 42.h,
                      margin: EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                        bottom: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.backgroundGray,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          "ألبان ومنتجات ألبان",
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles().normalText(fontSize: 12),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
