import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/utils/validators.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/bottom_text_section.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/text_form_field_item.dart';
import 'package:flutter/material.dart';

class SignUpBody extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneNumberController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final FocusNode phoneFocusNode;
  final FocusNode emailFocusNode;
  final FocusNode passwordFocusNode;
  final FocusNode confirmPasswordFocusNode;
  final Widget passwordSuffixWidget;
  final Widget confirmPasswordSuffixWidget;
  final bool isPasswordHidden;
  final bool isConfirmPasswordHidden;

  const SignUpBody({
    super.key,
    required this.nameController,
    required this.phoneNumberController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.phoneFocusNode,
    required this.emailFocusNode,
    required this.passwordFocusNode,
    required this.confirmPasswordFocusNode,
    required this.passwordSuffixWidget,
    required this.confirmPasswordSuffixWidget,
    required this.isPasswordHidden,
    required this.isConfirmPasswordHidden,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormFieldItem(
          key: const Key(WidgetKeys.nameFormField),
          title: AppConstants.name,
          hint: AppStrings.nameHint,
          controller: nameController,
          validator: AppValidators.validateFullName,
          textInputType: TextInputType.name,
          nextFocus: emailFocusNode,
        ),
        SizedBox(height: AppHeight.h25),
        TextFormFieldItem(
          key: const Key(WidgetKeys.emailFormField),
          title: AppConstants.email,
          hint: AppStrings.emailHint,
          controller: emailController,
          validator: AppValidators.validateEmail,
          textInputType: TextInputType.text,
          nextFocus: phoneFocusNode,
          focusNode: emailFocusNode,
        ),
        SizedBox(height: AppHeight.h25),
        TextFormFieldItem(
          key: const Key(WidgetKeys.phoneFormField),
          title: AppConstants.phoneNumber,
          hint: AppStrings.phoneNumberHint,
          controller: phoneNumberController,
          validator: AppValidators.validatePhoneNumber,
          textInputType: TextInputType.number,
          nextFocus: passwordFocusNode,
          focusNode: phoneFocusNode,
        ),
        SizedBox(height: AppHeight.h25),
        TextFormFieldItem(
          key: const Key(WidgetKeys.passwordFormField),
          title: AppConstants.password,
          hint: AppStrings.passwordHint,
          controller: passwordController,
          isObscured: isPasswordHidden,
          validator: AppValidators.validatePassword,
          textInputType: TextInputType.text,
          nextFocus: confirmPasswordFocusNode,
          focusNode: passwordFocusNode,
          customSuffixWidget: passwordSuffixWidget,
        ),
        SizedBox(height: AppHeight.h25),
        TextFormFieldItem(
          key: const Key(WidgetKeys.confirmPasswordFormField),
          title: AppConstants.confirmPassword,
          hint: AppStrings.confirmPasswordHint,
          controller: confirmPasswordController,
          isObscured: isConfirmPasswordHidden,
          validator: (value) {
            return AppValidators.validateConfirmPassword(
              value,
              passwordController.text,
            );
          },
          textInputType: TextInputType.text,
          focusNode: confirmPasswordFocusNode,
          customSuffixWidget: confirmPasswordSuffixWidget,
        ),
        SizedBox(height: AppHeight.h32),
        Padding(
          padding: EdgeInsets.only(bottom: AppHeight.h16),
          child: BottomTextSection(
            key: const Key(WidgetKeys.signUpTextButton),
            onTap: () => Navigator.pushNamed(context, Routes.logInRoute),
            leftText: AppStrings.alreadyHaveAccount,
            rightText: AppConstants.login,
            rightTextColor: context.customColorScheme.button,
          ),
        ),
      ],
    );
  }
}
