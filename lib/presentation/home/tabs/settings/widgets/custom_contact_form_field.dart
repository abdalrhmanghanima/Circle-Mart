import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/app_theme/text_styles.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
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
    this.keyboardType,
    this.showUnderline = true,
    this.maxLines = 1, this.boxHeight,
  });

  final String hint;
  final String prefixIcon;
  final TextEditingController controller;
  final double? vertical;
  final double? horizontal;
  final double? boxHeight;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool showUnderline;
  final int maxLines;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: TextFormField(
        style: AppTextStyles()
            .normalText(fontSize: 16)
            .textColorBold(AppColors.black),
        maxLines: maxLines,
        validator: validator,
        controller: controller,
        keyboardType: keyboardType,
        textAlign: TextAlign.start,
        textAlignVertical: maxLines > 1
            ? TextAlignVertical.top
            : TextAlignVertical.center,
        textDirection: Directionality.of(context),
        decoration: InputDecoration(
          prefixIconConstraints: const BoxConstraints(
            minWidth: 20,
            minHeight: 20,
          ),
          hintText: hint,
          hintStyle: AppTextStyles()
              .normalText(fontSize: 16)
              .textColorNormal(AppColors.gray),
          prefixIcon: Padding(
            padding: EdgeInsetsDirectional.only(end: 8.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: boxHeight),
                SvgPicture.asset(
                  prefixIcon,
                  width: 25.w,
                  height: 25.w,
                ),
              ],
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: horizontal ?? 16,
            vertical: vertical ?? 16,
          ),

          border: showUnderline
              ? UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.grayLight,
              width: 1.5,
            ),
          )
              : InputBorder.none,

          enabledBorder: showUnderline
              ? UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.grayLight,
              width: 1.5,
            ),
          )
              : InputBorder.none,

          focusedBorder: showUnderline
              ? UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.grayLight,
              width: 1.5,
            ),
          )
              : InputBorder.none,

          errorBorder: showUnderline
              ? UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.red,
              width: 1,
            ),
          )
              : InputBorder.none,

          focusedErrorBorder: showUnderline
              ? UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppColors.red,
              width: 1,
            ),
          )
              : InputBorder.none,
        ),
      ),
    );
  }
}