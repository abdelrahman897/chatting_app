import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/widget/button/custom_elevated_button.dart';
import 'package:chatting_app/features/authentication/presentation/widgets/bottom_verify_email_section.dart';
import 'package:flutter/material.dart';

class AuthenticationBody extends StatelessWidget {
  final String title;
  final String description;
  final String? buttonText;
  final bool? isAllTextFormFieldEmpty;
  final Widget body;
  final Key? buttonKey;
  final VoidCallback? onButtonPressed;
  final VoidCallback? onContinuePressed;

  const AuthenticationBody({
    super.key,
    required this.title,
    required this.description,
    required this.body,
    this.buttonText,
    this.isAllTextFormFieldEmpty,
    this.onButtonPressed,
    this.buttonKey,
    this.onContinuePressed,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          key: const Key(WidgetKeys.registerScrollView),
          physics: const BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: AppHeight.h16,
                  top: AppHeight.h100,
                  right: AppWidth.w24,
                  left: AppWidth.w24,
                ),
                child: Column(
                  children: [
                    Text(
                      title,
                      style: context.textTheme.titleLarge?.copyWith(
                        color: ColorManager.brightBlue,
                      ),
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppHeight.h18),
                    Text(
                      description,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: ColorManager.grey,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 3,
                    ),
                    SizedBox(height: AppHeight.h32),
                    body,
                    const Spacer(),
                    if (buttonKey != null)
                      CustomElevatedButton(
                        key: buttonKey,
                        backgroundColor:
                            isAllTextFormFieldEmpty != null &&
                                isAllTextFormFieldEmpty == true
                            ? ColorManager.lightWhite
                            : context.customColorScheme.button,
                        borderRadius: AppRadius.r16,
                        onTap: isAllTextFormFieldEmpty == true
                            ? null
                            : onButtonPressed,
                        customChildWidget: Text(
                          buttonText!,
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleMedium?.copyWith(
                            color:
                                isAllTextFormFieldEmpty != null &&
                                    isAllTextFormFieldEmpty == true
                                ? ColorManager.grey
                                : context.customColorScheme.onButton,
                          ),
                        ),
                      ),
                    if (buttonKey == null)
                      BottomVerifyEmailSection(
                        onBackPressed: () => Navigator.pop(context),
                        onContinuePressed: onContinuePressed,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
