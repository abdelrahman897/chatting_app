import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/widget/button/custom_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BottomOnboardingNavigation extends StatelessWidget {
  final PageController pageController;
  final int currentIndex;
  final int count;
  final bool isLastPage;
  final VoidCallback onPressedPrev;
  final VoidCallback onPressedNext;

  const BottomOnboardingNavigation({
    super.key,
    required this.onPressedPrev,
    required this.onPressedNext,
    required this.currentIndex,
    required this.pageController,
    required this.count,
    required this.isLastPage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Visibility(
          visible: currentIndex != 0,
          child: CustomTextButton(
            onPressed: onPressedPrev,
            title: AppConstants.prev,
            colorText: ColorManager.brightBlue,
          ),
        ),
        SmoothPageIndicator(
          controller: pageController,
          count: count,
          effect: SwapEffect(
            activeDotColor: ColorManager.lightBlue,
            dotColor: ColorManager.iceBlue,
            radius: AppRadius.r10,
          ),
        ),      
          Visibility(
            visible: !isLastPage,
              child: Bounceable(
              onTap: onPressedNext,
              child: Container(
                width: AppWidth.w60,
                height: AppHeight.h60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.customColorScheme.container,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  AppConstants.next,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: ColorManager.petrolBlue,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}