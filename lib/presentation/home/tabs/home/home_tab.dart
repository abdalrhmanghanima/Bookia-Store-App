import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/custom_loading.dart';
import 'package:bookia_store_app/core/dimens/dimens.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/components/custom_network_image/custom_network_image.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/home/tabs/home/provider/get_home_data_provider.dart';
import 'package:bookia_store_app/presentation/home/widgets/custom_book_card.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeDataProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: Padding(
          padding: EdgeInsets.all(13.w),
          child: CustomSvgIcon(assetName: AppIcons.bookia, height: 30.h),
        ),
        leadingWidth: 100.w,
        actions: [
          Padding(
            padding: EdgeInsets.all(13.w),
            child: CustomSvgIcon(
              assetName: AppIcons.search,
              width: 24.w,
              height: 24.w,
            ),
          ),
        ],
      ),
      body: homeState.when(data: (data) {
        return Padding(
          padding: EdgeInsets.only(top: 25.h, left: 13.w, right: 13.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CarouselSlider(
                  options: CarouselOptions(
                    height: 150.h,
                    viewportFraction: 1,
                    autoPlay: true,
                  ),
                  items: data.sliders.map((slider){
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: CustomNetworkImage(
                        url: slider.image,
                        boxFit: BoxFit.cover,
                        width: Dimens.width,
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(height: 30.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomText(
                      title: "Best Seller",
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                SizedBox(height: 13.h),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: data.bestSellers.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 18.w,
                    mainAxisSpacing: 14.h,
                    mainAxisExtent: 293.h,
                  ),
                  itemBuilder: (context, index) {
                    final product = data.bestSellers[index];
                    return CustomBookCard(product: product,);
                  },
                )
              ],
            ),
          ),
        );
      },loading: () {
        return CustomLoading();
      },

        error: (error, stackTrace) {
          return Center(
            child: Text(error.toString()),
          );
        },),
    );
  }
}
