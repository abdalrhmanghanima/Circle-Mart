import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        actions: [
          Text(
            'عن التطبيق',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 14),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset(AppIcons.arrowRight),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 16,left: 16,top: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SvgPicture.asset(AppIcons.closedLogo, height: 45, width: 45),
              SizedBox(height: 22),
              SvgPicture.asset(AppIcons.circleText, height: 50, width: 50),
              SizedBox(height: 8),
              Text(
                "Your Pucket Supermarket",
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 30,),
              Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                    children: [
                      SvgPicture.asset(AppIcons.rectangle),
                      SizedBox(width: 8,),
                      Text("من نحن",style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.black
                      ),)
                    ],
                  )
              ),
              SizedBox(height: 20,),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "هو ببساطة نص شكلي (بمعنى أن الغاية هي الشكل وليس\n المحتوى) ويُستخدم في صناعات المطابع ودور النشر. كان\n لوريم إيبسوم ولايزال المعيار للنص الشكلي منذ القرن\n الخامس عشر عندما قامت مطبعة مجهولة برص مجموعة من\n الأحرف بشكل عشوائي أخذتها من نص",
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
