import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../repo/base_auth_repo.dart';

class VerifyResetCodeUseCase extends BaseUseCase<bool, String> {
  final BaseAuthRepo repository;
  VerifyResetCodeUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String code) {
    return repository.verifyResetCode(code);
  }
}

class VerifyTokenUseCase extends BaseUseCase<bool, String> {
  final BaseAuthRepo repository;
  VerifyTokenUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String code) {
    return repository.verifyToken(code);
  }
}
