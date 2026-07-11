import 'package:chatting_app/core/extensions/is_dark_mode.dart';
import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/theme/app_component_themes.dart';
import 'package:chatting_app/core/widget/button/custom_text_button.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class VerifyEmailBody extends StatelessWidget {
  final String email;
  final TextEditingController pinController;
  final ValueChanged<String>? onFieldSubmitted;
  final FocusNode pinFocus;
  final VoidCallback? onResendPressed;
  const VerifyEmailBody({
    super.key,
    required this.pinController,
    required this.pinFocus,
    this.onFieldSubmitted,
    required this.email,
    this.onResendPressed,
  });

  @override
  Widget build(BuildContext context) {
    final defaultTheme = AppComponentThemes.defaultPinTheme(
      context.customColorScheme,
      context.textTheme,
    );
    final focusedTheme = AppComponentThemes.focusedPinTheme(
      context.customColorScheme,
      defaultTheme,
    );
    final errorTheme = AppComponentThemes.erroredPinTheme(defaultTheme);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(email, style: context.textTheme.titleSmall),
        SizedBox(height: AppHeight.h30),
        Pinput(
          key: const Key(WidgetKeys.verifyEmailPinput),
          controller: pinController,
          focusNode: pinFocus,
          length: AppSize.pinputLength,
          keyboardType: TextInputType.number,
          defaultPinTheme: defaultTheme,
          focusedPinTheme: focusedTheme,
          submittedPinTheme: defaultTheme,
          showCursor: false,
          closeKeyboardWhenCompleted: true,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 300),
          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
          autofocus: true,
          keyboardAppearance: context.isDarkMode
              ? Brightness.dark
              : Brightness.light,
          crossAxisAlignment: CrossAxisAlignment.center,
          errorPinTheme: errorTheme,
          onCompleted: onFieldSubmitted,
        ),
        SizedBox(height: AppHeight.h30),
        Text(
          AppStrings.notReceiveCodeMessage,
          style: context.textTheme.labelLarge?.copyWith(
            color: ColorManager.grey,
          ),
        ),
        SizedBox(height: AppHeight.h16),
        CustomTextButton(
          key: const Key(WidgetKeys.resendTextButton),
          title: AppConstants.resend,
          onPressed: onResendPressed,
          colorText: context.customColorScheme.button,
        ),
      ],
    );
  }
}
