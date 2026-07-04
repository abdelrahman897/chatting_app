import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/font_manager.dart';
import 'package:chatting_app/core/theme/custom_color_scheme.dart';
import 'package:flutter/material.dart';


abstract final class AppTextTheme {
  AppTextTheme._();

  static TextTheme textTheme(CustomColorScheme colors) => TextTheme(
    displayLarge: TextStyle(
      fontSize: FontSize.s57,
      fontWeight: FontWeightManager.regular,
      color: colors.secondaryText,
    ),
    displayMedium: TextStyle(
      fontSize: FontSize.s45,
      fontWeight: FontWeightManager.regular,
      color: colors.secondaryText,
    ),
    displaySmall: TextStyle(
      fontSize: FontSize.s36,
      fontWeight: FontWeightManager.regular,
      color: colors.secondaryText,
    ),

    headlineLarge: TextStyle(
      fontSize: FontSize.s32,
      fontWeight: FontWeightManager.bold,
      color: colors.secondaryText,
    ),
    headlineMedium: TextStyle(
      fontSize: FontSize.s28,
      fontWeight: FontWeightManager.bold,
      color: colors.secondaryText,
    ),
    headlineSmall: TextStyle(
      fontSize: FontSize.s24,
      fontWeight: FontWeightManager.bold,
      color: colors.secondaryText,
    ),

    titleLarge: TextStyle(
      fontSize: FontSize.s22,
      fontWeight: FontWeightManager.bold,
      color: colors.secondaryText,
    ),
    titleMedium: TextStyle(
      fontSize: FontSize.s16,
      fontWeight: FontWeightManager.bold,
      color: colors.secondaryText,
    ),
    titleSmall: TextStyle(
      fontSize: FontSize.s14,
      fontWeight: FontWeightManager.bold,
      color: colors.secondaryText,
    ),

    bodyLarge: TextStyle(
      fontSize: FontSize.s16,
      fontWeight: FontWeightManager.regular,
      color: ColorManager.grey,
    ),
    bodyMedium: TextStyle(
      fontSize: FontSize.s14,
      fontWeight: FontWeightManager.regular,
      color: colors.secondaryText,
    ),
    bodySmall: TextStyle(
      fontSize: FontSize.s12,
      fontWeight: FontWeightManager.regular,
      color: colors.secondaryText,
    ),

    labelLarge: TextStyle(
      fontSize: FontSize.s14,
      fontWeight: FontWeightManager.medium,
      color: colors.secondaryText,
    ),
    labelMedium: TextStyle(
      fontSize: FontSize.s12,
      fontWeight: FontWeightManager.medium,
      color: colors.secondaryText,
    ),
    labelSmall: TextStyle(
      fontSize: FontSize.s11,
      fontWeight: FontWeightManager.medium,
      color: colors.secondaryText,
    ),
  );
}
