import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/custom_loading.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:bookia_store_app/presentation/components/custom_button/custom_button.dart';
import 'package:bookia_store_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/product_details/provider/product_details_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final int productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(productDetailsProvider(productId));
    final isArabic = context.locale.languageCode == "ar";
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.backArrowRight : AppIcons.backArrow,
        actions: [
          Padding(
            padding: EdgeInsets.all(13.w),
            child: CustomSvgIcon(
              assetName: AppIcons.bookMark,
              width: 24.w,
              height: 24.w,
            ),
          ),
        ],
      ),
      body: productState.when(
        data: (data) {
          return Padding(
            padding: EdgeInsetsDirectional.only(
              start: 24.w,
              end: 22.w,
              top: 30.h,
              bottom: 19.h,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(7.r),
                            child: CustomNetworkImage(
                              url: data.image,
                              width: 183.w,
                              height: 271.h,
                            ),
                          ),
                          SizedBox(height: 11.h),
                          CustomText(
                            title: data.name,
                            fontSize: 30.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(height: 20.h),
                          Expanded(
                            child: CustomText(
                              title: data.description,
                              fontWeight: FontWeight.w400,
                              fontSize: 12.sp,
                            ),
                          ),
                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                title: "₹${data.priceAfterDiscount.toInt()}",
                                fontWeight: FontWeight.w400,
                                fontSize: 24.sp,
                              ),
                              CustomButton(
                                title: "Add To Cart",
                                onTap: () {},
                                bg: AppColors.black,
                                fontSize: 20.sp,
                                width: 212.w,
                                height: 56.h,
                                radius: 8.r,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
        loading: () {
          return CustomLoading();
        },

        error: (error, stackTrace) {
          return Center(child: Text(error.toString()));
        },
      ),
    );
  }
}
