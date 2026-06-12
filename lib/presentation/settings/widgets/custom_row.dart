import 'package:circle_mart_app/core/utils/app_colors.dart';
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
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              SvgPicture.asset(prefixIcon),

              const SizedBox(width: 16),

              Expanded(
                child: Text(
                  name,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: screenWidth * 0.035,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                ),
              ),

              const SizedBox(width: 10),

              suffixIcon != null
                  ? SvgPicture.asset(suffixIcon!)
                  : const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
