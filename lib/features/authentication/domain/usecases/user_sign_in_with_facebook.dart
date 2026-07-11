import 'package:chatting_app/features/authentication/domain/entities/user.dart';
import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:chatting_app/core/usecases/base_usecase_without_params.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class UserSignInWithFacebook implements BaseUsecaseWithoutParams<User> {
  final AuthenticationRepository _authenticationRepository;
  const UserSignInWithFacebook(this._authenticationRepository);

  @override
  Future<Either<Failure, User>> call() async {
    return await _authenticationRepository.signInWithFacebook();
  }
}
