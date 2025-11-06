import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String userName;
  final String email;

  const UserEntity({
    required this.userName,
    required this.email,
  });

  @override
  List<Object?> get props => [userName, email];
}

class UserDataEntity extends Equatable {
  final String token;
  final UserEntity userInfo;

  const UserDataEntity({
    required this.token,
    required this.userInfo,
  });

  @override
  List<Object?> get props => [token, userInfo];
}


class UserModel extends UserEntity {
  const UserModel({
    required super.userName,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userName: json['userName'] ?? '',
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'email': email,
    };
  }
}

class UserDataModel extends UserDataEntity {
  const UserDataModel({
    required super.token,
    required super.userInfo,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      token: json['token'] ?? '',
      userInfo: UserModel.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': (userInfo as UserModel).toJson(),
    };
  }
}
