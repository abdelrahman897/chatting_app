import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:flutter/material.dart';
import 'package:chatting_app/core/extensions/theme_extension.dart';
import 'package:chatting_app/core/gen/assets.gen.dart';
import 'package:chatting_app/core/resources/color_manager.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/resources/values_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final bool isCompleteOnboarding;
  late final bool isLogin;
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 4));
    if (!mounted) return;
    isCompleteOnboarding = context.read<OnboardingCubit>().state.isComplete;
    isLogin = context.read<AuthenticationBloc>().isSignIn;
    if (isLogin) {
      Navigator.pushReplacementNamed(context, Routes.mainLayoutRoute);
    }else if(isCompleteOnboarding) {
      Navigator.pushReplacementNamed(context, Routes.logInRoute);
    } else {
      Navigator.pushReplacementNamed(context, Routes.onboardingRoute);
    }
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
                AppConstants.appTitle,
                style: context.textTheme.headlineLarge?.copyWith(
                  color: ColorManager.darkBlue,
                ),
              ),
            ],
          ),
          SizedBox(
            height: AppHeight.h300,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Assets.icons.splashLogoIcn.svg(
                  height: AppHeight.h300,
                  width: AppWidth.w300,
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
