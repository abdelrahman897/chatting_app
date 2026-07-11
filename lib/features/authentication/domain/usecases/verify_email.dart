import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:chatting_app/core/usecases/base_usecase.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class VerifyEmail implements BaseUsecase<void, String> {
  final AuthenticationRepository _authenticationRepository;
  const VerifyEmail(this._authenticationRepository);
  @override
  Future<Either<Failure, void>> call({required String params}) async {
    return await _authenticationRepository.verifyEmail(email: params);
  }
}
