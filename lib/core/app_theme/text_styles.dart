import 'package:bookia_store_app/core/app_theme/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../main.dart';

String get currentLang =>
    navigatorKey.currentContext?.locale.languageCode ?? 'ar';

class AppTextStyles {
  TextStyle normalText({
    double fontSize = 14,
    TextDecoration decoration = TextDecoration.none,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontFamily: 'DMSerifDisplay',
      decoration: decoration,
      decorationColor: AppColors.gray,
    );
  }
}

extension TextStyleExtension on TextStyle {
  TextStyle textColorNormal(Color color) => copyWith(
    color: color,
    fontFamily: 'DMSerifDisplay',
  );

  TextStyle textColorBold(Color color) => copyWith(
    color: color,
    fontFamily: 'DMSerifDisplay',
    fontWeight: FontWeight.bold,
  );

  TextStyle textColorNormalDecoration(
      Color color,
      Color decoration,
      ) =>
      copyWith(
        color: color,
        fontFamily: 'DMSerifDisplay',
        decorationColor: decoration,
        decoration: TextDecoration.underline,
      );

  TextStyle textColorBoldDecoration(
      Color color,
      Color decoration,
      ) =>
      copyWith(
        color: color,
        fontFamily: 'DMSerifDisplay',
        fontWeight: FontWeight.bold,
        decorationColor: decoration,
        decoration: TextDecoration.underline,
      );
}