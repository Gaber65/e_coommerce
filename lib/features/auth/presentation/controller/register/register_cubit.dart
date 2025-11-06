import 'package:bloc/bloc.dart';
import 'package:e_coommerce/core/di/expot_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../shared/models/user_profile.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.registerUseCase, this.verifyTokenUseCase)
    : super(RegisterInitial());

  static RegisterCubit get(context) => BlocProvider.of(context);

  final SignupUseCase registerUseCase;
  final VerifyTokenUseCase verifyTokenUseCase;

  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var rePasswordController = TextEditingController();
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  var isShow = false;
  var isRemember = false;
  var isLoading = false;

  void toggleIcon() {
    isShow = !isShow;
    emit(ToggleIcon());
  }

  void rememberMe() {
    isRemember = !isRemember;
    emit(ToggleIcon());
  }

  Future<void> register() async {
    isLoading = true;
    emit(RegisterLoading());
    final result = await registerUseCase(
      UserParams(
        email: emailController.text,
        password: passwordController.text,
        name: nameController.text,
        phone: phoneController.text,
        rePassword: rePasswordController.text,
      ),
    );
    result.fold(
      (failure) {
        isLoading = false;
        emit(RegisterError(msg: failure.error.message));
      },
      (success) {
        isLoading = false;
        verifyToken(success.token);
        emit(RegisterSuccess(userData: success));
      },
    );
  }

  Future<void> verifyToken(tokenController) async {
    isLoading = true;
    emit(VerifyTokenLoading());
    final result = await verifyTokenUseCase(tokenController);
    result.fold(
      (failure) {
        isLoading = false;
        emit(VerifyTokenError(msg: failure.error.message));
      },
      (success) {
        isLoading = false;
        emit(VerifyTokenSuccess());
      },
    );
  }
}
