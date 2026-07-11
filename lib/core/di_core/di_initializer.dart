import 'package:chatting_app/core/di_core/app_di_core.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/core/utils/date_formatter.dart';
import 'package:chatting_app/features/authentication/di/authentication_di.dart';
import 'package:chatting_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

abstract final class DiInitializer {
  DiInitializer._();

  static Future<void> init() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    final storageDirectory = kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory(
            (await getApplicationDocumentsDirectory()).path,
          );
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: storageDirectory,
    );
    await Hive.initFlutter();
    await _initGoogleSignIn();
    await AppDiCore.setup();
    DateFormatter.initialize();
    AuthenticationDi.setup();
  }

  static Future<void> _initGoogleSignIn() async {
    await GoogleSignIn.instance.initialize(
      serverClientId: EnvKeys.googleClientId,
    );
  }
}
