import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/features/authentication/domain/entities/user.dart';

abstract interface class AuthenticationRepository {
  // sign-in
  Future<Either<Failure, User>> signInWithEmailAndPassword({
    required SignInParams params,
  });
  // sign-up
  Future<Either<Failure, User>> signUpWithCredentials({
    required SignUpParams params,
  });
  // verify=Email
  Future<Either<Failure, void>> verifyEmail({required String email});

  // verification
  Future<Either<Failure, String>> confirmVerificationCode({required VerificationParams params});

  // new password
  Future<Either<Failure, void>> createNewPassword({required ResetPasswordParams params});

  // sign-in with facebook
  Future<Either<Failure, User>> signInWithFacebook();

  // sign-in with google
  Future<Either<Failure, User>> signInWithGoogle();

  // sign-in with gitHub
  Future<Either<Failure, User>> signInWithGitHub();

  // sign-out
  Future<Either<Failure, void>> signOut();

}
