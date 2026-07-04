import 'package:flutter/material.dart';
import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;
     Navigator.pushReplacementNamed(context, Routes.onboardingRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppWidth.w16,
            children: [
              Assets.icons.chattingAppIcn.svg(
                width: AppWidth.w80,
                height: AppHeight.h80,
              ),
              Text(
                AppStrings.appTitle,
                style: context.textTheme.headlineLarge?.copyWith(
                  color: ColorManager.darkBlue,
                ),
              ),
            ],
          ),
          SizedBox(
            height: AppHeight.h200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Assets.icons.splashLogoIcn.svg(
                  height: AppHeight.h200,
                  width: AppWidth.w200,
                ),
                 Text(
                  AppStrings.splashTitle,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.customColorScheme.button,
                  ),
                ),
              ],
            ),
          ),
          Text(
            AppStrings.versiontext,
            style: context.textTheme.titleMedium?.copyWith(
              color: context.customColorScheme.button,
            ),
          ),
        ],
      ),
    );
  }
}
