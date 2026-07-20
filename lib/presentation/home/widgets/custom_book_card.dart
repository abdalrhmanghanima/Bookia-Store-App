import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/domain/home/entities/product_entity.dart';
import 'package:bookia_store_app/presentation/components/custom_button/custom_button.dart';
import 'package:bookia_store_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/product_details/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomBookCard extends ConsumerWidget {
  final ProductEntity product;
  const CustomBookCard({super.key,required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(
              productId: product.id,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 12.h, left: 11.w, right: 11.w,bottom: 12.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(10.r),
                child: CustomNetworkImage(
                  url: product.image,
                  width: double.infinity,
                  height: 174.h,
                ),
              ),
              SizedBox(height: 21.h),
              CustomText(
                title: product.name,
                fontSize: 18.sp,
                fontWeight: FontWeight.w400,
                maxLines: 1,
              ),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    title: "₹${product.priceAfterDiscount.toInt()}",
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                  ),
                  CustomButton(
                    title: "Buy",
                    onTap: () {},
                    bg: AppColors.black,
                    width: 72.w,
                    height: 28.h,
                    radius: 4.r,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
