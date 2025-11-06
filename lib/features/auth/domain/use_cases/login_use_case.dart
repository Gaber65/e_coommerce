import 'package:dartz/dartz.dart';
import 'package:e_coommerce/core/error/failures.dart';
import 'package:e_coommerce/core/usecase/usecase.dart';
import 'package:e_coommerce/features/auth/domain/repo/base_auth_repo.dart';
import 'package:e_coommerce/shared/models/user_profile.dart';
import 'package:equatable/equatable.dart';

class LoginUseCase extends BaseUseCase<UserDataEntity, UserParams> {
  final BaseAuthRepo baseAuthRepo;

  LoginUseCase(this.baseAuthRepo);

  @override
  Future<Either<Failure, UserDataEntity>> call(UserParams params) async {
    return await baseAuthRepo.login(params);
  }
}

class UserParams extends Equatable {
  final String email;
  final String password;
  final String? name;
  final String? rePassword;
  final String? phone;

  const UserParams({
    required this.email,
    required this.password,
    this.name,
    this.rePassword,
    this.phone,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      if (name != null) 'name': name,
      if (rePassword != null) 'rePassword': rePassword,
      if (phone != null) 'phone': phone,
    };
  }

  @override
  List<Object?> get props => [email, password, name, rePassword, phone];
}
