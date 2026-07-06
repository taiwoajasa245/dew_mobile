import 'package:dew_mobile/src/core/constants/const.dart';
import 'package:dew_mobile/src/core/theme/app_color_extension.dart';
import 'package:dew_mobile/src/core/theme/app_colors.dart';
import 'package:dew_mobile/src/core/typography/app_text_styles.dart';
import 'package:dew_mobile/src/core/typography/app_typo_extension.dart';
import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.surfacePrimaryLight,
  appBarTheme: AppBarTheme(backgroundColor: AppColors.surfacePrimaryLight),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.all(AppColors.surfacePrimaryLight),
    trackColor: WidgetStateProperty.all(AppColors.surfaceBrandLight),
    trackOutlineColor: WidgetStateProperty.all(AppColors.surfaceBrandLight),
  ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStateProperty.all(AppColors.surfaceBrandLight),
    checkColor: WidgetStateProperty.all(AppColors.surfacePrimaryLight),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: AppColors.surfaceBrandLight,
    linearTrackColor: AppColors.surfaceBrandSecondaryLight,
    circularTrackColor: AppColors.surfaceBrandSecondaryLight,
    borderRadius: BorderRadius.circular(10),
    linearMinHeight: 6,
  ),
  iconTheme: IconThemeData(color: AppColors.textIconHighLight),
  extensions: [
    AppThemeColorsExtension(
      surfacePrimary: AppColors.surfacePrimaryLight,
      surfaceBrand: AppColors.surfaceBrandLight,
      surfaceBrandSecondary: AppColors.surfaceBrandSecondaryLight,
      surfaceError: AppColors.surfaceErrorLight,
      textIconHigh: AppColors.textIconHighLight,
      textIconMid: AppColors.textIconMidLight,
      border: AppColors.borderLight,
      staticGreen: AppColors.staticGreen,
      accent: AppColors.accentLight,
    ),

    AppTypographyExtension(
      heading1: AppTextStyles.heading1.copyWith(
        color: AppColors.textIconHighLight,
      ),
      heading2: AppTextStyles.heading2.copyWith(
        color: AppColors.textIconHighLight,
      ),
      heading3: AppTextStyles.heading3.copyWith(
        color: AppColors.textIconHighLight,
      ),
      heading4: AppTextStyles.heading4.copyWith(
        color: AppColors.textIconHighLight,
      ),
      body1: AppTextStyles.body1.copyWith(color: AppColors.textIconHighLight),
      body2: AppTextStyles.body2.copyWith(color: AppColors.textIconHighLight),
      body3: AppTextStyles.body3.copyWith(color: AppColors.textIconHighLight),
      body4: AppTextStyles.body4.copyWith(color: AppColors.textIconHighLight),
      paragraphBig: AppTextStyles.paragraphBig.copyWith(
        color: AppColors.textIconHighLight,
      ),
      paragraphRegular: AppTextStyles.paragraphRegular.copyWith(
        color: AppColors.textIconHighLight,
      ),
      paragraphMedium: AppTextStyles.paragraphMedium.copyWith(
        color: AppColors.textIconHighLight,
      ),
      paragraphSmall: AppTextStyles.paragraphSmall.copyWith(
        color: AppColors.textIconHighLight,
      ),
    ),
  ],
  fontFamily: kFontFamily,
);
