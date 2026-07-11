import 'package:chatting_app/core/cubit/language/language_cubit.dart';
import 'package:chatting_app/core/cubit/theme/theme_cubit.dart';
import 'package:chatting_app/core/firebase_handler/firestore_client.dart';
import 'package:chatting_app/core/firebase_handler/firestore_interface.dart';
import 'package:chatting_app/core/handler/authentication_handler/auth_handler_secure_storage.dart';
import 'package:chatting_app/core/handler/authentication_handler/auth_interface_handler.dart';
import 'package:chatting_app/core/network_handler/api_interface.dart';
import 'package:chatting_app/core/network_handler/dio_api_client.dart';
import 'package:chatting_app/core/network_handler/network_info.dart';
import 'package:chatting_app/core/utils/firebase_auth.dart';
import 'package:chatting_app/features/onboarding/presentation/manager/onboarding_cubit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

abstract final class AppDiCore {
  AppDiCore._();
  static Future<void> setup() async {
    await _registerStorage();
    _registerCubits();
    _registerNetwork();
    _registerFirebase();
    _registerAuth();
  }

  static Future<void> _registerStorage() async {
    final prefs = await SharedPreferences.getInstance();
    getIt.registerSingleton<SharedPreferences>(prefs);

    getIt.registerSingleton<FlutterSecureStorage>(
      const FlutterSecureStorage(
        aOptions: AndroidOptions(),
        iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
      ),
    );
  }

  static void _registerCubits() {
    getIt
      ..registerLazySingleton<ThemeCubit>(() => ThemeCubit())
      ..registerLazySingleton<LanguageCubit>(() => LanguageCubit())
      ..registerLazySingleton<OnboardingCubit>(
        () => OnboardingCubit(prefs: getIt<SharedPreferences>()),
      );
  }

  static void _registerNetwork() {
    getIt.registerLazySingleton<Connectivity>(() => Connectivity());
    getIt.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImp(connectivity: getIt<Connectivity>()),
    );
    getIt.registerLazySingleton<ApiInterface>(() => DioApiClient());
  }

  static void _registerFirebase() {
    getIt.registerLazySingleton<FirestoreInterface>(
      () => FirestoreClient(firestore: FirebaseFirestore.instance),
    );
      getIt.registerLazySingleton<FirebaseAuthInterface>(
    () => FirebaseAuthImp(firebaseAuth: FirebaseAuth.instance),
  );
  }

  static void _registerAuth() {
    getIt.registerLazySingleton<AuthInterfaceHandler>(
      () => AuthHandlerSecureStorage(
        secureStorage: getIt<FlutterSecureStorage>(),
      ),
    );
   
  }
}
