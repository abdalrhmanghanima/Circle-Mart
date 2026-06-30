import 'package:circle_mart_app/core/constants/pref_keys.dart';
import 'package:circle_mart_app/core/dimens/dimens.dart';
import 'package:circle_mart_app/core/extensions/num_extensions.dart';
import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/core/navigator/navigator.dart';
import 'package:circle_mart_app/core/utils/app_icons.dart';
import 'package:circle_mart_app/presentation/auth/login/screens/login_screen.dart';
import 'package:circle_mart_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:circle_mart_app/presentation/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final token = PrefHelper.getString(PrefKeys.token);
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    if (token != null && token.isNotEmpty) {
      NavigatorHandler.pushReplacement(HomeScreen());
    } else {
      NavigatorHandler.pushReplacement(LogInScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              AppIcons.splashBanner,
              width: Dimens.width,
              height: 154.h,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            top: 329.h,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomSvgIcon(
                  assetName: AppIcons.redLogo,
                  width: 61.w,
                  height: 37.h,
                ),
                SizedBox(height: 12.h),
                CustomSvgIcon(
                  assetName: AppIcons.circleTextLogo,
                  width: 135.w,
                  height: 60.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
