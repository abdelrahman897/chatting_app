import 'package:chatting_app/core/di_core/app_di_core.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/features/authentication/presentation/screens/log_in_screen.dart';
import 'package:chatting_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:chatting_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:chatting_app/features/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.initial:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<OnboardingCubit>(),
            child: const SplashScreen(),
          ),
        );
      case Routes.onboardingRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<OnboardingCubit>(),
            child: const OnboardingScreen(),
          ),
        );
      case Routes.logInRoute:
        return MaterialPageRoute(builder: (_) => const LogInScreen());
      default:
        return unDefinedRoute();
    }
  }

  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text(AppStrings.noRouteFound)),
        body: const Center(child: Text(AppStrings.noRouteFound)),
      ),
    );
  }
}
