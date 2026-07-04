import 'package:chatting_app/core/cubit/language/language_cubit.dart';
import 'package:chatting_app/core/cubit/theme/theme_cubit.dart';
import 'package:get_it/get_it.dart';


final GetIt getIt = GetIt.instance;

abstract final class AppDiCore {
  AppDiCore._();
  static Future<void> setup() async {
    _registerCubits();
  }
  static void _registerCubits() {
    getIt
      ..registerLazySingleton<ThemeCubit>(() => ThemeCubit())
      ..registerLazySingleton<LanguageCubit>(() => LanguageCubit());
  }
}
