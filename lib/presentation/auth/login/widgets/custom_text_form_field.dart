import 'package:circle_mart_app/core/app_theme/app_colors.dart';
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
        fontSize: 18,
        fontWeight: FontWeight.w600
      ),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.lightGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGray),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.circular(12),
        ),
        errorStyle: const TextStyle(color: AppColors.red),
        hintText: hintText,
          helperText: ' ',
        hintStyle: TextStyle(
          color:hintColor?? AppColors.black,
          fontSize: 16,
          fontWeight: FontWeight.w600
        ),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 21,
        )
      ),
    );
  }
}