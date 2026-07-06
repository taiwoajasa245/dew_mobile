import 'package:dew_mobile/src/core/constants/const.dart';
import 'package:dew_mobile/src/core/theme/app_color_extension.dart';
import 'package:dew_mobile/src/core/theme/app_colors.dart';
import 'package:dew_mobile/src/core/typography/app_text_styles.dart';
import 'package:dew_mobile/src/core/typography/app_typo_extension.dart';
import 'package:flutter/material.dart';

ThemeData darkTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.surfacePrimaryDark,
  appBarTheme: AppBarTheme(backgroundColor: AppColors.surfacePrimaryDark),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.all(AppColors.surfacePrimaryDark),
    trackColor: WidgetStateProperty.all(AppColors.surfaceBrandDark),
  ),
  checkboxTheme: CheckboxThemeData(
    // fillColor: WidgetStateProperty.all(AppColors.surfaceBrandDark),
    // checkColor: WidgetStateProperty.all(AppColors.staticLight),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: AppColors.surfaceBrandDark,
    linearTrackColor: AppColors.surfaceBrandSecondaryDark,
    circularTrackColor: AppColors.surfaceBrandSecondaryDark,
    borderRadius: BorderRadius.circular(10),
    linearMinHeight: 6,
  ),
  iconTheme: IconThemeData(color: AppColors.textIconHighDark),
  extensions: [
    AppThemeColorsExtension(
      surfacePrimary: AppColors.surfacePrimaryDark,
      surfaceBrand: AppColors.surfaceBrandDark,
      surfaceBrandSecondary: AppColors.surfaceBrandSecondaryDark,
      surfaceError: AppColors.surfaceErrorDark,
      textIconHigh: AppColors.textIconHighDark,
      textIconMid: AppColors.textIconMidDark,
      border: AppColors.borderDark,
      staticGreen: AppColors.staticGreen,
      accent: AppColors.surfaceBrandSecondaryDark,
    ),
    AppTypographyExtension(
      heading1: AppTextStyles.heading1.copyWith(
        color: AppColors.textIconHighDark,
      ),
      heading2: AppTextStyles.heading2.copyWith(
        color: AppColors.textIconHighDark,
      ),
      heading3: AppTextStyles.heading3.copyWith(
        color: AppColors.textIconHighDark,
      ),
      heading4: AppTextStyles.heading4.copyWith(
        color: AppColors.textIconHighDark,
      ),
      body1: AppTextStyles.body1.copyWith(color: AppColors.textIconHighDark),
      body2: AppTextStyles.body2.copyWith(color: AppColors.textIconHighDark),
      body3: AppTextStyles.body3.copyWith(color: AppColors.textIconHighDark),
      body4: AppTextStyles.body4.copyWith(color: AppColors.textIconHighDark),
      paragraphBig: AppTextStyles.paragraphBig.copyWith(
        color: AppColors.textIconHighDark,
      ),
      paragraphRegular: AppTextStyles.paragraphRegular.copyWith(
        color: AppColors.textIconHighDark,
      ),
      paragraphMedium: AppTextStyles.paragraphMedium.copyWith(
        color: AppColors.textIconHighDark,
      ),
      paragraphSmall: AppTextStyles.paragraphSmall.copyWith(
        color: AppColors.textIconHighDark,
      ),
    ),
  ],
  fontFamily: kFontFamily,
);
