import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/home/provider/bottom_nav_provider.dart';
import 'package:bookia_store_app/presentation/home/tabs/home/home_tab.dart';
import 'package:bookia_store_app/presentation/home/tabs/profile/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final List<Widget> screens = [
    HomeTab(),
    BookMarkTab(),
    CartTab(),
    ProfileTab(),
  ];
  @override
  Widget build(BuildContext context) {
    final currentScreen= ref.watch(bottomNavProvider);
    return Scaffold(
      body: IndexedStack(index: currentScreen, children: screens),
      bottomNavigationBar: Container(
        height: 65.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          elevation: 0,
          backgroundColor: AppColors.white,
          type: BottomNavigationBarType.fixed,
          currentIndex: currentScreen,
          onTap: (index) => ref.read(bottomNavProvider.notifier).state=index,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedFontSize: 0,
          unselectedFontSize: 0,
          items: [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: SizedBox(
                  height: 24.w,
                  width: 24.w,
                  child: SvgPicture.asset(
                    AppIcons.home,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 0 ? AppColors.buttonPrimary : AppColors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: SizedBox(
                  height: 24.w,
                  width: 24.w,
                  child: SvgPicture.asset(
                    AppIcons.bookMark,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 1 ? AppColors.buttonPrimary : AppColors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: SizedBox(
                  height: 24.w,
                  width: 24.w,
                  child: SvgPicture.asset(
                    AppIcons.cart,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 2 ? AppColors.buttonPrimary : AppColors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: SizedBox(
                  height: 24.w,
                  width: 24.w,
                  child: SvgPicture.asset(
                    AppIcons.profile,
                    colorFilter: ColorFilter.mode(
                      currentScreen == 3 ? AppColors.buttonPrimary : AppColors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}


class CartTab extends StatelessWidget {
  const CartTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('CartTab')));
  }
}
class BookMarkTab extends StatelessWidget {
  const BookMarkTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('BookMarkTab')));
  }
}
