part of 'authentication_bloc.dart';

sealed class AuthenticationState extends Equatable {
  const AuthenticationState();
  @override
  List<Object> get props => [];
}

final class AuthenticationInitialState extends AuthenticationState {
  const AuthenticationInitialState();
}

final class AuthenticationLoadingState extends AuthenticationState {
  const AuthenticationLoadingState();
}

final class SignInWithEmailAndPasswordSuccessState extends AuthenticationState {
  final User user;
  const SignInWithEmailAndPasswordSuccessState({required this.user});
  @override
  List<Object> get props => [user];
}

final class SignUpWithCredentialsSuccessState extends AuthenticationState {
  final User user;
  const SignUpWithCredentialsSuccessState({required this.user});
  @override
  List<Object> get props => [user];
}

final class SignOutSuccessState extends AuthenticationState {
  const SignOutSuccessState();
}

final class SignInWithGoogleSuccessState extends AuthenticationState {
  final User user;
  const SignInWithGoogleSuccessState({required this.user});
  @override
  List<Object> get props => [user];
}

final class SignInWithGitHubeSuccessState extends AuthenticationState {
  final User user;
  const SignInWithGitHubeSuccessState({required this.user});
  @override
  List<Object> get props => [user];
}

final class SignInWithFacebookSuccessState extends AuthenticationState {
  final User user;
  const SignInWithFacebookSuccessState({required this.user});
  @override
  List<Object> get props => [user];
}

final class VerifyEmailSuccessState extends AuthenticationState {
  const VerifyEmailSuccessState();
}

final class ConfirmVerificationCodeSuccessState extends AuthenticationState {
  final String resetToken;
  const ConfirmVerificationCodeSuccessState({required this.resetToken});
  @override
  List<Object> get props => [resetToken];
}

final class CreateNewPasswordSuccessState extends AuthenticationState {
  const CreateNewPasswordSuccessState();
}

final class AuthenticationFailureState extends AuthenticationState {
  final String failureMessage;
  const AuthenticationFailureState({required this.failureMessage});
  @override
  List<Object> get props => [failureMessage];
}
