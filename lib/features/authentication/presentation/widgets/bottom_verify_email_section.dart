import 'package:chatting_app/core/extensions/is_dark_mode.dart';
import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/widget/button/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class BottomVerifyEmailSection extends StatelessWidget {
  final VoidCallback onBackPressed;
  final VoidCallback? onContinuePressed;
  const BottomVerifyEmailSection({
    super.key,
    required this.onBackPressed,
    this.onContinuePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomElevatedButton(
          width: AppWidth.w160,
          height: AppHeight.h60,
          key: const Key(WidgetKeys.backElevatedButton),
          backgroundColor: ColorManager.lightWhite,
          borderRadius: AppRadius.r30,
          onTap: onBackPressed,
          customChildWidget: Text(
            AppConstants.back,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              color: context.isDarkMode
                  ? ColorManager.brightBlue
                  : ColorManager.tealBlue,
            ),
          ),
        ),
        CustomElevatedButton(
          width: AppWidth.w160,
          height: AppHeight.h60,
          key: const Key(WidgetKeys.continueElevatedButton),
          backgroundColor: context.customColorScheme.button,
          borderRadius: AppRadius.r30,
          onTap: onContinuePressed,
          customChildWidget: Text(
            AppConstants.continueWord,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(
              color: context.customColorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
