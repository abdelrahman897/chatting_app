import 'package:chatting_app/core/cubit/language/language_cubit.dart';
import 'package:chatting_app/core/cubit/theme/theme_cubit.dart';
import 'package:chatting_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

abstract final class AppDiCore {
  AppDiCore._();
  static Future<void> setup() async {
    await _registerServices();
    _registerCubits();
  }

  static Future<void> _registerServices() async {
    final prefs = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<SharedPreferences>(() => prefs);
  }

  static void _registerCubits() {
    getIt
      ..registerLazySingleton<ThemeCubit>(() => ThemeCubit())
      ..registerLazySingleton<LanguageCubit>(() => LanguageCubit())
      ..registerLazySingleton<OnboardingCubit>(
        () => OnboardingCubit(prefs: getIt<SharedPreferences>()),
      );
  }
}
