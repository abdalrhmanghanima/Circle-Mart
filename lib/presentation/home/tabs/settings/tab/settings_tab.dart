import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/login/screens/login_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/favourites/screens/favourites_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/delete_account/delete_account_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/logout/logout_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/pick_image/image_picker_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/screens/about_us_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/screens/contact_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/screens/edit_profile_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/widgets/custom_row.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/widgets/language_bottom_sheet.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/widgets/logout_dialog.dart';
import 'package:circle_mart_app/presentation/orders/screen/orders_screen.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/widgets/delete_user_dialog.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../components/custom_app_bar/custom_app_bar.dart';

class SettingsTab extends ConsumerStatefulWidget {
  const SettingsTab({super.key});

  @override
  ConsumerState<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends ConsumerState<SettingsTab> {
  final TextEditingController languageController = TextEditingController();
  @override
  void dispose() {
    languageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(deleteAccountProvider, (previous, next) {
      next.whenOrNull(
        data: (_) async {
          await PrefHelper.clearUserData();
          NavigatorHandler.pushAndRemoveUntil(const LogInScreen());
        },
      );
    });
    final isArabic = context.locale.languageCode == "ar";
    final user = ref.watch(userProvider);
    final image = ref.watch(imagePickerProvider);
    final logoutState = ref.watch(logoutProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        spacing: 15.w,
        title: AppTranslate.more.tr(),
        showBackArrow: false,
        fontSize: 18.sp,
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(start: 24.h, end: 24.h),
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
                      borderRadius: BorderRadius.circular(18.r),
                      child: image != null
                          ? Image.file(image, width: 96.w, height: 96.w)
                          : Center(child: const Icon(Icons.person, size: 60)),
                    ),
                    PositionedDirectional(
                      end: -14,
                      bottom: -10,
                      child: Container(
                        height: 36.w,
                        width: 36.w,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: InkWell(
                            onTap: () {
                              NavigatorHandler.push(EditProfileScreen());
                            },
                            child: CustomSvgIcon(
                              assetName: AppIcons.edit,
                              width: 36.w,
                              height: 36.w,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                user != null ? "${user.firstName} ${user.lastName}" : "",
                style: AppTextStyles()
                    .normalText(fontSize: 18.sp)
                    .textColorBold(AppColors.black),
              ),
              SizedBox(height: 20.h),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: Dimens.width,
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: 20.h,
                        start: 28.w,
                        end: 28.w,
                        bottom: 20.h,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              NavigatorHandler.push(OrdersScreen());
                            },
                            child: Column(
                              children: [
                                CustomSvgIcon(
                                  assetName: AppIcons.box,
                                  width: 48.w,
                                  height: 48.w,
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  AppTranslate.myOrders.tr(),
                                  style: AppTextStyles()
                                      .normalText()
                                      .textColorBold(AppColors.black),
                                ),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              NavigatorHandler.push(FavouritesScreen());
                            },
                            child: Column(
                              children: [
                                CustomSvgIcon(
                                  assetName: AppIcons.favourite,
                                  width: 48.w,
                                  height: 48.w,
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  AppTranslate.favourites.tr(),
                                  style: AppTextStyles()
                                      .normalText()
                                      .textColorBold(AppColors.black),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              CustomSvgIcon(
                                assetName: AppIcons.star,
                                width: 48.w,
                                height: 48.w,
                              ),
                              SizedBox(height: 12.h),
                              Text(
                                AppTranslate.points.tr(),
                                style: AppTextStyles()
                                    .normalText()
                                    .textColorBold(AppColors.black),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: Dimens.width,
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: 12.w,
                        end: 12.w,
                        top: 16.h,
                      ),
                      child: Column(
                        children: [
                          Align(
                            alignment: AlignmentDirectional.topStart,
                            child: Text(
                              AppTranslate.settings.tr(),
                              style: AppTextStyles()
                                  .normalText(fontSize: 12.sp)
                                  .textColorBold(AppColors.gray),
                            ),
                          ),
                          CustomRow(
                            onTap: () {
                              NavigatorHandler.push(EditProfileScreen());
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
                              NavigatorHandler.push(ContactScreen());
                            },
                            name: AppTranslate.contactUs.tr(),
                            prefixIcon: AppIcons.contact,
                            suffixIcon: isArabic
                                ? AppIcons.arrowChevronLeft
                                : AppIcons.arrowChevronRight,
                          ),
                          CustomRow(
                            onTap: () {
                              NavigatorHandler.push(AboutUsScreen());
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
                            onTap: () async {
                              final confirm = await DeleteUserDialog.show(
                                context,
                              );
                              if (confirm == true) {
                                await ref
                                    .read(deleteAccountProvider.notifier)
                                    .deleteAccount();
                                print(ref.read(deleteAccountProvider));
                              }
                            },
                            name: AppTranslate.deleteAccount.tr(),
                            prefixIcon: AppIcons.deleteUser,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              SizedBox(
                width: 167.w,
                height: 48.h,
                child: OutlinedButton(
                  onPressed: logoutState.isLoading
                      ? null
                      : () async {
                          final confirm = await LogoutUserDialog.show(context);
                          if (confirm != true) return;

                          final success = await ref
                              .read(logoutProvider.notifier)
                              .logout();

                          print("Success = $success");

                          if (!mounted) return;

                          if (success) {
                            ref.read(userProvider.notifier).refresh();

                            NavigatorHandler.pushAndRemoveUntil(LogInScreen());
                          }
                        },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: AppColors.darkGray),
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.h,
                      vertical: 0.w,
                    ),
                  ),
                  child: logoutState.isLoading
                      ? SizedBox(
                          width: 22.w,
                          height: 22.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.darkGray,
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              AppIcons.power,
                              width: 22.w,
                              height: 24.h,
                            ),
                            SizedBox(width: 13.w),
                            Text(
                              AppTranslate.logout.tr(),
                              style: AppTextStyles()
                                  .normalText()
                                  .textColorNormal(AppColors.darkGray),
                            ),
                          ],
                        ),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}
