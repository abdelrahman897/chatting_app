import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/usecases/base_usecase.dart';
import 'package:chatting_app/features/authentication/domain/entities/user.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class UserSignInWithCredentials implements BaseUsecase<User, SignInParams> {
  final AuthenticationRepository _authenticationRepository;
  const UserSignInWithCredentials(this._authenticationRepository);

  @override
  Future<Either<Failure, User>> call({required SignInParams params}) async {
    return await _authenticationRepository.signInWithEmailAndPassword(
      params: params,
    );
  }
}
