import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../repo/base_auth_repo.dart';

class ForgotPasswordUseCase extends BaseUseCase<bool, String> {
  final BaseAuthRepo repository;
  ForgotPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String email) {
    return repository.forgotPassword(email);
  }
}
