import 'package:chatting_app/core/firebase_handler/firestore_interface.dart';
import 'package:chatting_app/core/network_handler/api_interface.dart';
import 'package:chatting_app/core/network_handler/network_info.dart';
import 'package:chatting_app/core/di_core/app_di_core.dart';
import 'package:chatting_app/core/utils/firebase_auth.dart';
import 'package:chatting_app/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:chatting_app/features/authentication/data/repositories/authentication_repository_imp.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:chatting_app/features/authentication/domain/usecases/create_new_password.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_confirm_verification_code.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_credentials.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_facebook.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_git_hub.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_google.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_out.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_up_with_credentials.dart';
import 'package:chatting_app/features/authentication/domain/usecases/verify_email.dart';
import 'package:chatting_app/features/authentication/presentation/manager/authentication_bloc.dart';

class AuthenticationDi {
  static void setup() {
    getIt
      // ── Data Source ────────────────────────────────────────────────────
      ..registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImp(
          apiInterface: getIt<ApiInterface>(),
          firebaseAuth: getIt<FirebaseAuthInterface>(),
          firestoreInterface: getIt<FirestoreInterface>(),
        ),
      )
      // ── Repository ─────────────────────────────────────────────────────
      ..registerLazySingleton<AuthenticationRepository>(
        () => AuthenticationRepositoryImp(
          authenticationDataSource: getIt<AuthRemoteDataSource>(),
          networkInfo: getIt<NetworkInfo>(),
        ),
      )
      // ── Use Cases ──────────────────────────────────────────────────────
      ..registerLazySingleton<UserSignInWithGoogle>(
        () => UserSignInWithGoogle(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<UserSignInWithFacebook>(
        () => UserSignInWithFacebook(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<UserSignOut>(
        () => UserSignOut(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<UserSignInWithGitHub>(
        () => UserSignInWithGitHub(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<UserSignUpWithCredentials>(
        () => UserSignUpWithCredentials(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<UserSignInWithCredentials>(
        () => UserSignInWithCredentials(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<UserConfirmVerificationCode>(
        () => UserConfirmVerificationCode(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<VerifyEmail>(
        () => VerifyEmail(getIt<AuthenticationRepository>()),
      )
      ..registerLazySingleton<CreateNewPassword>(
        () => CreateNewPassword(getIt<AuthenticationRepository>()),
      )
      // ── BLoC ───────────────────────────────────────────────────────────
      ..registerFactory<AuthenticationBloc>(
        () => AuthenticationBloc(
          userSignIn: getIt<UserSignInWithCredentials>(),
          userSignUp: getIt<UserSignUpWithCredentials>(),
          userSignOut: getIt<UserSignOut>(),
          createNewPassword: getIt<CreateNewPassword>(),
          verifyEmail: getIt<VerifyEmail>(),
          userConfirmVerificationCode: getIt<UserConfirmVerificationCode>(),
          userSignInWithGoogle: getIt<UserSignInWithGoogle>(),
          userSignInWithFacebook: getIt<UserSignInWithFacebook>(),
          userSignInWithGitHub: getIt<UserSignInWithGitHub>(),
        ),
      );
  }
}
