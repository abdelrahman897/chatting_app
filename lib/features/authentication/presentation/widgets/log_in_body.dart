import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/utils/validators.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/bottom_text_section.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/custom_divider_line_section.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/forget_password_section.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/social_section.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/text_form_field_item.dart';
import 'package:flutter/material.dart';

class LogInBody extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final FocusNode passwordFocusNode;
  final Widget passwordSuffixWidget;
  final bool isPasswordHidden;
  final VoidCallback onGoogleIconTapped;
  final VoidCallback onFacebookIconTapped;
  final VoidCallback onGitHubIconTapped;
  const LogInBody({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.passwordFocusNode,
    required this.passwordSuffixWidget,
    required this.isPasswordHidden,
    required this.onGoogleIconTapped,
    required this.onFacebookIconTapped,
    required this.onGitHubIconTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SocialSection(
          onGoogleIconTapped: onGoogleIconTapped,
          onFacebookIconTapped: onFacebookIconTapped,
          onGitHubIconTapped: onGitHubIconTapped,
        ),
        SizedBox(height: AppHeight.h30),
        CustomDividerLineSection(text: AppConstants.or),
        SizedBox(height: AppHeight.h30),
        TextFormFieldItem(
          key: const Key(WidgetKeys.emailFormField),
          title: AppConstants.email,
          hint: AppStrings.emailHint,
          controller: emailController,
          validator: AppValidators.validateEmail,
          textInputType: TextInputType.text,
          nextFocus: passwordFocusNode,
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
          focusNode: passwordFocusNode,
          customSuffixWidget: passwordSuffixWidget,
        ),
        SizedBox(height: AppHeight.h16),
        ForgetPasswordSection(
          key: const Key(WidgetKeys.forgetPasswordTextButton),
          onPressed: () =>
              Navigator.pushNamed(context, Routes.forgetPasswordRoute),
        ),
        SizedBox(height: AppHeight.h32),
        Padding(
          padding: EdgeInsets.only(bottom: AppHeight.h16),
          child: BottomTextSection(
            key: const Key(WidgetKeys.signInTextButton),
            onTap: () => Navigator.pushNamed(context, Routes.signUpRoute),
            leftText: AppStrings.doNotHaveAccount,
            rightText: AppConstants.signUp,
            rightTextColor: context.customColorScheme.button,
          ),
        ),
      ],
    );
  }
}
