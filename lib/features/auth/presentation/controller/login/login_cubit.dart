import 'dart:core';

import 'package:e_coommerce/core/di/expot_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/models/user_profile.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginUseCase) : super(LoginInitial());

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  LoginUseCase loginUseCase;
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  var isLoading = false;

  Future<void> login() async {
    isLoading = true;
    emit(LoginLoading());

    final result = await loginUseCase(
      UserParams(
        email: emailController.text,
        password: passwordController.text,
      ),
    );

    result.fold(
      (failure) {
        isLoading = false;

        emit(LoginError(failure.error.message));
      },
      (success) {
        isLoading = false;

        emit(LoginSuccess(success));
      },
    );
  }

  var isShow = false;
  void toggleIcon() {
    isShow = !isShow;
    emit(ToggleIcon());
  }

  var isRemember = false;
  void rememberMe(){
    isRemember = !isRemember;
    emit(ToggleIcon());
  }
}
