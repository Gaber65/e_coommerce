import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/di/expot_path.dart';
import 'package:e_coommerce/core/error/exceptions.dart';
import 'package:e_coommerce/core/error/failures.dart';
import 'package:e_coommerce/features/auth/domain/repo/base_auth_repo.dart';
import 'package:e_coommerce/features/auth/domain/use_cases/login_use_case.dart';
import 'package:e_coommerce/shared/models/user_profile.dart';

import '../source/auth_data_source.dart';


class AuthRepo extends BaseAuthRepo {
  final BaseAuthDataSource baseAuthDataSource;

  AuthRepo(this.baseAuthDataSource);

  @override
  Future<Either<Failure, UserDataEntity>> login(UserParams params) async {
    try {
      final result = await baseAuthDataSource.login(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errorMessageModel));
    }
  }

  @override
  Future<Either<Failure, UserDataEntity>> signup(UserParams params) async {
    try {
      final result = await baseAuthDataSource.signup(params);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errorMessageModel));
    }
  }

  @override
  Future<Either<Failure, bool>> forgotPassword(String email) async {
    try {
      await baseAuthDataSource.forgotPassword(email);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errorMessageModel));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyResetCode(String code) async {
    try {
      await baseAuthDataSource.verifyResetCode(code);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errorMessageModel));
    }
  }
  @override
  Future<Either<Failure, bool>> verifyToken(String code) async {
    try {
      await baseAuthDataSource.verifyToken(code);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errorMessageModel));
    }
  }

  @override
  Future<Either<Failure, bool>> resetPassword(ResetPasswordUseCaseParams newPassword) async {
    try {
      await baseAuthDataSource.resetPassword(newPassword);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.errorMessageModel));
    }
  }
}
