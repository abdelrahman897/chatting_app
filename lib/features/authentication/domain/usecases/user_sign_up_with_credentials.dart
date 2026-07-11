import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/usecases/base_usecase.dart';
import 'package:chatting_app/features/authentication/domain/entities/user.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class UserSignUpWithCredentials implements BaseUsecase<User, SignUpParams> {
  final AuthenticationRepository _authenticationRepository;
  const UserSignUpWithCredentials(this._authenticationRepository);

  @override
  Future<Either<Failure, User>> call({required SignUpParams params}) async {
    return await _authenticationRepository.signUpWithCredentials(
      params: params,
    );
  }
}
