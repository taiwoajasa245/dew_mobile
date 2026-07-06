import 'package:dew_mobile/src/core/theme/app_color_extension.dart';
import 'package:dew_mobile/src/core/typography/app_typo_extension.dart';
import 'package:flutter/material.dart';

// Extension on the build context
extension ContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  /// Returns the current theme's brightness.
  Brightness get brightness => theme.brightness;

  /// Returns the current theme used
  bool get isDarkMode =>
      MediaQuery.of(this).platformBrightness == Brightness.dark;

  /// Returns my custom  color scheme.
  AppThemeColorsExtension get color =>
      theme.extension<AppThemeColorsExtension>()!;

  /// Returns my custom text theme.
  AppTypographyExtension get textTheme =>
      theme.extension<AppTypographyExtension>()!;
}
