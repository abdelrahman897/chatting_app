import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/font_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/theme/custom_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

/// Component-level theme overrides.
abstract final class AppComponentThemes {
  AppComponentThemes._();

  // AppBar

  static AppBarTheme appBarTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => AppBarTheme(
    leadingWidth: AppWidth.w8,
    backgroundColor: colors.primary,
    foregroundColor: colors.foreground,
    actionsPadding: EdgeInsets.symmetric(horizontal: AppWidth.w8),
    elevation: 0,
    scrolledUnderElevation: 1,
    centerTitle: true,
    titleTextStyle: textTheme.titleLarge?.copyWith(color: colors.button),
    actionsIconTheme: IconThemeData(color: colors.button),
  );

  // ElevatedButton
  static ElevatedButtonThemeData elevatedButtonTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      alignment: Alignment.center,
      padding: EdgeInsets.all(AppHeight.h16),
      elevation: 0,
    ),
  );

  // OutlinedButton
  static OutlinedButtonThemeData outlinedButtonTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: colors.foreground,
      minimumSize: Size(AppHeight.h88, AppHeight.h52),
      side: BorderSide(color: colors.primary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.r12)),
      ),
      textStyle: textTheme.titleMedium,
    ),
  );

  // TextButton
  static TextButtonThemeData textButtonTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: colors.secondaryText,
      textStyle: TextStyle(
        fontSize: FontSize.s18,
        fontFamily: FontConstants.cairoFontFamily,
      ),
    ),
  );

  // InputDecoration (TextField)
  static InputDecorationTheme inputDecorationTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => InputDecorationTheme(
    contentPadding: EdgeInsets.only(bottom: AppWidth.w8),
    border: UnderlineInputBorder(
      borderSide: BorderSide(width: 1.5, color: colors.outLine),
    ),
    enabledBorder: UnderlineInputBorder(
      borderSide: BorderSide(width: 1.5, color: colors.outLine),
    ),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(width: 1.5, color: colors.button),
    ),
    errorBorder: UnderlineInputBorder(
      borderSide: BorderSide(width: 1.5, color: ColorManager.red),
    ),
    focusedErrorBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ColorManager.red, width: 2),
    ),
    labelStyle: textTheme.bodyLarge?.copyWith(color: colors.secondaryText),
    hintStyle: textTheme.bodyLarge,
    errorStyle: textTheme.labelMedium?.copyWith(color: ColorManager.red),
  );

  // Card
  static CardThemeData cardTheme(CustomColorScheme colors) => CardThemeData(
    color: colors.primary,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.r12)),
    ),
    margin: EdgeInsets.symmetric(
      horizontal: AppWidth.w16,
      vertical: AppHeight.h8,
    ),
  );

  // BottomNavigationBar
  static BottomNavigationBarThemeData bottomNavBarTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => BottomNavigationBarThemeData(
    backgroundColor: colors.button,
    selectedItemColor: ColorManager.white,
    unselectedItemColor: ColorManager.white,
    type: BottomNavigationBarType.fixed,
    elevation: 0,
    showSelectedLabels: true,
    showUnselectedLabels: false,
  );

  // Divider
  static DividerThemeData dividerTheme(CustomColorScheme colors) =>
      DividerThemeData(color: ColorManager.lightWhite, thickness: 1);

  // SnackBar
  static SnackBarThemeData snackBarTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => SnackBarThemeData(
    backgroundColor: colors.primary,
    contentTextStyle: textTheme.bodyMedium,
    actionTextColor: colors.primary,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.r12)),
    ),
  );

  // Dialog
  static DialogThemeData dialogTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => DialogThemeData(
    backgroundColor: colors.primary,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadius.r12)),
    ),
    titleTextStyle: textTheme.titleLarge,
  );

  // FloatingActionButton
  static FloatingActionButtonThemeData fabTheme(CustomColorScheme colors) =>
      FloatingActionButtonThemeData(
        backgroundColor: colors.primary,
        foregroundColor: colors.container,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.r16)),
        ),
      );

  // Drawer
  static DrawerThemeData drawerTheme(CustomColorScheme colors) =>
      DrawerThemeData(backgroundColor: colors.primary, elevation: 0);
  // CircularProgressIndicator
  static ProgressIndicatorThemeData progressIndicatorTheme(
    CustomColorScheme colors,
  ) => ProgressIndicatorThemeData(color: colors.button);

  static PinTheme defaultPinTheme(
    CustomColorScheme colors,
    TextTheme textTheme,
  ) => PinTheme(
    width: AppWidth.w56,
    height: AppHeight.h60,
    textStyle: textTheme.titleMedium,
    decoration: BoxDecoration(
      color: ColorManager.grey,
      borderRadius: BorderRadius.circular(AppRadius.r12),
      border: Border.all(color: colors.secondaryText, width: 1.5),
    ),
  );
  static PinTheme focusedPinTheme(CustomColorScheme colors, PinTheme baseTheme) =>
      baseTheme.copyDecorationWith(
        color: colors.primary,
        borderRadius: BorderRadius.circular(AppRadius.r12),
        border: Border.all(color: colors.button, width: 2),
      );
      static PinTheme erroredPinTheme(PinTheme baseTheme) =>
      baseTheme.copyDecorationWith(
        borderRadius: BorderRadius.circular(AppRadius.r12),
        border: Border.all(color: ColorManager.red, width: 1.5),
      );
}
