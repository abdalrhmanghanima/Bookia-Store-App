import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/custom_loading.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/navigator/navigator.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/core/utils/app_images.dart';
import 'package:bookia_store_app/presentation/auth/provider/logout/logout_provider.dart';
import 'package:bookia_store_app/presentation/auth/screens/landing_screen.dart';
import 'package:bookia_store_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:bookia_store_app/presentation/components/custom_asset_image/custom_asset_image.dart';
import 'package:bookia_store_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/home/tabs/profile/provider/get_profile_provider.dart';
import 'package:bookia_store_app/presentation/home/widgets/custom_profile_row.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = context.locale.languageCode == "ar";
    final profile = ref.watch(getProfileProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        actions: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 16.w),
            child: InkWell(
              onTap: () async {
                final success = await ref
                    .read(logoutProvider.notifier)
                    .logout();
                if (success) {
                  NavigatorHandler.pushAndRemoveUntil(LandingScreen());
                }
              },
              child: CustomSvgIcon(
                assetName: isArabic ? AppIcons.exitLeft : AppIcons.exit,
              ),
            ),
          ),
        ],
        title: "Profile",
        fontSize: 24.sp,
        centerTitle: true,
      ),
      body: profile.when(
        data: (data) {
          return Padding(
            padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 12.w, right: 12.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(100.r),
                        child: data?.data.image == null
                            ? CustomAssetImage(
                                assetName: AppImages.user,
                                width: 80.w,
                                height: 80.w,
                              )
                            : CustomNetworkImage(
                                url: data?.data.image,
                                width: 80.w,
                                height: 80.w,
                              ),
                      ),
                      SizedBox(width: 13.w),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            title: data?.data.name,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(width: 6.w),
                          CustomText(
                            title: data?.data.email,
                            fontWeight: FontWeight.w400,
                            fontColor: AppColors.gray,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 35.h),
                CustomProfileRow(title: "My Orders", onTap: () {}),
                SizedBox(height: 10.h),
                CustomProfileRow(title: "Edit Profile", onTap: () {}),
                SizedBox(height: 10.h),
                CustomProfileRow(title: "Reset Password", onTap: () {}),
                SizedBox(height: 10.h),
                CustomProfileRow(title: "FAQ", onTap: () {}),
                SizedBox(height: 10.h),
                CustomProfileRow(title: "Contact Us", onTap: () {}),
                SizedBox(height: 10.h),
                CustomProfileRow(title: "Privacy & Terms", onTap: () {}),
              ],
            ),
          );
        },
        error: (error, stack) {
          return Center(child: Text(error.toString()));
        },
        loading: () {
          return CustomLoading();
        },
      ),
    );
  }
}
