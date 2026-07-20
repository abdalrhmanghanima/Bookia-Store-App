import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/dimens/dimens.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/navigator/navigator.dart';
import 'package:bookia_store_app/core/resources/app_translate.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/auth/provider/login/login_provider.dart';
import 'package:bookia_store_app/presentation/auth/screens/register_screen.dart';
import 'package:bookia_store_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:bookia_store_app/presentation/components/custom_button/custom_button.dart';
import 'package:bookia_store_app/presentation/components/custom_svg/custom_svg_icon.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/components/inputs/custom_text_form.dart';
import 'package:bookia_store_app/presentation/home/screens/home_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final loginState = ref.watch(loginProvider);
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        showToolBar: true,
        iconPath: isArabic ? AppIcons.backArrowRight : AppIcons.backArrow,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 28.h, left: 24.w, right: 24.w),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          title: "Welcome back! Glad\nto see you, Again!",
                          fontWeight: FontWeight.w400,
                          maxLines: 2,
                          fontSize: 30.sp,
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(height: 32.h),
                        CustomTextFormField(
                          controller: emailController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Enter Email";
                            }

                            if (!RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            ).hasMatch(value.trim())) {
                              return "Invalid Email";
                            }

                            return null;
                          },
                          hint: "Enter your email",
                        ),
                        SizedBox(height: 15.h),
                        CustomTextFormField(
                          controller: passwordController,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please enter your password";
                            }

                            if (value.length < 8) {
                              return "Password must be at least 8 characters";
                            }

                            return null;
                          },
                          hint: "Enter your password",
                        ),
                        SizedBox(height: 13.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            CustomText(
                              title: "Forgot Password?",
                              fontColor: AppColors.darkGray,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        SizedBox(height: 30.h),
                        CustomButton(
                          isLoading: loginState.isLoading,
                          title: AppTranslate.login.tr(),
                          onTap: () async {
                            if (!formKey.currentState!.validate()) return;
                            final success = await ref
                                .read(loginProvider.notifier)
                                .login(
                                  email: emailController.text,
                                  password: passwordController.text,
                                );
                            if (!mounted) return;
                            if (success) {
                              NavigatorHandler.pushAndRemoveUntil(HomeScreen());
                            }
                          },
                          bg: AppColors.buttonPrimary,
                          radius: 8.r,
                        ),
                        SizedBox(height: 34.h),
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                height: 1.h,
                                color: AppColors.border,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 45.w, right: 45.w),
                              child: CustomText(
                                title: "or",
                                fontWeight: FontWeight.w400,
                                fontColor: AppColors.darkGray,
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                height: 1.h,
                                color: AppColors.border,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 21.h),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            alignment: Alignment.center,
                            width: Dimens.width,
                            height: 56.h,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              border: Border.all(color: AppColors.border),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomSvgIcon(
                                  assetName: AppIcons.google,
                                  width: 26.w,
                                  height: 26.w,
                                ),
                                SizedBox(width: 9.w),
                                CustomText(
                                  title: "Sign in with Google",
                                  fontColor: AppColors.darkGray,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              title: "Don’t have an account?",
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(width: 4.w),
                            InkWell(
                              onTap: () =>
                                  NavigatorHandler.push(RegisterScreen()),
                              child: CustomText(
                                title: "Register Now",
                                fontWeight: FontWeight.w400,
                                fontColor: AppColors.buttonPrimary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 27.h),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
