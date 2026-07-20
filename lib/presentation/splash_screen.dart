import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/constants/pref_keys.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/helpers/pref_helper.dart';
import 'package:bookia_store_app/core/navigator/navigator.dart';
import 'package:bookia_store_app/core/resources/app_translate.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/auth/screens/landing_screen.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/home/screens/home_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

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
      NavigatorHandler.pushReplacement(LandingScreen());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomSvgIcon(
              assetName: AppIcons.bookia,
              width: 210.w,
              height: 66.h,
            ),
            SizedBox(height: 9.h),
            CustomText(
              title: AppTranslate.orderYourBookNow.tr(),
              fontSize: 18.sp,
            ),
          ],
        ),
      ),
    );
  }
}
