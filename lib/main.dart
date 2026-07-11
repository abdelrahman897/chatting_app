import 'package:bot_toast/bot_toast.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chatting_app/core/cubit/language/language_cubit.dart';
import 'package:chatting_app/core/cubit/language/language_state.dart';
import 'package:chatting_app/core/cubit/theme/theme_cubit.dart';
import 'package:chatting_app/core/cubit/theme/theme_state.dart';
import 'package:chatting_app/core/di_core/app_di_core.dart';
import 'package:chatting_app/core/di_core/di_initializer.dart';
import 'package:chatting_app/core/l10n/app_localizations.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/routes_manager/route_generator.dart';
import 'package:chatting_app/core/routes_manager/routes.dart';
import 'package:chatting_app/core/services/bloc_observer.dart';
import 'package:chatting_app/core/services/loading_service.dart';
import 'package:chatting_app/core/theme/app_colors_schemes.dart';
import 'package:chatting_app/core/theme/theme_manager.dart';

Future<void> main() async{
    WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await dotenv.load();
  await DiInitializer.init();
  Bloc.observer = MyBlocObserver();
  configLoading();
  final themeMode = getIt<ThemeCubit>().state.themeMode;
  ThemeManager.syncStatusBar(
    themeMode == ThemeMode.dark
        ? AppColorSchemes.darkScheme
        : AppColorSchemes.lightScheme,
  );
  runApp(DevicePreview(enabled: false, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
        BlocProvider(create: (_) => getIt<LanguageCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: DesignSize.kDesignSize,
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            buildWhen: (prev, curr) => prev.themeMode != curr.themeMode,
            builder: (context, themeState) {
              return BlocBuilder<LanguageCubit, LanguageState>(
                buildWhen: (prev, curr) => prev.locale != curr.locale,
                builder: (context, languageState) {
                  return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    title: AppConstants.appTitle,
                    themeMode: themeState.themeMode,
                    theme: ThemeManager.light(),
                    darkTheme: ThemeManager.dark(),
                    onGenerateRoute: RouteGenerator.getRoute,
                    initialRoute: Routes.initial,
                    locale: languageState.locale,
                    supportedLocales: AppLocalizations.supportedLocales,
                    localizationsDelegates:
                        AppLocalizations.localizationsDelegates,
                    builder: (context, child) {
                      child = DevicePreview.appBuilder(context, child);
                      child = BotToastInit()(context, child);
                      return EasyLoading.init()(context, child);
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
