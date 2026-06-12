import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/core/utils/app_images.dart';
import 'package:circle_mart_app/presentation/settings/screens/about_us_screen.dart';
import 'package:circle_mart_app/presentation/settings/screens/contact_screen.dart';
import 'package:circle_mart_app/presentation/settings/screens/edit_profile_screen.dart';
import 'package:circle_mart_app/presentation/settings/widgets/custom_row.dart';
import 'package:circle_mart_app/presentation/settings/widgets/language_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Text(
              "المزيد",
              style: TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 24, left: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 115,
              width: 115,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.red, width: 1),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      AppImages.user,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    left: -14,
                    bottom: -10,
                    child: Container(
                      height: 38,
                      width: 38,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppIcons.edit,
                          height: 35,
                          width: 35,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 6),
            Text(
              "عبدالرحمن غنيمه",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.black,
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.offWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0, left: 27, right: 27),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Column(
                        children: [
                          SvgPicture.asset(AppIcons.star),
                          SizedBox(height: 12),
                          Text(
                            "النقاط",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Column(
                        children: [
                          SvgPicture.asset(AppIcons.favourite),
                          SizedBox(height: 18),
                          Text(
                            "المفضلة",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Column(
                        children: [
                          SvgPicture.asset(AppIcons.box),
                          SizedBox(height: 12),
                          Text(
                            "طلباتي",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 380,
              decoration: BoxDecoration(
                color: AppColors.offWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.only(right: 20, left: 20, top: 16),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        "الاعدادات",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray,
                        ),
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
                      name: "تعديل  الحساب",
                      prefixIcon: AppIcons.editTransparent,
                      suffixIcon: AppIcons.arrowLeft,
                    ),
                    CustomRow(
                      onTap: () async {
                        final language = await showModalBottomSheet<String>(
                          context: context,
                          builder: (context) {
                            return LanguageBottomSheet();
                          },
                        );
                        // if(language!=null){
                        //   languageController.text =language;
                        // }
                      },
                      name: "اللغة",
                      prefixIcon: AppIcons.language,
                      suffixIcon: AppIcons.arrowLeft,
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
                      name: "تواصل معنا",
                      prefixIcon: AppIcons.contact,
                      suffixIcon: AppIcons.arrowLeft,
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
                      name: "عن التطبيق",
                      prefixIcon: AppIcons.info,
                      suffixIcon: AppIcons.arrowLeft,
                    ),
                    CustomRow(
                      onTap: () {},
                      name: "تقييم التطبيق",
                      prefixIcon: AppIcons.rate,
                      suffixIcon: AppIcons.arrowLeft,
                    ),
                    CustomRow(
                      onTap: () {},
                      name: 'حذف الحساب',
                      prefixIcon: AppIcons.deleteUser,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: 160,
              height: 46,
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
                  textDirection: TextDirection.rtl,
                  children: [
                    SvgPicture.asset(AppIcons.power, width: 20, height: 20),
                    const SizedBox(width: 8),
                    const Text(
                      "تسجيل الخروج",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.darkGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
