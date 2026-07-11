import 'package:flutter/material.dart';

// Common Color:
abstract final class ColorManager {
  ColorManager._();
  static const Color blue = Color(0xFF1565C0);
  static const Color darkBlue = Color(0xFF0F4888);
  static const Color lightBlue = Color(0xFF40C4FF);
  static const Color brightBlue = Color(0xFF3AB2E8);
  static const Color tealBlue = Color(0xFF03A9F4);
  static const Color petrolBlue = Color(0xFF1B526B);
  static const Color skyBlue = Color(0xFFA7E4FF);
  static const Color aliceBlue = Color(0xFFECF9FF);
  static const Color blueGray = Color(0xFF686A8A);
  static const Color iceBlue = Color(0xFF7FD7FF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightWhite = Color(0xFFF3F6F6);
  static const Color black = Color(0xFF292929);
  static const Color lightBlack = Color(0xFF1E1E1E);
  static const Color grey = Color(0xFF797C7B);
  static const Color transparent = Colors.transparent;
  static const Color red = Color(0xFFE61F34);
  static const Color darkRed = Color(0xFFBB3219);
  static const Color orange = Color(0XFFF89209);
  static const Color darkWhite = Color(0XFFEDF1F5);
}

// Light Theme:
abstract final class LightColors {
  LightColors._();
  static const Color primary = ColorManager.white;
  static const Color bottom = ColorManager.blue;
  static const Color button = ColorManager.lightBlue;
  static const Color onButton = ColorManager.white;
  static const Color primaryText = ColorManager.blue;
  static const Color secondaryText = ColorManager.black;
  static const Color filledTextForm = ColorManager.white;
  static const Color foreground = ColorManager.blue;
  static const Color hintText = ColorManager.grey;
  static const Color outLine = ColorManager.grey;
  static const Color icon = ColorManager.white;
  static const Color container = ColorManager.skyBlue;
}

// Dark Theme:
abstract final class DarkColors {
  DarkColors._();
  static const Color primary = ColorManager.black;
  static const Color bottom = ColorManager.lightBlack;
  static const Color foreground = ColorManager.white;
  static const Color bottun = ColorManager.tealBlue;
  static const Color filledTextForm = ColorManager.lightBlack;
  static const Color onButton = ColorManager.black;
  static const Color primaryText = ColorManager.lightBlue;
  static const Color secondaryText = ColorManager.white;
  static const Color hintText = ColorManager.grey;
  static const Color outLine = ColorManager.white;
  static const Color icon = ColorManager.white;
  static const Color container = ColorManager.skyBlue;
}
