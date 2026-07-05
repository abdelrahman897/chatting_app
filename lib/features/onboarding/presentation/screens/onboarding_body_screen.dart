import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/font_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/widget/button/custom_elevated_button.dart';
import 'package:chatting_app/features/onboarding/presentation/widgets/bottom_onboarding_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingBodyScreen extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final PageController pageController;
  final int currentIndex;
  final int count;
  final bool isLastPage;
  final VoidCallback onPressedPrev;
  final VoidCallback onPressedNext;
  final VoidCallback onPressedGetStarted;

  const OnboardingBodyScreen({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.pageController,
    required this.currentIndex,
    required this.count,
    required this.isLastPage,
    required this.onPressedPrev,
    required this.onPressedNext,
    required this.onPressedGetStarted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(imagePath),
        SizedBox(height: AppHeight.h83),
        Text(
          title,
          style: context.textTheme.titleLarge?.copyWith(
            color: context.customColorScheme.primaryText,
          ),
          maxLines: 1,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: AppHeight.h12),
        Text(
          description,
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.customColorScheme.primaryText,
          ),
          textAlign: TextAlign.center,
          maxLines: 3,
        ),
        if (isLastPage) ...[
          SizedBox(height: AppHeight.h150),
          CustomElevatedButton(
            borderRadius: AppRadius.r30,
            height: AppHeight.h60,
            onTap: onPressedGetStarted,
            customChildWidget: Text(
              AppConstants.getStarted,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: FontSize.s20,
                fontWeight: FontWeight.bold,
                color: context.customColorScheme.secondaryText,
              ),
            ),
          ),
        ],
        const Spacer(),
        BottomOnboardingNavigation(
          currentIndex: currentIndex,
          pageController: pageController,
          count: count,
          isLastPage: isLastPage,
          onPressedNext: onPressedNext,
          onPressedPrev: onPressedPrev,
        ),
      ],
    );
  }
}
