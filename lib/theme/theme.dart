import 'theme_colors.dart';
import 'package:flutter/material.dart';

ThemeData appTheme() {
  final ThemeData base = ThemeData.light(
    useMaterial3: true,
  );
  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: ThemeColors.primary,
      onPrimary: ThemeColors.onPrimary,
      // secondary: secondary,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: ThemeColors.onPrimary,
        backgroundColor: ThemeColors.primary,
      ),
    ),
    // textSelectionTheme: const TextSelectionThemeData(
    //   selectionColor: primary,
    // ),
    appBarTheme: AppBarTheme(
      foregroundColor: base.colorScheme.onSurface,
      backgroundColor: base.colorScheme.surface,
    ),
    scaffoldBackgroundColor: base.colorScheme.surface,
  );
}
