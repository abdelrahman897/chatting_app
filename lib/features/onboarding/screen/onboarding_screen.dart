import 'package:flutter/material.dart';
import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(AppStrings.appTitle, style: context.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.bold,
      )),
    );
  }
}
