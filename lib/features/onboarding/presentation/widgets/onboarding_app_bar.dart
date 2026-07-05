import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/widget/button/custom_text_button.dart';
import 'package:flutter/material.dart';

class OnboardingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onSkipTapped;
  const OnboardingAppBar({super.key, required this.onSkipTapped});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: [
        CustomTextButton(
          onPressed: onSkipTapped,
          title: AppConstants.skip,
          colorText: ColorManager.brightBlue,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

/*

AppBar(
        actions: [
          
        ],
      )

*/
