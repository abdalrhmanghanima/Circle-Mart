import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/CustomSvgIcon.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../components/custom_app_bar/custom_app_bar.dart';
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: (AppTranslate.aboutApp).tr(),
        iconPath:isArabic?AppIcons.arrowRight:AppIcons.arrowLeft,
        onPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16, top: 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child:
                CustomSvgIcon(assetName: AppIcons.closedLogo,
                  height: 38.h,
                  width: 62.w,)
              ),
              SizedBox(height: 22.h),
              Center(
                child:CustomSvgIcon(assetName:
                AppIcons.circleTextLogo,
                  height: 60.h,
                  width: 135.w,)
              ),
              SizedBox(height: 30.h),
              Row(
                textDirection: Directionality.of(context),
                children: [
                  CustomSvgIcon(assetName: AppIcons.rectangle,width: 13.w,height: 33.h,),
                  SizedBox(width: 8.w),
                  Text(
                    AppTranslate.aboutUs.tr(),
                    style: AppTextStyles().normalText(fontSize: 18).textColorBold(AppColors.black),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                "هو ببساطة نص شكلي (بمعنى أن الغاية هي الشكل وليس المحتوى) ويُستخدم في صناعات المطابع ودور النشر. كان لوريم إيبسوم ولايزال المعيار للنص الشكلي منذ القرن الخامس عشر عندما قامت مطبعة مجهولة برص مجموعة من الأحرف بشكل عشوائي أخذتها من نص",
                textDirection: Directionality.of(context),
                textAlign: TextAlign.start,
                style: AppTextStyles().normalText().textColorNormal(AppColors.gray),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
