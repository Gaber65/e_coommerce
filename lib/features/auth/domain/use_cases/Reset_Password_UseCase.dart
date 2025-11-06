import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/usecase/usecase.dart';
import '../../../../core/error/failures.dart';
import '../repo/base_auth_repo.dart';

class ResetPasswordUseCase extends BaseUseCase<bool, ResetPasswordUseCaseParams> {
  final BaseAuthRepo repository;
  ResetPasswordUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(ResetPasswordUseCaseParams params) {
    return repository.resetPassword(params);
  }
}

class ResetPasswordUseCaseParams {
  final String newPassword;
  final String email;

  ResetPasswordUseCaseParams(this.newPassword, this.email);

  Map<String, dynamic> toJson() {
    return {'newPassword': newPassword, 'email': email};
  }
}
