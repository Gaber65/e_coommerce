part of 'register_cubit.dart';

@immutable
sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {}

final class RegisterSuccess extends RegisterState {
  final UserDataEntity userData;
  RegisterSuccess({required this.userData});
}

final class RegisterError extends RegisterState {
  final String msg;

  RegisterError({required this.msg});
}

final class VerifyTokenLoading extends RegisterState {}

final class VerifyTokenSuccess extends RegisterState {}

final class  VerifyTokenError extends RegisterState {
  final String msg;
  VerifyTokenError({required this.msg});
}

final class ToggleIcon extends RegisterState{}