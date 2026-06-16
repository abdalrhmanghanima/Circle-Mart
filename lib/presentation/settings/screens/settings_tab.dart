import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/CustomSvgIcon.dart';
import 'package:circle_mart_app/presentation/settings/screens/about_us_screen.dart';
import 'package:circle_mart_app/presentation/settings/screens/contact_screen.dart';
import 'package:circle_mart_app/presentation/settings/screens/edit_profile_screen.dart';
import 'package:circle_mart_app/presentation/settings/widgets/custom_row.dart';
import 'package:circle_mart_app/presentation/settings/widgets/language_bottom_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../components/custom_app_bar/custom_app_bar.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  final TextEditingController languageController = TextEditingController();
  @override
  void dispose() {
    languageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        spacing: 15,
        title: AppTranslate.more.tr(),
        showBackArrow: false,
        fontSize: 18,
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 24, end: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 96.w,
                width: 96.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.red, width: 1),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: CustomAssetImage(
                        assetName: AppImages.user,
                        width: 96.w,
                        height: 96.w,
                      ),
                    ),
                    PositionedDirectional(
                      end: -14,
                      bottom: -10,
                      child: Container(
                        height: 36.w,
                        width: 36.w,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: CustomSvgIcon(
                            assetName: AppIcons.edit,
                            width: 36.w,
                            height: 36.w,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                'عبدالرحمن غنيمه',
                style: AppTextStyles()
                    .normalText(fontSize: 18)
                    .textColorBold(AppColors.black),
              ),
              SizedBox(height: 20.h),
              Container(
                width: Dimens.width,
                height: 121.h,
                decoration: BoxDecoration(
                  color: AppColors.offWhite,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: 8,
                    start: 27,
                    end: 27,
                  ),
                  child: Row(
                    textDirection: Directionality.of(context),
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Column(
                          children: [
                            CustomSvgIcon(
                              assetName: AppIcons.box,
                              width: 48.w,
                              height: 48.w,
                            ),
                            SizedBox(height: 12),
                            Text(
                              AppTranslate.myOrders.tr(),
                              style: AppTextStyles()
                                  .normalText(fontSize: 16)
                                  .textColorBold(AppColors.black),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Column(
                          children: [
                            CustomSvgIcon(
                              assetName: AppIcons.favourite,
                              width: 48.w,
                              height: 48.w,
                            ),
                            SizedBox(height: 12),
                            Text(
                              AppTranslate.favourites.tr(),
                              style: AppTextStyles()
                                  .normalText(fontSize: 16)
                                  .textColorBold(AppColors.black),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Column(
                          children: [
                            CustomSvgIcon(
                              assetName: AppIcons.star,
                              width: 48.w,
                              height: 48.w,
                            ),
                            SizedBox(height: 12),
                            Text(
                              AppTranslate.points.tr(),
                              style: AppTextStyles()
                                  .normalText(fontSize: 16)
                                  .textColorBold(AppColors.black),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                width: Dimens.width,
                height: 374.h,
                decoration: BoxDecoration(
                  color: AppColors.offWhite,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 20,
                    end: 20,
                    top: 16,
                  ),
                  child: Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional.topStart,
                        child: Text(
                          AppTranslate.settings.tr(),
                          style: AppTextStyles()
                              .normalText(fontSize: 12)
                              .textColorBold(AppColors.gray),
                        ),
                      ),
                      CustomRow(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfileScreen(),
                            ),
                          );
                        },
                        name: AppTranslate.editAccount.tr(),
                        prefixIcon: AppIcons.editTransparent,
                        suffixIcon: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                      ),
                      CustomRow(
                        onTap: () {
                          showModalBottomSheet<String>(
                            context: context,
                            builder: (context) {
                              return LanguageBottomSheet();
                            },
                          );
                        },
                        name: AppTranslate.language.tr(),
                        prefixIcon: AppIcons.language,
                        suffixIcon: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                      ),
                      CustomRow(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ContactScreen(),
                            ),
                          );
                        },
                        name: AppTranslate.contactUs.tr(),
                        prefixIcon: AppIcons.contact,
                        suffixIcon: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                      ),
                      CustomRow(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AboutUsScreen(),
                            ),
                          );
                        },
                        name: AppTranslate.aboutApp.tr(),
                        prefixIcon: AppIcons.info,
                        suffixIcon: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                      ),
                      CustomRow(
                        onTap: () {},
                        name: AppTranslate.rateApp.tr(),
                        prefixIcon: AppIcons.rate,
                        suffixIcon: isArabic
                            ? AppIcons.arrowChevronLeft
                            : AppIcons.arrowChevronRight,
                      ),
                      CustomRow(
                        onTap: () {},
                        name: AppTranslate.deleteAccount.tr(),
                        prefixIcon: AppIcons.deleteUser,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              SizedBox(
                width: 167.w,
                height: 48.h,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: AppColors.darkGray),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 0,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    textDirection: Directionality.of(context),
                    children: [
                      SvgPicture.asset(AppIcons.power, width: 20, height: 20),
                      SizedBox(width: 8),
                      Text(
                        AppTranslate.logout.tr(),
                        style: AppTextStyles().normalText().textColorNormal(
                          AppColors.darkGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
