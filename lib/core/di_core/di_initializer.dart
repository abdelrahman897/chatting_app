import 'package:chatting_app/core/di_core/app_di_core.dart';
import 'package:chatting_app/core/utils/date_formatter.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';


abstract final class DiInitializer {
  DiInitializer._();

  static Future<void> init() async {
    final storageDirectory = kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory(
            (await getApplicationDocumentsDirectory()).path,
          );
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: storageDirectory,
    );
    await Hive.initFlutter();
    await AppDiCore.setup();
    DateFormatter.initialize();
  }
}
