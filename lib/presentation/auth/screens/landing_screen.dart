import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/dimens/dimens.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/navigator/navigator.dart';
import 'package:bookia_store_app/core/resources/app_translate.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/core/utils/app_images.dart';
import 'package:bookia_store_app/presentation/auth/screens/login_screen.dart';
import 'package:bookia_store_app/presentation/auth/screens/register_screen.dart';
import 'package:bookia_store_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:bookia_store_app/presentation/components/custom_button/custom_button.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          CustomAssetImage(
            assetName: AppImages.landing,
            width: Dimens.width,
            height: Dimens.height,
          ),
          Positioned(
            top: 135.h,
            left: 83.w,
            child: Column(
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
          Positioned(
            bottom: 94.h,
            left: 22.w,
            right: 22.w,
            child: Column(
              children: [
                CustomButton(
                  title: AppTranslate.login.tr(),
                  onTap: () {
                    NavigatorHandler.push(LoginScreen());
                  },
                  bg: AppColors.buttonPrimary,
                  radius: 8.r,
                ),
                SizedBox(height: 15.h),
                CustomButton(
                  title: AppTranslate.register.tr(),
                  onTap: () {
                    NavigatorHandler.push(RegisterScreen());
                  },
                  bg: AppColors.white,
                  fontColor: AppColors.black,
                  radius: 8.r,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
