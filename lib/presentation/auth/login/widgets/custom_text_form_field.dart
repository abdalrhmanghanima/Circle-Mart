import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.readOnly = false,
    this.validator,
    this.onTap,
    this.keyboardType,
    this.textAlign = TextAlign.end, this.hintColor,
  });

  final TextEditingController controller;
  final String? hintText;
  final Color? hintColor;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool readOnly;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      textAlign: textAlign,
      readOnly: readOnly,
      validator: validator,
      onTap: onTap,
      keyboardType: keyboardType,
      style: TextStyle(
        color: AppColors.black,
        fontSize: 18.sp,
        fontWeight: FontWeight.w600
      ),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: AppColors.lightGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(12.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(12.r),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.circular(12.r),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.circular(12.r),
        ),
        errorStyle: const TextStyle(color: AppColors.red),
        hintText: hintText,
          helperText: null,
        hintStyle: TextStyle(
          color: hintColor?? AppColors.black,
          fontSize: 16.sp,
          fontWeight: FontWeight.w600
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 21.h,
        )
      ),
    );
  }
}