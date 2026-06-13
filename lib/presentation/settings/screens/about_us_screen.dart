import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/shared/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        title: 'عن التطبيق',
        iconPath: AppIcons.arrowRight,
        onPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16, top: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SvgPicture.asset(
                  AppIcons.closedLogo,
                  height: 45,
                  width: 45,
                ),
              ),
              SizedBox(height: 22),
              Center(
                child: SvgPicture.asset(
                  AppIcons.circleText,
                  height: 50,
                  width: 50,
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Text(
                  "Your Pucket Supermarket",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Row(
                textDirection: Directionality.of(context),
                children: [
                  SvgPicture.asset(AppIcons.rectangle),
                  SizedBox(width: 8),
                  Text(
                    "من نحن",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "هو ببساطة نص شكلي (بمعنى أن الغاية هي الشكل وليس\n المحتوى) ويُستخدم في صناعات المطابع ودور النشر. كان\n لوريم إيبسوم ولايزال المعيار للنص الشكلي منذ القرن\n الخامس عشر عندما قامت مطبعة مجهولة برص مجموعة من\n الأحرف بشكل عشوائي أخذتها من نص",
                textDirection: Directionality.of(context),
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
