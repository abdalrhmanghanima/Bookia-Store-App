import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/dimens/dimens.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomProfileRow extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  const CustomProfileRow({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 54.h,
        width: Dimens.width,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.border)
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.only(start: 20.w,end: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(title: title,fontWeight: FontWeight.w400,fontSize: 18.sp,fontColor: AppColors.blackLight,),
              CustomSvgIcon(assetName: isArabic? AppIcons.backArrow :AppIcons.backArrowRight)
            ],
          ),
        ),
      ),
    );
  }
}
