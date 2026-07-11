import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failure.dart';
import 'package:chatting_app/core/params/params.dart';
import 'package:chatting_app/core/usecases/base_usecase.dart';
import 'package:chatting_app/features/authentication/domain/repositories/authentication_repository.dart';

class CreateNewPassword implements BaseUsecase<void, ResetPasswordParams> {
  final AuthenticationRepository _authenticationRepository;
  const CreateNewPassword(this._authenticationRepository);
  @override
  Future<Either<Failure, void>> call({
    required ResetPasswordParams params,
  }) async {
    return await _authenticationRepository.createNewPassword(params: params);
  }
}
