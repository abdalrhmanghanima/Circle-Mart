import 'package:circle_mart_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    this.label,
    this.textInputType,
    this.hintText,
    this.vertical,
    this.horizontal,
    this.validator,
    required this.textAlign,
  });

  final TextEditingController controller;
  final String? label;
  final TextInputType? textInputType;
  final TextAlign textAlign;
  final String? hintText;
  final double? vertical;
  final double? horizontal;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text(
        //   label,
        //   style: TextStyle(
        //     color: Colors.black,
        //     fontSize: 16,
        //     fontWeight: FontWeight.w500,
        //   ),
        // ),
        SizedBox(height: 8),
        TextFormField(
          validator: validator,
          controller: controller,
          keyboardType: textInputType,
          cursorColor: Colors.black,
          cursorHeight: 28,
          textDirection: TextDirection.rtl,
          textAlign: textAlign,
          style: TextStyle(
            color: AppColors.black,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
          decoration: InputDecoration(
            hintText: hintText ?? "",
            hintStyle: TextStyle(
              color: AppColors.gray,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: horizontal ?? 16,
              vertical: vertical ?? 22,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.grayLight),
              borderRadius: BorderRadius.circular(8),
            ),

            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.grayLight, width: 1.5),
              borderRadius: BorderRadius.circular(8),
            ),

            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.grayLight),
              borderRadius: BorderRadius.circular(8),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.grayLight, width: 1.5),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}