import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  bool isArabicSelected = false;
  bool isEnglishSelected = false;
  String selectedLanguage = '';
  void selectArabic() {
    setState(() {
      isArabicSelected = true;
      isEnglishSelected = false;
      selectedLanguage = 'العربية';
    });
  }

  void selectEnglish() {
    setState(() {
      isArabicSelected = false;
      isEnglishSelected = true;
      selectedLanguage = 'الانجليزية';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          right: 24,
          left: 24,
          top: 24,
          bottom: 10,
        ),
        child: Column(
          children: [
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "اللغة",
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SvgPicture.asset(AppIcons.cancel),
                ],
              ),
            ),
            SizedBox(height: 30),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: selectArabic,
                    child: Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: isArabicSelected ? AppColors.red : Colors.white,
                        border: BoxBorder.all(color: AppColors.red),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'العربية',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: selectEnglish,
                    child: Container(
                      width: 25,
                      height: 25,
                      decoration: BoxDecoration(
                        color: isEnglishSelected ? AppColors.red : Colors.white,
                        border: BoxBorder.all(color: AppColors.red),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'English',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            CustomButton(
              text: "تأكيد",
              onPressed: () {
                Navigator.pop(context, selectedLanguage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
