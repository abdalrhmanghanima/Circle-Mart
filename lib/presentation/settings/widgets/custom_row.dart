import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomRow extends StatelessWidget {
  final VoidCallback onTap;
  final String name;
  final String prefixIcon;
  final String? suffixIcon;

  const CustomRow({
    super.key,
    required this.onTap,
    required this.name,
    required this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: GestureDetector(
        onTap: onTap,
        child:Row(
          textDirection: Directionality.of(context),
            children: [
              SvgPicture.asset(prefixIcon),

               SizedBox(width: 16.w),

              Expanded(
                child: Text(
                  name,
                  textAlign: TextAlign.start,
                  style: AppTextStyles().normalText(),
                ),
              ),

              SizedBox(width: 10.w),

              suffixIcon != null
                  ? SvgPicture.asset(suffixIcon!)
                  : const SizedBox(),
            ],
          ),

      ),
    );
  }
}
