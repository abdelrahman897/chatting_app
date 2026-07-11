import 'package:chatting_app/core/di_core/app_di_core.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';
import 'package:chatting_app/features/authentication/presentation/screens/forget_password_screen.dart';
import 'package:chatting_app/features/authentication/presentation/screens/log_in_screen.dart';
import 'package:chatting_app/features/authentication/presentation/screens/new_password_screen.dart';
import 'package:chatting_app/features/authentication/presentation/screens/sign_up_screen.dart';
import 'package:chatting_app/features/authentication/presentation/screens/verify_email_screen.dart';
import 'package:chatting_app/features/chat/presentation/screens/chat_tab_screen.dart';
import 'package:chatting_app/features/group/presentation/screens/group_tab_screen.dart';
import 'package:chatting_app/features/main_layout/main_layout_screen.dart';
import 'package:chatting_app/features/more/presentation/screens/more_tab_screen.dart';
import 'package:chatting_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:chatting_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:chatting_app/features/profile/presentation/screens/profile_tab_screen.dart';
import 'package:chatting_app/features/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RouteGenerator {
  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.initial:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<OnboardingCubit>()),
              BlocProvider(create: (_) => getIt<AuthenticationBloc>()),
            ],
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
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<AuthenticationBloc>(),
            child: const LogInScreen(),
          ),
        );
      case Routes.signUpRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<AuthenticationBloc>(),
            child: const SignUpScreen(),
          ),
        );
      case Routes.forgetPasswordRoute:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<AuthenticationBloc>(),
            child: const ForgetPasswordScreen(),
          ),
        );
      case Routes.verifyEmailRoute:
        final email = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<AuthenticationBloc>(),
            child: VerifyEmailScreen(email: email),
          ),
        );
      case Routes.newPasswordRoute:
        final args = settings.arguments as Map<String, dynamic>;
        final email = args[AppConstants.email] as String;
        final resetToken = args[AppConstants.resetToken] as String;
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: getIt<AuthenticationBloc>(),
            child: NewPasswordScreen(
              email: email,
              resetPassword: resetToken,
            ),
          ),
        );
      case Routes.chatTabRoute:
        return MaterialPageRoute(builder: (_) => const ChatTabScreen());
      case Routes.groupTabRoute:
        return MaterialPageRoute(builder: (_) => const GroupTabScreen());
      case Routes.mainLayoutRoute:
        return MaterialPageRoute(builder: (_) => const MainLayoutScreen());
      case Routes.moreTabRoute:
        return MaterialPageRoute(builder: (_) => const MoreTabScreen());
      case Routes.profileTabRoute:
        return MaterialPageRoute(builder: (_) => const ProfileTabScreen());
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
