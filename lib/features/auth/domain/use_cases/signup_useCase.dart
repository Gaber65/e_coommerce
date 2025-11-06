import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/error/failures.dart';
import 'package:e_coommerce/core/usecase/usecase.dart';
import 'package:e_coommerce/features/auth/domain/repo/base_auth_repo.dart';
import 'package:e_coommerce/shared/models/user_profile.dart';

import 'login_use_case.dart';

class SignupUseCase extends BaseUseCase<UserDataEntity, UserParams> {
  final BaseAuthRepo repository;
  SignupUseCase(this.repository);

  @override
  Future<Either<Failure, UserDataEntity>> call(UserParams params) {
    return repository.signup(params);
  }
}