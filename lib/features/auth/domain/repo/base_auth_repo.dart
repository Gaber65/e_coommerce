
import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/di/expot_path.dart';
import 'package:e_coommerce/shared/models/user_profile.dart';

import '../../../../core/error/failures.dart';
import '../use_cases/login_use_case.dart';

abstract class BaseAuthRepo {
  Future<Either<Failure, UserDataEntity>> login(UserParams params);
  Future<Either<Failure, UserDataEntity>> signup(UserParams params);
  Future<Either<Failure, bool>> forgotPassword(String email);
  Future<Either<Failure, bool>> verifyResetCode(String code);
  Future<Either<Failure, bool>> verifyToken(String token);
  Future<Either<Failure, bool>> resetPassword(ResetPasswordUseCaseParams newPassword);
}