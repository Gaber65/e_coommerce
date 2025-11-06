import 'package:bloc/bloc.dart';
import 'package:e_coommerce/core/di/expot_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'forget_pass_state.dart';

class ForgetPassCubit extends Cubit<ForgetPassState> {
  ForgetPassCubit(
    this.forgotPasswordUseCase,
    this.verifyResetCodeUseCase,
    this.resetPasswordUseCase,
  ) : super(ForgetPassInitial());

  static ForgetPassCubit get(BuildContext context) => BlocProvider.of(context);

  ForgotPasswordUseCase forgotPasswordUseCase;
  VerifyResetCodeUseCase verifyResetCodeUseCase;
  ResetPasswordUseCase resetPasswordUseCase;
  var emailController = TextEditingController();
  var newPasswordController = TextEditingController();
  var codeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  var isLoading = false;
  var isCodeSent = false;

  Future<void> forgetPass() async {
    isLoading = true;
    emit(ForgetLoading());

    final result = await forgotPasswordUseCase(emailController.text);

    result.fold(
      (failure) {
        isLoading = false;

        emit(ForgetPassError(failure.error.message));
      },
      (success) {
        isCodeSent = true;
        isLoading = false;

        emit(ForgetPassSuccess());
      },
    );
  }

  Future<void> verifyResetCode() async {
    isLoading = true;
    emit(VerifyLoading());
    final result = await verifyResetCodeUseCase(codeController.text);
    result.fold(
      (failure) {
        isLoading = false;

        emit(VerifyError(failure.error.message));
      },
      (success) {
        resetPassword();
        emit(VerifySuccess());
      },
    );
  }

  Future<void> resetPassword() async {
    isLoading = true;
    emit(ResetPasswordLoading());
    final result = await resetPasswordUseCase(
      ResetPasswordUseCaseParams(
        newPasswordController.text,
        emailController.text,
      ),
    );
    result.fold(
      (failure) {
        isLoading = false;

        emit(ResetPasswordError(failure.error.message));
      },
      (success) {
        isLoading = false;
        emit(ResetPasswordSuccess());
      },
    );
  }
}
