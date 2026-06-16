

import 'package:circle_mart_app/core/app_theme/app_colors.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/resources/font_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/dimens/dimens.dart';
import '../custom_text/custom_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final double? fontSize;
  final Color? fontColor;
  final bool? showBackArrow;
  final bool? centerTitle;
  final List<Widget>? actions;
  final bool? showToolBar;
  final double? elevation;
  final Color? bgColor;
  final SystemUiOverlayStyle? systemUiOverlayStyle;
  final String? iconPath;
  final VoidCallback? onPressed;
  final double? spacing;



  const CustomAppBar(
      {super.key,
      this.title,
      this.fontSize,
      this.fontColor,
      this.showBackArrow,
      this.centerTitle,
      this.actions,
      this.showToolBar,
      this.elevation,
      this.bgColor,
      this.systemUiOverlayStyle,
        this.iconPath,
        this.onPressed, this.spacing,
      });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing:spacing?? 0,
      backgroundColor: AppColors.primary,
      leading: iconPath != null
          ? Padding(
        padding: const EdgeInsets.only(right: 10, left: 8),
        child: IconButton(
          onPressed: onPressed,
          icon: SvgPicture.asset(iconPath!),
        ),
      )
          : null,
      elevation: elevation,
      systemOverlayStyle: systemUiOverlayStyle,
      title: CustomText(
        title: title ?? '',
        fontSize: fontSize ?? AppFonts.font_18,
        fontColor: fontColor??AppColors.black,
        fontWeight: FontWeight.bold,
      ),
      centerTitle: centerTitle??false,
      actions: actions,
      automaticallyImplyLeading: showBackArrow??true,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(Dimens.width, showToolBar == true ? 60.h : 0);
}
