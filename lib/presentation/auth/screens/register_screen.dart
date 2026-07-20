import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:bookia_store_app/core/extensions/num_extensions.dart';
import 'package:bookia_store_app/core/navigator/navigator.dart';
import 'package:bookia_store_app/core/resources/app_translate.dart';
import 'package:bookia_store_app/core/utils/app_icons.dart';
import 'package:bookia_store_app/presentation/auth/provider/register/register_provider.dart';
import 'package:bookia_store_app/presentation/auth/screens/login_screen.dart';
import 'package:bookia_store_app/presentation/components/custom_app_bar/custom_app_bar.dart';
import 'package:bookia_store_app/presentation/components/custom_button/custom_button.dart';
import 'package:bookia_store_app/presentation/components/custom_text/custom_text.dart';
import 'package:bookia_store_app/presentation/components/inputs/custom_text_form.dart';
import 'package:bookia_store_app/presentation/home/screens/home_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == "ar";
    final registerState = ref.watch(registerProvider);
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
                          title: "Hello! Register to get\nstarted",
                          fontWeight: FontWeight.w400,
                          maxLines: 2,
                          fontSize: 30.sp,
                          textAlign: TextAlign.start,
                        ),
                        SizedBox(height: 32.h),
                        CustomTextFormField(
                          controller: nameController,
                          validator: (value) {
                            if (value == null || value
                                .trim()
                                .isEmpty) {
                              return "Name is Required";
                            }

                            if (value
                                .trim()
                                .length < 2) {
                              return "Invalid Name";
                            }

                            return null;
                          },
                          hint: "Username",
                        ),
                        SizedBox(height: 11.h),
                        CustomTextFormField(
                          controller: emailController,
                          validator: (value) {
                            if (value == null || value
                                .trim()
                                .isEmpty) {
                              return "Enter Email";
                            }

                            if (!RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                            ).hasMatch(value.trim())) {
                              return "Invalid Email";
                            }

                            return null;
                          },
                          hint: "Email",
                        ),
                        SizedBox(height: 11.h),
                        CustomTextFormField(
                          controller: passwordController,
                          validator: (value) {
                            if (value == null || value
                                .trim()
                                .isEmpty) {
                              return "Please enter your password";
                            }

                            if (value.length < 8) {
                              return "Password must be at least 8 characters";
                            }

                            return null;
                          },
                          hint: "Password",
                        ),

                        SizedBox(height: 11.h),

                        CustomTextFormField(
                          controller: confirmPasswordController,
                          validator: (value) {
                            if (value == null || value
                                .trim()
                                .isEmpty) {
                              return "Please confirm your password";
                            }

                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }

                            return null;
                          },
                          hint: "Confirm password",
                        ),
                        SizedBox(height: 30.h),
                        CustomButton(
                          isLoading: registerState.isLoading,
                          title: AppTranslate.register.tr(),
                          onTap: ()async {
                            if (!formKey.currentState!.validate()) return;
                            final success =await ref.read(registerProvider.notifier).register(
                                name: nameController.text,
                                email: emailController.text,
                                password: passwordController.text,
                                passwordConfirmation: confirmPasswordController.text
                            );
                            if(!mounted)return;
                            if (success){
                              NavigatorHandler.pushAndRemoveUntil(HomeScreen());
                            }
                          },
                          bg: AppColors.buttonPrimary,
                        ),
                        Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                              title: "Already have an account?",
                              fontWeight: FontWeight.w400,
                            ),
                            SizedBox(width: 4.w),
                            InkWell(
                              onTap: () => NavigatorHandler.push(LoginScreen()),
                              child: CustomText(
                                title: "Login Now",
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
