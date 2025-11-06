import 'package:dio/dio.dart';
import 'package:e_coommerce/core/di/expot_path.dart';
import 'package:e_coommerce/core/error/exceptions.dart';
import 'package:e_coommerce/core/network/api_client.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../shared/models/error_model.dart';
import '../../../../shared/models/user_profile.dart' show UserDataModel;
import '../../domain/use_cases/login_use_case.dart';

abstract class BaseAuthDataSource {
  Future<UserDataModel> login(UserParams params);
  Future<UserDataModel> signup(UserParams params);
  Future<void> forgotPassword(String email);
  Future<void> verifyResetCode(String code);
  Future<void> verifyToken(String code);
  Future<void> resetPassword(ResetPasswordUseCaseParams newPassword);
}

class AuthDataSourceImpl implements BaseAuthDataSource {
  @override
  Future<UserDataModel> login(UserParams params) async {
    try {
      final response = await DioHelper.postData(
        method: AuthEndPoint.signin,
        data: params.toJson(),
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(ErrorMessageModel.fromJson(e.response?.data));
    }
  }

  @override
  Future<UserDataModel> signup(UserParams params) async {
    try {
      final response = await DioHelper.postData(
        method: AuthEndPoint.signup,
        data: params.toJson(),
      );
      return UserDataModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(ErrorMessageModel.fromJson(e.response?.data));
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await DioHelper.postData(
        method: AuthEndPoint.forgotPassword,
        data: {'email': email},
      );
    } on DioException catch (e) {
      throw ServerException(ErrorMessageModel.fromJson(e.response?.data));
    }
  }

  @override
  Future<void> verifyResetCode(String code) async {
    try {
      await DioHelper.postData(
        method: AuthEndPoint.verifyResetCode,
        data: {'resetCode': code},
      );
    } on DioException catch (e) {
      throw ServerException(ErrorMessageModel.fromJson(e.response?.data));
    }
  }

  @override
  Future<void> resetPassword(ResetPasswordUseCaseParams params) async {
    try {
      await DioHelper.putData(
        method: AuthEndPoint.resetPassword,
        data: params.toJson(),
      );
    } on DioException catch (e) {
      throw ServerException(ErrorMessageModel.fromJson(e.response?.data));
    }
  }
  @override
  Future<void> verifyToken(String code) async {
    try {
      await DioHelper.verifyToken(
        method: AuthEndPoint.verifyToken,
        token: code,
      );
    } on DioException catch (e) {
      throw ServerException(ErrorMessageModel.fromJson(e.response?.data));
    }
  }
}
