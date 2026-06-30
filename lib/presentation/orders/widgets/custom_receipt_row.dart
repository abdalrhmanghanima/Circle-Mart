import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:flutter/material.dart';

class CustomReceiptRow extends StatelessWidget {
  final String helperText;
  final String text;
  final String iconPath;
  final double? iconWidth;
  final double? iconHeight;
  final double? iconPadding;
  const CustomReceiptRow({super.key, required this.helperText, required this.text, required this.iconPath, this.iconWidth, this.iconHeight, this.iconPadding});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start:iconPadding?? 0),
          child: CustomSvgIcon(
            assetName: iconPath,
            width:iconWidth ?? 20.w,
            height:iconHeight?? 20.w,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                helperText,
                style: AppTextStyles()
                    .normalText(fontSize: 12.sp)
                    .textColorNormal(AppColors.gray),
              ),
              Text(
                text,
                style: AppTextStyles().normalText(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
