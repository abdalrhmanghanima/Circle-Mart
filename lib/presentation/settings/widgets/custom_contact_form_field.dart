import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomContactFormField extends StatelessWidget {
  const CustomContactFormField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    required this.controller,
    this.vertical,
    this.horizontal,
    this.validator,
  });
  final String hint;
  final String prefixIcon;
  final TextEditingController controller;
  final double? vertical;
  final double? horizontal;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: TextFormField(
        validator: validator,
        controller: controller,
        textAlign: TextAlign.start,
        textDirection: Directionality.of(context),
        decoration: InputDecoration(
          prefixIconConstraints: const BoxConstraints(
            minWidth: 20,
            minHeight: 20,
          ),
          hintText: hint,
          hintStyle: TextStyle(fontSize: 16, color: AppColors.gray),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8),
            child: SvgPicture.asset(prefixIcon, width: 25, height: 25),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontal ?? 16,
            vertical: vertical ?? 16,
          ),
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.grayLight, width: 1.5),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.grayLight, width: 1.5),
          ),

          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.grayLight, width: 1.5),
          ),

          errorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.red, width: 1),
          ),

          focusedErrorBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.red, width: 1),
          ),
        ),
      ),
    );
  }
}
