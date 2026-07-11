part of 'authentication_bloc.dart';

sealed class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();
  @override
  List<Object> get props => [];
}

final class SignInWithEmailAndPasswordEvent extends AuthenticationEvent {
  final SignInParams params;

  const SignInWithEmailAndPasswordEvent({required this.params});
  @override
  List<Object> get props => [params];
}

final class SignUpWithCredentialsEvent extends AuthenticationEvent {
  final SignUpParams params;
  const SignUpWithCredentialsEvent({required this.params});
  @override
  List<Object> get props => [params];
}

final class SignInWithGoogleEvent extends AuthenticationEvent {
  const SignInWithGoogleEvent();
}

final class SignInWithGitHubeEvent extends AuthenticationEvent {
  const SignInWithGitHubeEvent();
}

final class SignInWithFacebookEvent extends AuthenticationEvent {
  const SignInWithFacebookEvent();
}

final class VerifyEmailEvent extends AuthenticationEvent {
  final String email;
  const VerifyEmailEvent({required this.email});
  @override
  List<Object> get props => [email];
}

final class ConfirmVerificationCodeEvent extends AuthenticationEvent {
  final VerificationParams params;
  const ConfirmVerificationCodeEvent({required this.params});
  @override
  List<Object> get props => [params];
}

final class CreateNewPasswordEvent extends AuthenticationEvent {
  final ResetPasswordParams params;
  const CreateNewPasswordEvent({required this.params});
  @override
  List<Object> get props => [params];
}

final class SignOutEvent extends AuthenticationEvent {
  const SignOutEvent();
}
