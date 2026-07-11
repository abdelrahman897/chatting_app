import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/usecases/base_usecase.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class UserConfirmVerificationCode implements BaseUsecase<String, VerificationParams> {
  final AuthenticationRepository _authenticationRepository;
  const UserConfirmVerificationCode(this._authenticationRepository);
  @override
  Future<Either<Failure, String>> call({
    required VerificationParams params,
  }) async {
    return await _authenticationRepository.confirmVerificationCode(
      params: params,
    );
  }
}
