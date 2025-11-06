part of 'forget_pass_cubit.dart';

@immutable
sealed class ForgetPassState {}

final class ForgetPassInitial extends ForgetPassState {}

final class ForgetLoading extends ForgetPassState {}

final class ForgetPassSuccess extends ForgetPassState {}

final class ForgetPassError extends ForgetPassState {
  final String msg;

  ForgetPassError(this.msg);
}

final class VerifyLoading extends ForgetPassState {}

final class VerifySuccess extends ForgetPassState {}

final class VerifyError extends ForgetPassState {
  final String msg;

  VerifyError(this.msg);
}

final class ResetPasswordLoading extends ForgetPassState {}

final class ResetPasswordSuccess extends ForgetPassState {}

final class ResetPasswordError extends ForgetPassState {
  final String msg;

  ResetPasswordError(this.msg);
}
