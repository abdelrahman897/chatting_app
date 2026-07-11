import 'package:chatting_app/core/errors/exceptions/google_auth_exception.dart';
import 'package:chatting_app/core/errors/exceptions/server_exception.dart';
import 'package:chatting_app/core/errors/handlers/error_mapper.dart';
import 'package:chatting_app/core/errors/models/error_model.dart';
import 'package:chatting_app/features/authentication/data/mappers/user_mapper.dart';
import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failures.dart';
import 'package:chatting_app/core/network_handler/network_info.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:chatting_app/features/authentication/domain/entities/user.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class AuthenticationRepositoryImp implements AuthenticationRepository {
  final AuthRemoteDataSource _authenticationDataSource;
  final NetworkInfo _networkInfo;
  const AuthenticationRepositoryImp({
    required AuthRemoteDataSource authenticationDataSource,
    required NetworkInfo networkInfo,
  }) : _authenticationDataSource = authenticationDataSource,
       _networkInfo = networkInfo;

  @override
  Future<Either<Failure, String>> confirmVerificationCode({
    required VerificationParams params,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final resetToken = await _authenticationDataSource
            .confirmVerificationCode(params: params);
        return Right(resetToken);
      } on GoogleAuthException catch (error) {
        return Left(ErrorMapper.mapGoogleAuthToFailure(error));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, void>> createNewPassword({
    required ResetPasswordParams params,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        await _authenticationDataSource.createNewPassword(params: params);
        return Right(null);
      } on GoogleAuthException catch (error) {
        return Left(ErrorMapper.mapGoogleAuthToFailure(error));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, User>> signInWithEmailAndPassword({
    required SignInParams params,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final model = await _authenticationDataSource
            .signInWithEmailAndPassword(params: params);
        return Right(model.toEntity);
      } on GoogleAuthException catch (error) {
        return Left(ErrorMapper.mapGoogleAuthToFailure(error));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, User>> signInWithFacebook() async {
    if (await _networkInfo.isConnected) {
      try {
        final model = await _authenticationDataSource.signInWithFacebook();
        return Right(model.toEntity);
      } on GoogleAuthException catch (error) {
        return Left(ErrorMapper.mapGoogleAuthToFailure(error));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, User>> signInWithGitHub() async {
    if (await _networkInfo.isConnected) {
      try {
        final model = await _authenticationDataSource.signInWithGitHub();
        return Right(model.toEntity);
      } on GoogleAuthException catch (error) {
        return Left(ErrorMapper.mapGoogleAuthToFailure(error));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, User>> signInWithGoogle() async {
    if (await _networkInfo.isConnected) {
      try {
        final model = await _authenticationDataSource.signInWithGoogle();
        return Right(model.toEntity);
      } on GoogleAuthException catch (error) {
        return Left(ErrorMapper.mapGoogleAuthToFailure(error));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await _authenticationDataSource.signOut();
      return Right(null);
    } on GoogleAuthException catch (error) {
      return Left(ErrorMapper.mapGoogleAuthToFailure(error));
    } on ErrorModel catch (error) {
      return Left(ServerFailure(message: error.errorMessage, statusCode: 404));
    }
  }

  @override
  Future<Either<Failure, User>> signUpWithCredentials({
    required SignUpParams params,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final model = await _authenticationDataSource.signUpWithCredentials(
          params: params,
        );
        return Right(model.toEntity);
      } on ServerException catch (serverException) {
        return Left(ErrorMapper.mapServerExceptionToFailure(serverException));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }

  @override
  Future<Either<Failure, void>> verifyEmail({required String email}) async {
    if (await _networkInfo.isConnected) {
      try {
        await _authenticationDataSource.verifyEmail(email: email);
        return Right(null);
      } on ServerException catch (serverException) {
        return Left(ErrorMapper.mapServerExceptionToFailure(serverException));
      } on ErrorModel catch (error) {
        return Left(
          ServerFailure(message: error.errorMessage, statusCode: 404),
        );
      }
    } else {
      return const Left(ServerFailure.noInternet());
    }
  }
}
