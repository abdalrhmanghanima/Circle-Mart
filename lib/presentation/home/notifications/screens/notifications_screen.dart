import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/app_translate.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = context.locale.languageCode == "ar";
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        title: (AppTranslate.notifications).tr(),
        iconPath: isArabic ? AppIcons.arrowRight : AppIcons.arrowLeft,
        onPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.w),
          child: Column(
            children: [
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 3,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 95.h,
                      margin: EdgeInsets.only(bottom: 16.h),
                      decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(
                                  color: AppColors.grayLight
                              )
                          )
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("وريم ايبسوم هو نموذج افتراضي يوضع في التصاميم لتعرض على العميل ليتصور طريقه وضع النصوص بالتصاميم سواء كانت تصاميم مطبوعه ... بروشور او فلاير على سبيل المثال ... او نماذج مواقع انترنت",
                            style: AppTextStyles().normalText(fontSize: 12.sp).textColorNormal(AppColors.gray),
                            textAlign: TextAlign.start,
                          ),
                          SizedBox(height: 4.h,),
                          Row(
                            children: [
                              Text('5',style: AppTextStyles().normalText().textColorNormal(AppColors.red),),
                              SizedBox(width: 4.w,),
                              Text("د",style: AppTextStyles().normalText(fontSize: 14.sp).textColorNormal(AppColors.black),)
                            ],
                          )
                        ],
                      ),
                    );
                  },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
