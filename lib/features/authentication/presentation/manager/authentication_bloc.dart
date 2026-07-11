import 'dart:async';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/resources/constants_manager.dart';
import 'package:chatting_app/features/authentication/domain/entities/user.dart';
import 'package:chatting_app/features/authentication/domain/usecases/create_new_password.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_git_hub.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_confirm_verification_code.dart';
import 'package:chatting_app/features/authentication/domain/usecases/verify_email.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_credentials.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_google.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_out.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_up_with_credentials.dart';
import 'package:chatting_app/features/authentication/domain/usecases/user_sign_in_with_facebook.dart';
import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends HydratedBloc<AuthenticationEvent, AuthenticationState> {
  final UserSignInWithCredentials _userSignIn;
  final UserSignUpWithCredentials _userSignUp;
  final UserSignOut _userSignOut;
  final CreateNewPassword _createNewPassword;
  final VerifyEmail _verifyEmail;
  final UserConfirmVerificationCode _userConfirmVerificationCode;
  final UserSignInWithGoogle _userSignInWithGoogle;
  final UserSignInWithFacebook _userSignInWithFacebook;
  final UserSignInWithGitHub _userSignInWithGitHub;
  bool isSignIn = false;

  AuthenticationBloc({
    required UserSignOut userSignOut,
    required UserSignInWithCredentials userSignIn,
    required UserSignUpWithCredentials userSignUp,
    required CreateNewPassword createNewPassword,
    required VerifyEmail verifyEmail,
    required UserConfirmVerificationCode userConfirmVerificationCode,
    required UserSignInWithGoogle userSignInWithGoogle,
    required UserSignInWithFacebook userSignInWithFacebook,
    required UserSignInWithGitHub userSignInWithGitHub,
  }) : _userSignIn = userSignIn,
       _userSignUp = userSignUp,
       _createNewPassword = createNewPassword,
       _verifyEmail = verifyEmail,
       _userConfirmVerificationCode = userConfirmVerificationCode,
       _userSignInWithGoogle = userSignInWithGoogle,
       _userSignInWithFacebook = userSignInWithFacebook,
       _userSignInWithGitHub = userSignInWithGitHub,
       _userSignOut = userSignOut,
       super(const AuthenticationInitialState()) {
    on<SignInWithEmailAndPasswordEvent>(_onSignInWithEmailAndPasswordEvent);
    on<SignUpWithCredentialsEvent>(_onSignUpWithCredentialsEvent);
    on<SignOutEvent>(_onSignOutEvent);
    on<ConfirmVerificationCodeEvent>(_onConfirmVerificationCodeEvent);
    on<CreateNewPasswordEvent>(_onCreateNewPasswordEvent);
    on<VerifyEmailEvent>(_onVerifyEmailEvent);
    on<SignInWithGoogleEvent>(_onSignInWithGoogleEvent);
    on<SignInWithGitHubeEvent>(_onSignInWithGitHubeEvent);
    on<SignInWithFacebookEvent>(_onSignInWithFacebookEvent);
  }

  FutureOr<void> _onSignInWithEmailAndPasswordEvent(
    SignInWithEmailAndPasswordEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userSignIn(params: event.params);
    result.fold(
      (failure) {
        emit(AuthenticationFailureState(failureMessage: failure.message));
      },
      (success) {
        isSignIn = true;
        emit(SignInWithEmailAndPasswordSuccessState(user: success));
      },
    );
  }

  FutureOr<void> _onSignUpWithCredentialsEvent(
    SignUpWithCredentialsEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userSignUp(params: event.params);
    result.fold(
      (failure) =>
          emit(AuthenticationFailureState(failureMessage: failure.message)),
      (success) {
        emit(SignUpWithCredentialsSuccessState(user: success));
      },
    );
  }

  FutureOr<void> _onSignOutEvent(
    SignOutEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userSignOut();
    result.fold(
      (failure) {
        emit(AuthenticationFailureState(failureMessage: failure.message));
      },
      (success) {
        isSignIn = false;
        emit(SignOutSuccessState());
      },
    );
  }

  FutureOr<void> _onConfirmVerificationCodeEvent(
    ConfirmVerificationCodeEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userConfirmVerificationCode(params: event.params);
    result.fold(
      (failure) {
        emit(AuthenticationFailureState(failureMessage: failure.message));
      },
      (success) {
        emit(ConfirmVerificationCodeSuccessState(resetToken: success));
      },
    );
  }

  FutureOr<void> _onSignInWithGoogleEvent(
    SignInWithGoogleEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userSignInWithGoogle();
    result.fold(
      (failure) =>
          emit(AuthenticationFailureState(failureMessage: failure.message)),
      (success) {
        isSignIn = true;
        emit(SignInWithGoogleSuccessState(user: success));
      },
    );
  }

  FutureOr<void> _onCreateNewPasswordEvent(
    CreateNewPasswordEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _createNewPassword(params: event.params);
    result.fold(
      (failure) =>
          emit(AuthenticationFailureState(failureMessage: failure.message)),
      (success) {
        
        emit(const CreateNewPasswordSuccessState());
      },
    );
  }

  FutureOr<void> _onVerifyEmailEvent(
    VerifyEmailEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _verifyEmail(params: event.email);
    result.fold(
      (failure) =>
          emit(AuthenticationFailureState(failureMessage: failure.message)),
      (success) {
        emit(const VerifyEmailSuccessState());
      },
    );
  }

  FutureOr<void> _onSignInWithFacebookEvent(
    SignInWithFacebookEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userSignInWithFacebook();
    result.fold(
      (failure) =>
          emit(AuthenticationFailureState(failureMessage: failure.message)),
      (success) {
        isSignIn = true;
        emit(SignInWithFacebookSuccessState(user: success));
      },
    );
  }

  FutureOr<void> _onSignInWithGitHubeEvent(
    SignInWithGitHubeEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoadingState());
    final result = await _userSignInWithGitHub();
    result.fold(
      (failure) =>
          emit(AuthenticationFailureState(failureMessage: failure.message)),
      (success) {
        isSignIn = true;
        emit(SignInWithGitHubeSuccessState(user: success));
      },
    );
  }

  @override
  AuthenticationState? fromJson(Map<String, dynamic> json) {
    try {
      isSignIn = json[AppStorageKeys.isSignIn] as bool? ?? false;
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(AuthenticationState state) {
    return {AppStorageKeys.isSignIn: isSignIn};
  }
}
