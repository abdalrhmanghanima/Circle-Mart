import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.iconPath,
    this.onPressed,
    this.backgroundColor = Colors.white, this.spacing,
  });

  final String? title;
  final String? iconPath;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final double? spacing;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: false,
      titleSpacing:spacing?? 0,

      title: title != null
          ? Text(
        title!,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      )
          : null,

      leading: iconPath != null
          ? Padding(
        padding: const EdgeInsets.only(right: 10, left: 8),
        child: IconButton(
          onPressed: onPressed,
          icon: SvgPicture.asset(iconPath!),
        ),
      )
          : null,
    );
  }
}