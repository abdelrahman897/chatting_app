import 'package:dartz/dartz.dart';
import 'package:chatting_app/core/errors/failures/failures.dart';

abstract interface class BaseUsecaseWithoutParams<Output> {
  Future<Either<Failure, Output>> call();
}
