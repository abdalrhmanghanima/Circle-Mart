import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class CustomDottedDivider extends StatelessWidget {
  const CustomDottedDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      dashPattern: const [2, 2],
      color: AppColors.borderGray,
      strokeWidth: 1,
      customPath: (size) => Path()
        ..moveTo(0, size.height / 2)
        ..lineTo(size.width, size.height / 2),
      child: SizedBox(height: 1.h,width: Dimens.width,),
    );
  }
}